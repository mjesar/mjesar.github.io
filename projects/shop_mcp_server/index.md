---
layout: project
slug: shop_mcp_server
title: shop_mcp_server
seo_title: "MCP Server and RAG in Ruby on Rails: shop_mcp_server"
kind: MCP server and RAG in Ruby on Rails
description: An MCP server in Ruby on Rails that lets Claude read products, orders and stock, search by meaning, and place an order after the user confirms.
image: /assets/img/og/shop_mcp_server.png
stack: Ruby 4.0 · Rails 8.1 · official MCP Ruby SDK · PostgreSQL · pgvector · Voyage AI · RSpec
repo: https://github.com/mjesar/shop_mcp_server
services: [ai-automation]
jsonld:
  "@context": https://schema.org
  "@type": SoftwareSourceCode
  name: shop_mcp_server
  description: A Ruby on Rails MCP (Model Context Protocol) server that exposes a store's products, orders and inventory to AI assistants, with semantic product search on PostgreSQL and pgvector.
  codeRepository: https://github.com/mjesar/shop_mcp_server
  programmingLanguage: Ruby
  runtimePlatform: Ruby on Rails
  keywords: MCP, Model Context Protocol, Ruby on Rails, RAG, pgvector, Voyage AI, Claude
  url: https://mjesar.github.io/projects/shop_mcp_server/
  image: https://mjesar.github.io/assets/img/og/shop_mcp_server.png
  author:
    "@type": Person
    "@id": https://mjesar.github.io/#person
    name: Mohammad Ali Jesar
    url: https://mjesar.github.io/
last_modified_at: 2026-12-29
---

## The problem

An AI assistant can only talk. It cannot check your database, place an order or know what is really in stock. Left alone, it guesses, and a guess that sounds right is worse than no answer. Ask a store's assistant "What do you have for staying warm in winter?" and it can only make up a list.

MCP (Model Context Protocol) fixes that by giving the assistant a toolbox. Each tool is one clearly labeled capability, and the assistant reads the labels and decides on its own when to use one.

## What I built

A Rails app that is an MCP server for a small store. Counted from the code:

| Piece | Count | Examples |
|---|---|---|
| Tools | 7 | `get_product_tool`, `create_order_tool`, `semantic_search_products_tool` |
| Resources | 2 | `shop://products/catalog`, `shop://products/low-stock` |
| Prompts | 1 | `inventory_check` |

- **Safe writes.** Six tools are read-only. `create_order_tool` is the only write, annotated `destructive_hint: true`, so Claude groups it apart and asks the user before running it.
- **Transactions.** An order and all its stock decrements happen in one database transaction. If any line fails, everything rolls back, and a spec proves it.
- **Semantic search (RAG).** Product text is embedded with Voyage AI (`voyage-3.5-lite`, 512 dimensions), stored in a pgvector column and searched by cosine similarity. A search for "something warm for winter" surfaced the scarf and the beanie, though neither word is in their descriptions (a hand check, not a benchmark). A keyword search for "warm" found nothing, because no product title contains the word.
- **Tested at three levels.** RSpec, MCP Inspector, and Claude as a live custom connector. CI runs Brakeman, bundler-audit, RuboCop and the specs.

## How it works

<figure class="diagram"><img src="/assets/img/projects/shop_mcp_server.svg" width="820" height="312" loading="lazy" alt="Flow diagram of how Claude answers What do you have for staying warm in winter? in six steps: 1. an MCP client such as Claude or MCP Inspector sends a request, 2. to the /mcp endpoint over Streamable HTTP with JSON-RPC, 3. the MCP server built on the official Ruby SDK routes it, 4. to a tool call (six read-only tools and one write tool that needs approval), 5. the tool reads PostgreSQL through ActiveRecord and pgvector, 6. Claude answers with the jacket, scarf, beanie and mug from real store data."></figure>

A normal chat reply is `Question → Answer`. With MCP it becomes `Question → pick a tool → real data → Answer`:

