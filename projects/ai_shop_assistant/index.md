---
layout: project
slug: ai_shop_assistant
title: ai_shop_assistant
seo_title: "AI Shopping Assistant in Rails over MCP: ai_shop_assistant"
kind: Tool calling and MCP client in Ruby on Rails
description: A shopping chat built with Rails 8.1 where the AI decides when to search Shopify's live Global Catalog over MCP and answers with real products, prices and links.
image: /assets/img/og/ai_shop_assistant.png
stack: Ruby 4.0 · Rails 8.1 · RubyLLM · Gemini · Hotwire · Solid Queue · Solid Cable · MongoDB · RSpec
repo: https://github.com/mjesar/ai_shop_assistant
services: [ai-automation, shopify-development]
jsonld:
  "@context": https://schema.org
  "@type": SoftwareSourceCode
  name: ai_shop_assistant
  description: An AI shopping assistant built with Ruby on Rails 8.1, RubyLLM and Gemini that uses tool calling to search Shopify's live Catalog API over MCP.
  codeRepository: https://github.com/mjesar/ai_shop_assistant
  programmingLanguage: Ruby
  runtimePlatform: Ruby on Rails
  keywords: tool calling, MCP, RubyLLM, Gemini, Shopify Catalog API, Hotwire, Ruby on Rails
  url: https://mjesar.github.io/projects/ai_shop_assistant/
  image: https://mjesar.github.io/assets/img/og/ai_shop_assistant.png
  author:
    "@type": Person
    "@id": https://mjesar.github.io/#person
    name: Mohammad Ali Jesar
    url: https://mjesar.github.io/
last_modified_at: 2026-12-29
---

## The problem

An AI model with no way to look things up will happily invent a product, a price or a link. For shopping that is a real problem: a made-up price is worse than no answer. Ask it to "Find me a snowboard under $500" and it can only guess what exists and what it costs.

## What I built

A Rails chat app that gives the model one tool, `SearchProducts`, and lets it decide when to use it. When a question needs real product data, the model asks for the tool, the app searches Shopify's live Global Catalog, and the model answers from what came back: up to three products, each reduced to a title, a price and a URL.

It is the same tool calling pattern behind the shopping features in ChatGPT, Perplexity and Copilot, built from scratch in Ruby.

## How it works

<figure class="diagram"><img src="/assets/img/projects/ai_shop_assistant.svg" width="820" height="312" loading="lazy" alt="Flow diagram of how the assistant answers Find me a snowboard under $500, in six steps: 1. the shopper sends a message in the browser, 2. the Rails controller saves it and enqueues a job, 3. a Solid Queue background job runs the model, 4. Gemini, through RubyLLM, decides whether to search, 5. the SearchProducts tool queries Shopify's live Catalog over MCP, 6. the reply streams back to the browser as a Turbo Stream through Solid Cable."></figure>

1. **Save and enqueue.** The controller saves the message and hands the slow model call to a background job, so the web request returns at once.
2. **Run the model in a job.** `ChatResponseJob` on Solid Queue builds a RubyLLM chat with the `SearchProducts` tool attached.
3. **Let the model decide.** If it asks for a search, the browser shows a "searching" status line.
4. **Search the live catalog.** The tool gets an OAuth 2.0 client-credentials token and sends a JSON-RPC `tools/call` to Shopify's catalog MCP endpoint.
5. **Stream the reply.** The saved message broadcasts itself to the browser with a Turbo Stream.

A real run against the live catalog (2026-10-24, `gemini-3.5-flash-lite`): for "Find me a snowboard under $500", the model searched once for "snowboard" and got three boards back, at $279.95, $649.95 and $549.95. It answered with only the Salomon Pulse Snowboard at $279.95, dropping the two over budget on its own. The catalog changes, so the same question can return different products on another day.

{% include demo-video.html slug="ai_shop_assistant" width="800" height="440" label="Screen recording of the ai_shop_assistant chat: a greeting, the snowboard under 500 dollars search with a searching status line, and an order question the assistant declines" %}

<details markdown="1">
<summary>Text version of the demo</summary>

A real chat in the browser, recorded on 2026-10-24:

1. **"Hi, what can you help me with?"** The assistant says it can search the product catalog, and that it cannot check orders, shipping, returns or store policies. No search runs.
2. **"Find me a snowboard under $500"** A "Searching Shopify's catalog..." line appears while the search runs, then the reply lists the Salomon Pulse Snowboard Mens 2026 at $279.95, with a link to the store.
3. **"Can you check my order #1042?"** The assistant says it cannot check orders and offers to search for products instead.

Each reply appears without a page reload, sent to the browser as a Turbo Stream.

</details>

## What I verified

- **14 RSpec specs** with RubyLLM and HTTP stubbed, including the conversation-memory case ("My name is Alex", then "What is my name?").
- **End to end against Shopify's live Global Catalog**: the model chose when to search, and replies came back with real products, prices and links, streamed to the browser.
- **CI on every push**: RuboCop, Brakeman and bundler-audit. The specs run locally.

## What broke, and what I learned

**Replies never reached the browser.** The job and the web server are separate processes, and Action Cable's default `async` adapter only broadcasts inside one process. I switched to Solid Cable, which passes broadcasts through a shared database, with no Redis needed.

**The assistant forgot the conversation.** Each job builds a fresh chat, so on the second message the model had no memory of the first. The fix replays saved messages into the new chat, and a spec covers it ("My name is Alex", then "What is my name?").

**An MCP gem crashed on the handshake.** `ruby_llm-mcp` failed on Shopify's response, so I filed [ruby_llm-mcp#155](https://github.com/patvice/ruby_llm-mcp/issues/155) and called the endpoint directly with a small hand-written JSON-RPC client over `Net::HTTP`.

## Approach: key decisions

- **One tool, not many.** The point was to see the model choose when to search, so the tool surface stays minimal.
- **MongoDB for chats.** Chats and messages are Mongoid documents, so RubyLLM's ActiveRecord-only `acts_as_chat` could not be used and persistence is written by hand.
- **Stubbed specs.** The specs stub RubyLLM and HTTP, so they are fast and never spend API quota. Live behavior is checked by running the app.

## Status

Works end to end: chat, live catalog search and streamed replies. It is a learning and portfolio project. It only searches (no cart or checkout) and returns at most three products per search. AI replies are escaped before they reach the browser, a Content Security Policy blocks inline scripts, each chat is tied to the browser that started it, and new chats and messages are rate limited per IP. I wrote about [the Rails security fixes this app needed](/writing/rails-security-update-what-it-fixes-and-what-it-cannot/).
