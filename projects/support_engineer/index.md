---
layout: project
slug: support_engineer
title: support_engineer
seo_title: "AI Support Agent in Ruby on Rails: support_engineer"
kind: Production-style AI support agent in Ruby on Rails (in progress)
description: A Rails AI support agent, in progress, that looks up real order data and searches store policies. Actions with human approval are planned.
image: /assets/img/og/support_engineer.png
stack: Ruby 4.0 · Rails 8.1 · PostgreSQL · RubyLLM · Groq · MCP Ruby SDK · pgvector · Ollama · RSpec · VCR
repo: https://github.com/mjesar/support_engineer
services: [ai-automation, rails-development]
jsonld:
  "@context": https://schema.org
  "@type": SoftwareSourceCode
  name: support_engineer
  description: A production-style AI support agent in Ruby on Rails, in progress. It looks up orders and shipments and searches store policies. Actions that need human approval are planned. A learning project built in 14 lessons.
  codeRepository: https://github.com/mjesar/support_engineer
  programmingLanguage: Ruby
  runtimePlatform: Ruby on Rails
  keywords: AI agent, customer support, human in the loop, RAG, MCP, evals, Ruby on Rails
  url: https://mjesar.github.io/projects/support_engineer/
  image: https://mjesar.github.io/assets/img/og/support_engineer.png
  author:
    "@type": Person
    "@id": https://mjesar.github.io/#person
    name: Mohammad Ali Jesar
    url: https://mjesar.github.io/
last_modified_at: 2026-12-29
---

<div class="callout"><p><strong>In progress.</strong> Lessons 1 to 6 of 14 are done: real and planted data, the first LLM call, four read tools the model chooses between, the agent loop written by hand, an MCP server that lets Claude use the same tools, and a search over the store's policies (RAG). Lesson 7, choosing between order data and policies, is in progress. The agent only reads today: it cannot change an order, and the approval step comes in lesson 9. This page marks what works today and what is planned.</p></div>

## The problem

Most AI support demos are chatbots that sound confident and guess. A real case needs more than a fluent answer:

> "My order #2 has not arrived and it has been three weeks. If it is lost, please send a replacement."

To answer correctly, a system has to look up the order, check the shipment, find the lost-package rule in the shipping policy, decide whether a replacement is allowed, and get a person to approve it before anything changes. Then it has to cite where each fact came from.

Order 2 is real in this project's data: a planted lost package, shipped with Jadlog and stuck at the Sao Paulo sorting center with a carrier exception. The same case runs through this whole page.

## What it will do

<figure class="diagram"><img src="/assets/img/projects/support_engineer.svg" width="820" height="424" loading="lazy" alt="Flow diagram of how the agent handles one support case, using the order 2 message: 1. Route, decide whether it needs order data, policy or both (planned). 2. Act, call get_order and get_shipment, the tools Claude also uses over MCP (built). 3. Retrieve, search the policy for the rule (built). 4. Decide, a replacement is a write action (planned); if facts are missing the agent goes back to Act. Steps 1 to 4 only read. 5. Approve, a person reviews the evidence, and 6. Execute, the action runs and is logged, happen only after a person says yes (planned). 7. Answer, cite the order and the policy (planned)."></figure>

1. **Route:** decide whether the message needs order data, policy, or both.
2. **Act:** call read tools such as `get_order` and `get_shipment`.
3. **Retrieve:** search policy documents (RAG) for the relevant rule.
4. **Decide:** a replacement or refund is a write action, so it needs approval.
5. **Ask for approval:** a support person sees the proposed action with the evidence.
6. **Execute and audit:** the action runs and is written to an audit log.
7. **Answer:** the reply cites the order status and the policy section.

| Tool | Type | Rule | Built |
|---|---|---|---|
| `get_order`, `get_shipment`, `get_customer`, `search_orders` | Read | Automatic | Yes (lesson 3) |
| `search_policies` | Read | Automatic | Yes (lesson 6) |
| `update_address` | Write, low risk | Automatic after a policy check | Lesson 9 |
| `create_return`, `create_replacement_order` | Write, high risk | Human approval | Lesson 9 |
| `issue_refund`, `cancel_order` | Write, high risk | Human approval and confirmation | Lesson 9 |

## What is done

