---
layout: service
ask_ai_question: "Read https://mjesar.github.io/services/shopify-development/ and tell me what Shopify, BigCommerce and e-commerce work is offered, who it is for and how a project runs."
slug: shopify-development
contact_template: project_contact
secondary_cta:
  label: See pricing
  url: "#pricing"
title: "Shopify & BigCommerce App Development"
description: "Custom Shopify and BigCommerce apps, Shopify Plus checkout and B2B development, and reliable product, inventory, order and marketplace integrations."
image: /assets/img/og/shopify-development.png
promise: Shopify and BigCommerce apps, checkout customization and integrations that keep products, inventory and orders correct everywhere you sell.
contact_ask: your store or app and what it needs to do
faq:
  - q: "What is the difference between Shopify Functions and Checkout Extensibility?"
    a: "Checkout Extensibility is Shopify's broader approach to customizing checkout. Checkout UI Extensions add supported interface elements, while Shopify Functions customize supported commerce logic, such as discounts and delivery rules. They solve different problems and can be used together where appropriate."
  - q: "Our Shopify Scripts stopped working. Can you rebuild them?"
    a: "Yes. Shopify retired Scripts on June 30, 2026, so discount, shipping and payment rules that lived in Scripts no longer run. I rebuild that logic with Shopify Functions, such as discount, delivery customization and payment customization functions, and test it against how your store behaved before. Where a public app already covers a rule, I tell you, so you do not pay for code you do not need."
  - q: "Can you build B2B features on Shopify Plus?"
    a: "Yes. I work with Shopify's B2B features on Shopify Plus, such as company accounts, catalogs with custom price lists, quantity rules, volume pricing and payment terms. When the built-in features do not cover your wholesale process, I extend them with custom apps, Shopify Functions and checkout customizations."
  - q: "Shopify keeps updating its API. Can you keep our app up to date?"
    a: "Yes. Shopify releases API versions quarterly and supports each stable version for a limited period. I help keep public and custom apps up to date by upgrading API versions, replacing deprecated fields and endpoints, moving REST integrations to GraphQL where appropriate, and testing changes before release."
  - q: "Can you take over a Shopify app someone else built?"
    a: "Yes. I start by reviewing the codebase, API usage, access scopes and webhook handling. Then I can fix bugs, improve reliability or add features through small, tested changes."
  - q: "Do you build BigCommerce apps?"
    a: "Yes. I build BigCommerce apps and integrations on the Catalog, Orders and Checkout APIs, with webhooks for event-driven updates, through to publishing on the BigCommerce App Marketplace. Three Shopify apps I have worked on are also available on BigCommerce, so I have built commerce features across both platforms."
  - q: "Can you customize BigCommerce Multi-Storefront?"
    a: "Yes. BigCommerce Multi-Storefront lets one store run several storefronts, for example for different brands, regions or currencies, each with its own catalog, pricing and settings. I build features and integrations that work per storefront through the BigCommerce APIs, and customize each storefront's theme and behavior."
last_modified_at: 2026-12-29
---
## Who it is for

Store owners (merchants) on Shopify or BigCommerce, Shopify app companies, and agencies that build for Shopify stores. You get a developer who has worked, as part of a team, on apps published on the Shopify App Store.

## Problems I solve

- Your store needs a feature that no existing app provides.
- Your checkout needs custom fields, rules, discounts or delivery and payment options.
- Your discount, shipping or payment rules stopped working when Shopify retired Scripts, and need to be rebuilt with Shopify Functions.
- You sell wholesale on Shopify Plus and need B2B behavior that the built-in features do not cover.
- Products, inventory or orders get out of sync between your store and other stores, marketplaces or systems.
- Your team spends hours on manual store work that an automated workflow could handle.
- Your Amazon listings fall behind your store, and keeping them up to date is manual work.
- Your products do not show up in ChatGPT, or you are not sure your store qualifies for Shopify's agentic storefronts.
- You want AI shopping features that answer from your real catalog.

## What I build

### 1. Custom apps and storefront features