1. The client sends `tools/list` and reads every tool's description.
2. The model picks the tool that fits, for example `check_inventory_tool`.
3. The client sends `tools/call` with arguments.
4. Rails runs plain ActiveRecord code against PostgreSQL.
5. The model writes its answer from the real numbers.

In a recorded chat in Claude.ai, with this server connected as a custom connector, "What do you have for staying warm in winter?" went to `semantic_search_products_tool`, and Claude listed the Fleece Zip-Up Jacket ($55), Merino Wool Scarf ($35), Cotton Knit Beanie ($15) and Insulated Travel Mug ($18). The follow-up "Order one Merino Wool Scarf" took the write path: Claude found the SKU, showed the order details and waited for approval before it ran `create_order_tool`.

{% include demo-video.html slug="shop_mcp_server" width="800" height="720" label="Screen recording of Claude.ai using shop_mcp_server as a custom connector: the winter question, a low-stock check, a product the shop does not carry, and an order that waits for approval" %}

<details markdown="1">
<summary>Text version of the demo</summary>

A real chat in Claude.ai, recorded on 2026-10-24, with the server running locally and connected through an ngrok tunnel. Waits are sped up.

1. **"What do you have for staying warm in winter?"** Claude calls `semantic_search_products_tool` and lists the Fleece Zip-Up Jacket ($55), Merino Wool Scarf ($35), Cotton Knit Beanie ($15) and Insulated Travel Mug ($18).
2. **"Is anything running low on stock?"** Claude calls `check_inventory_tool` with the default threshold of 5 and flags the Wireless Noise-Cancelling Headphones, with 3 left. Their stock was lowered by hand before recording so the check had something to find.
3. **"Do you have a gaming keyboard?"** Semantic search and a title search both return nothing, and Claude says the shop does not carry one.
4. **"Order one Merino Wool Scarf for Ali, ali@example.com"** Claude looks up the SKU, shows the order details and waits for approval before it runs `create_order_tool`. After approval it confirms order #3, pending, $35.00.

The "Language note" under each answer comes from a personal Claude setting, not from this server.

</details>

## What I verified

- **RSpec**, including a spec that proves a failed order line rolls back the whole order, and one that guards the symbol keys of prompt arguments.
- **MCP Inspector** over Streamable HTTP, calling the tools, resources and prompt by hand.
- **Claude as a live custom connector** through a tunnel: Claude used the tools to answer from real data and asked before running `create_order_tool`.
- **CI on every push**: RSpec, RuboCop, Brakeman and bundler-audit.
- **Not yet covered:** semantic search was checked by hand and has no specs yet.

## What broke, and what I learned

**Claude reported an authentication problem. It was not one.** I first built the server on the community `fast-mcp` gem. Claude's connector setup kept failing with an auth error. The real cause was the transport: `fast-mcp` only speaks the older SSE transport, Claude probes with Streamable HTTP, and the probe hit a `GET`-only route and got a 405. I rewrote every tool on the official `mcp` Ruby SDK, which supports Streamable HTTP natively.

**The docs were wrong about argument keys.** The SDK's docs show prompt arguments with string keys. At runtime they arrive as symbols. I found it with a debug log line, and a spec now guards against someone "fixing" it back.

The lesson I took from both is to trust running code over docs and tutorials.

## Approach: key decisions

- **Mount over controller.** The SDK offers two Rails patterns. I mounted one server at boot for the full session lifecycle, accepting that code changes need a restart.
- **pgvector over a separate vector database.** The app already used PostgreSQL, so embeddings live next to the products.
- **Batched embedding calls.** The backfill task sends all products in one API call, because Voyage's free tier can be as low as 3 requests per minute.

## Status

A working learning project, not production software. Sessions are in memory (single process). `/mcp` needs a shared bearer token, and the app will not start without one when it can be reached from outside, but there are no per-user accounts or rate limits yet. My article explains [why an MCP server needs a login](/writing/rails-security-update-what-it-fixes-and-what-it-cannot/#what-a-rails-update-cannot-fix). Semantic search has been checked by hand but has no specs yet. The full list of limitations is in the [README](https://github.com/mjesar/shop_mcp_server#status).