**Lesson 1, data.** The data layer. The importer loads the public Olist e-commerce dataset (about 99,000 orders and 96,000 customers) into six tables, and a seed task plants five fixed scenarios with known answers: a delayed shipment, a lost package (order 2), a closed return window, a final-sale item and a duplicate charge. Each scenario will become an eval case.

**Lesson 2, the first LLM call.** A `SupportAgent` built on RubyLLM answers through Groq (`openai/gpt-oss-120b`), with its system prompt in its own template file.

**Lesson 3, read tools.** `get_order`, `get_shipment`, `get_customer` and `search_orders` are plain Ruby services with thin RubyLLM tool wrappers, and the agent may only call those four.

**Lesson 4, the agent loop written by hand.** The loop that sends the question, runs the tool the model asks for, returns the result and repeats until the model answers, written without a framework so every step is visible. This hand-written copy talks to Groq through one small `LlmClient` and is kept for learning. The agent the app uses, `SupportAgent`, has run on RubyLLM since lesson 2. [Lesson notes](https://github.com/mjesar/support_engineer/blob/master/docs/lessons/04-agent-loop.md).

**Lesson 5, an MCP server.** The same four read tools are served over MCP (Model Context Protocol) at `/mcp` with the official `mcp` gem, so an AI app I did not write can use them. Claude on claude.ai connects as a custom connector through an ngrok tunnel with a bearer token, and picks tools from their descriptions alone. Asked "Customer 74977 says their package never arrived", Claude found order 2 with `search_orders`, and `get_shipment` showed the package stuck at the Sao Paulo sorting center. Each MCP tool is a thin wrapper around the service the agent already calls, so no tool logic changed. Sixteen test questions went through the connector: 14 passed cleanly, and 2 passed with a catch that exposed real problems (older orders found only with extra filtered calls, and dates in the planted data that had drifted, now fixed). These are hand-checked runs, not measured evals. [Lesson notes](https://github.com/mjesar/support_engineer/blob/master/docs/lessons/05-mcp-server.md) and [test questions](https://github.com/mjesar/support_engineer/blob/master/docs/lessons/05-claude-test-questions.md).

**Lesson 6, a search over the store's policies (RAG).** Four fictional policies are cut into 27 sections. A local Ollama model turns each one into a vector, and pgvector finds the three closest sections for a question. The agent and Claude both use it through `search_policies`. Before, Claude could not say whether a final sale lamp that arrived broken can be returned. With the search, it answered that it can, because the policy makes an exception for damaged items. When no policy covers a question, such as price matching, the agent says so. [Lesson notes](https://github.com/mjesar/support_engineer/blob/master/docs/lessons/06-rag-policies.md).

**Known limit.** The agent does not yet combine order facts and policy rules reliably. Told that the parcel for order 2 never came, it checked the order and the shipment but did not search the policies. Lesson 7 works on that.

## What I verified

- **Specs** for the services, the tool wrappers and the MCP server (111 examples), plus recorded model calls (VCR), so the suite does not call the model API on every run. The API key is filtered out of recordings.
- **Console checks** that the model picks `get_order`, `get_shipment` and `search_orders` for matching questions.
- **MCP checks** with MCP Inspector and Claude, using 16 questions with the correct answer written down first.
- **Policy questions checked by hand**, once each, in the Rails console and in Claude. How often the answers are right is measured in lesson 10.
- **CI on every push**: RSpec, RuboCop, Brakeman and bundler-audit.

## Approach: key decisions

- **Real data plus planted scenarios.** Real public data makes the app believable. Planted cases give every eval a known correct answer.
- **Tool logic is plain Ruby.** Services hold the logic and the RubyLLM tools only wrap them. The MCP server in lesson 5 reuses the same services, and the planned approval screen will too.
- **Human approval for anything risky.** Refunds, returns and cancellations will not run without a person saying yes. This is planned for lesson 9, and until then the agent has no tool that changes anything.
- **RubyLLM for model calls.** The agent class names its model and its tool allowlist, and providers are set in initializers.

## Roadmap

Three milestones in 14 lessons: a working AI agent (LLM calls, tool calling, the agent loop, MCP, RAG), quality and safety (routing, hybrid search, approvals, evals), and advanced topics (multi-agent orchestration, observability and cost tracking, memory, deployment). Order 2 will become one of the eval cases, with its correct answer known in advance. Progress is tracked in the [repo](https://github.com/mjesar/support_engineer#roadmap).