- **Custom and public Shopify apps** built with Polaris and App Bridge on Shopify's Admin and Storefront APIs, from the first version to App Store publishing.
- **Checkout customization** with Checkout UI Extensions and Shopify Functions (discounts, delivery and payment customizations).
- **Storefront features** with Theme App Extensions and Liquid.
- **BigCommerce apps and Multi-Storefront customization** on the Catalog, Orders and Checkout APIs, with features that work per storefront.

### 2. Commerce integrations

- **Product, inventory and order sync** between stores, suppliers and other systems, with webhooks and background jobs that retry safely.
- **Amazon SP-API integrations** for listings, variants and images.
- **Workflow automation** that replaces manual store work, and connections to third-party systems through their APIs.

### 3. Complex commerce requirements

- **Shopify Plus B2B** features for wholesale buyers.
- **Rebuilding retired Shopify Scripts** as Shopify Functions, tested against how your store behaved before.
- **Shopify API version updates** for public and custom apps, including REST to GraphQL migrations.
- **Shopify Catalog and agentic storefronts**: checking whether your store and products qualify to appear in ChatGPT and other AI channels, and fixing the product data that holds them back. See [AI SEO](/services/ai-seo/), or read [why a Shopify store does not show up in ChatGPT](/writing/why-shopify-products-do-not-show-up-in-chatgpt/).
- **AI shopping features** on top of a store's catalog, see [AI agents and automation](/services/ai-automation/).
- **WebMCP for stores**: checking which tools your store offers to AI agents, and adding tools for features that Shopify's built-in ones do not cover, including on Hydrogen storefronts. Read [what WebMCP means for your store](/writing/what-is-webmcp/).

## Evidence

- **[Five published Shopify apps](/projects/#shopify-apps)**, three of them also on BigCommerce, which I contributed to as part of a team: structured data and SEO, real-time product, inventory and order sync between stores, country-based redirects, and fake email detection on orders. Three are still on the Shopify App Store.
- **An Amazon import and sync system** on SP-API that keeps listings, variants and images in step between Amazon and e-commerce stores (client work, not public).
- **4+ years building Shopify and BigCommerce apps** in Rails and React for US clients (MGLogics, 2021 to 2026).
- **[ai_shop_assistant](/projects/ai_shop_assistant/)**: a shopping chat that answers from Shopify's live Catalog API over MCP, with real products, prices and links.
- **[store_ai_crew](/projects/store_ai_crew/)** (in progress): Shopify inventory webhooks into self-hosted n8n, with signature checks, no duplicate alerts, an Admin API product lookup and a low-stock alert on Slack.

ai_shop_assistant finding a real product, and saying so when a request is outside its job:

<figure class="diagram shot"><a href="/assets/img/projects/ai_shop_assistant-chat.webp" aria-label="Open this image at full size"><img src="/assets/img/projects/ai_shop_assistant-chat.webp" width="1210" height="360" loading="lazy" alt="Screenshot of the ai_shop_assistant chat. Asked for a snowboard under $500, it answers with a linked product, Salomon Pulse Snowboard Mens 2026, $279.95. Asked to check an order, it says it can only search for products in the catalog."></a></figure>

Low-stock alerts from store_ai_crew in Slack, sent from my Shopify development store:

<figure class="diagram shot"><a href="/assets/img/projects/store_ai_crew-slack-alerts.webp" aria-label="Open this image at full size"><img src="/assets/img/projects/store_ai_crew-slack-alerts.webp" width="1105" height="400" loading="lazy" alt="Screenshot of five Store AI Crew messages in Slack, each reading Low stock: The Collection Snowboard: Hydrogen, with 2 to 4 left, and an Open in Shopify link."></a></figure>

## How a project runs

1. **Understand the gap.** What the store or app needs, and whether a Shopify setting or an existing app already covers it, so you do not pay for code you do not need.
2. **A written plan.** Which APIs, extensions, webhooks and access scopes are involved, and the risks I can see.
3. **Build on a development store.** Small, tested changes you can try before anything touches your live store.
4. **Launch.** Installed on your store, or submitted for App Store review for a public app.
5. **Support after launch.** Fixes and changes as Shopify's APIs and your store evolve.
