---
layout: service
ask_ai_question: "Read https://mjesar.github.io/services/ai-automation/ and tell me what AI agent, workflow automation and AI integration work is offered, who it is for and how a project runs."
slug: ai-automation
contact_template: project_contact
secondary_cta:
  label: See pricing
  url: "#pricing"
title: "AI Agents, Workflow Automation and AI Integration"
description: "AI agents and workflow automation on your real data, with approval for actions that matter. n8n or code, MCP servers, RAG and evals, built into your systems."
image: /assets/img/og/ai-automation.png
image_alt: "Preview card: AI agents, automation and integration. Workflow automation, MCP servers, RAG and evals. Mohammad Ali Jesar, mjesar.github.io"
promise: Hand repetitive work to AI that uses your real data and only does what you allow. I map the process with you, build it, test it on real cases and hand it over to your team.
contact_ask: which task you want AI to take over
faq:
  - q: "Do I need n8n, Zapier or custom code?"
    a: "It depends on the job. A tool like n8n fits when your team wants to see and change the steps themselves. Custom code fits when the rules are complex, the data is sensitive or the work needs automated tests. Many projects use both: n8n for triggers, schedules and alerts, and code for the AI work and business rules. I recommend one after we map the process."
  - q: "What happens when the AI gets something wrong?"
    a: "Each AI step only gets the access it needs, and actions that change money, customers or records wait for a person's approval. Exact numbers, such as totals and scores, are calculated in code, not by the model. Before launch, the workflow runs against real cases with known correct answers, so we see where it fails while it is still safe to fix."
  - q: "Who runs it after the project ends?"
    a: "Your team. You get the workflow, a short written guide, and alerts when something fails. If you want me to keep improving it, that can continue as monthly part-time work."
  - q: "Can it work with the tools we already use?"
    a: "Usually, yes. If a tool has an API or sends webhooks, a workflow can read from it and write to it. Shopify, Slack, email and spreadsheets are common examples. I check each tool's access and limits while mapping the process."
  - q: "Do you work with n8n?"
    a: "Yes. I build workflows in n8n and connect them to other systems through webhooks and APIs, using MCP where it fits, and keep complex business rules in code. My current project, store_ai_crew, runs on self-hosted n8n: Shopify webhooks with signature checks, no duplicate alerts, retries and Slack alerts when something fails."
  - q: "Our team already has AI work in Python or another stack. Can you still help?"
    a: "Yes. I connect existing AI services to your apps and workflows through APIs, webhooks, background jobs and, where it fits the use case, MCP. That way your existing AI work stays in use."
  - q: "Do we need a separate vector database for AI search?"
    a: "Often not. If you run PostgreSQL, the pgvector extension stores and searches vector embeddings next to your application data. Depending on your scale and search needs, that is simpler to run than a separate vector database."
  - q: "Can you work inside our team, like a forward deployed engineer?"
    a: "Yes. I can join your team or your customer's team remotely, learn how the work is done, build the agent or workflow into their systems and stay through the first weeks of real use, when real cases show what needs fixing. This works as a contract or a monthly part-time engagement."
  - q: "Which AI models and providers do you work with?"
    a: "I work with Claude, OpenAI and Gemini, and with Voyage AI for embeddings. The best choice depends on your task, your data, test results, cost and speed."
last_modified_at: 2026-12-29
---
## Who it is for

Business owners and managers whose team loses hours each week to repetitive work, CTOs and product teams who want AI agents in their product, companies hiring an AI engineer, AI automation engineer or forward deployed engineer, and agencies that need one for a client project.

## Problems I solve

- Your team copies the same information between tools every day, such as orders into a spreadsheet or new leads into a CRM.
- Customers ask the same questions, and someone looks up the order, the policy or the document each time.
- Someone has to read every invoice, form or request to decide what happens next.
- Search on your site or in your app only finds exact words, so people miss what they are looking for.
- An automation you already have fails without warning, sends duplicates or stops at an API limit, and nobody notices until a customer does.
- You want an AI agent to do real tasks, but you do not want it to refund, delete or send anything without a person saying yes.
- You tried an AI tool, and you cannot tell whether its answers are right.

## Examples of work AI can take on

- **Customer support:** the agent looks up the order and the shipment and drafts the reply. A person approves refunds, returns and cancellations.
- **Store and back-office operations:** a new order, a low-stock level or a failed payment starts a workflow that updates your other systems and alerts the right person.
- **Documents:** read invoices, contracts or applications, pull out the facts that matter and flag the ones a person must check.
- **Answers from your own data:** an assistant for staff or customers that answers from your products, policies and documents, and shows where each answer came from.
- **Claude or ChatGPT connected to your business:** a connector (an MCP server) so your team can ask about orders, stock or customers from the AI tool they already use.

## How a project runs

1. **Pick one job for the AI.** We agree on the one task it should handle first, walk through how it is done today, including the exceptions, and list the data it needs.
2. **Measure today.** How long it takes, how often it goes wrong and what it costs. This is the starting point we compare against.
3. **A written plan.** Which steps the AI does alone, which tools only read data, which ones write and need a person's approval, and how we will know the answers are right.
4. **Tools first, then the model.** Each tool is plain code with tests, and only then is the AI connected to it.
5. **Tests before launch.** The workflow runs against real cases with expected answers (evals), including the awkward ones: missing data, duplicates and a service that is down. A trace shows each step.
6. **Hand over.** Your team gets the workflow, a short guide and alerts when something fails, so it runs without me. Technical teams also get pull requests, tests and a short write-up they can maintain.
7. **Measure again.** The same numbers as step 2, so you can see the time saved.

## What I build

- **AI agents that use your tools**: each tool does one job, checks its inputs and only has the permissions it needs, and important actions wait for approval. My article explains [how to treat what an AI model writes and chooses](/writing/rails-security-update-what-it-fixes-and-what-it-cannot/#ai-apps-need-one-more-rule).
- **Workflow automation** in n8n or in code, connected to your systems through APIs and webhooks.
- **AI assistants grounded in your data**: answers from your orders, products, documents and database records, with sources shown. This is called RAG (retrieval-augmented generation).
- **Search by meaning instead of exact words**, often in the database you already have.
- **MCP servers and clients** (Model Context Protocol). A server gives AI tools such as Claude safe access to your business data, and changes need a person's approval where it matters. A client lets your app call external MCP servers, such as Shopify's live Catalog API.
- **WebMCP tools** that let AI agents in the browser use your website directly, with confirmation for anything important. [How WebMCP works](/writing/what-is-webmcp/).
- **AI integration into the systems you already run**: Claude, OpenAI or Gemini connected to your app, store, CRM or internal tools.
- **Testing and tracing**: repeatable test runs with expected answers (evals), and a record of every step the agent took.

## Built to keep running

Every workflow I build plans for the usual failures. A service that times out is retried. The same event arriving twice is processed once. A failure that needs a person sends an alert to Slack or email.

## Evidence

- **[store_ai_crew](/projects/store_ai_crew/)** (in progress): I am building an n8n and Shopify automation project, with n8n self-hosted. Shopify webhooks are signature-checked, repeat deliveries are dropped, failures retry and alert on Slack, and the workflows can be rebuilt from the repo. AI agents that draft fixes for the owner to approve come next.
- **[support_engineer](/projects/support_engineer/)** (in progress): an AI support agent that looks up orders and searches the store's policies, with planted test cases that have known correct answers. The same tools work in Claude through an MCP server. Human approval for refunds, returns and cancellations is planned.
- **[shop_mcp_server](/projects/shop_mcp_server/)**: an MCP server that gives Claude a store's products, orders and inventory. Six read-only tools, one write tool that Claude asks about before running it, and search by meaning with pgvector. Tested with Claude as a live custom connector.
- **[ai_shop_assistant](/projects/ai_shop_assistant/)**: a shopping chat where the model decides when to search Shopify's live catalog over MCP, so it answers with real products and prices.
- **[product_geo_agent](/projects/product_geo_agent/)**: an AI agent with five tools that it chooses between. The model judges and code computes the score, so the same facts always give the same number. It has evals and a live trace.
- **[little_ghost](/projects/#open-source)**: three merged pull requests fixing bugs in this open-source Ruby AI agent framework.

A real run of the store_ai_crew workflow in n8n, from the Shopify webhook to the Slack alert in 2.7 seconds:

<figure class="diagram shot"><a href="/assets/img/projects/store_ai_crew-n8n-run.webp" aria-label="Open this image at full size"><img src="/assets/img/projects/store_ai_crew-n8n-run.webp" width="1406" height="533" loading="lazy" alt="Screenshot of the Low stock alert workflow in n8n, run 36, succeeded in 2.692 seconds, with steps from the Shopify inventory webhook through the signature check and product lookup to the low stock alert."></a></figure>

Claude answering from a test store's data through shop_mcp_server:

<figure class="diagram shot"><a href="/assets/img/projects/shop_mcp_server-claude-catalog.webp" aria-label="Open this image at full size"><img src="/assets/img/projects/shop_mcp_server-claude-catalog.webp" width="730" height="370" loading="lazy" alt="Screenshot of a Claude chat. The user asks to list the products in the store catalog. Claude uses the Shop MCP Test integration and answers with a table: Classic Canvas Tote, $28.00, 37 in stock, and Merino Wool Beanie, $22.00, out of stock."></a></figure>

## Tools I work with

Claude, OpenAI and Gemini for the models, n8n for visual workflows, MCP for connecting AI tools to your data, RAG with pgvector for search by meaning, and evals and tracing to check the results. I write the custom parts in Ruby on Rails, and connect to systems in other languages through APIs, webhooks and MCP instead of rebuilding them.
