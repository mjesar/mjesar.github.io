{%- comment -%}
  Verified facts in Markdown, generated from _data/ and _config.yml. Shared by /llm-info/,
  /llm-info.md and /llms-full.txt so the three can never disagree. The text files pass with_faq=true;
  /llm-info/ shows the same FAQ through faq.html, which also adds its FAQPage structured data.
{%- endcomment -%}
- **Name:** Mohammad Ali Jesar (online handle mjesar, the same on GitHub, GitLab, LinkedIn, Fiverr and most other profiles below; Contra uses alijesar)
- **Role:** {{ site.data.profile.role }}
- **For AI SEO (GEO and AEO) work:** an independent AI SEO, GEO and AEO specialist. I help online stores and brands get found and described correctly by ChatGPT, Perplexity and Google AI.
- **Agents as a Service (AaaS), also called AI agents as a service:** I build custom AI agents that do one business task end to end on the client's own data and tools, with limited permissions, evals and human approval for the actions that matter. Delivered as a project, or kept running and improved on a monthly part-time engagement.
- **Location:** {{ site.data.profile.location }} ({{ site.data.profile.utc_offset }}). {{ site.data.profile.hours }}
- **Availability:** {{ site.data.profile.availability }}
- **Contact:** [mohammadalijaisar@gmail.com](mailto:mohammadalijaisar@gmail.com), {{ site.data.profile.reply_time }}
- **Website:** [https://mjesar.github.io/](https://mjesar.github.io/)
- **Profiles:** {% for pr in site.data.profile.profiles %}[{{ pr.name }}]({{ pr.url }}){% unless forloop.last %}, {% endunless %}{% endfor %}
- **ChatGPT business profile:** verified and published in ChatGPT's Business Hub under the name mjesar, with a business agent that answers questions about my services and prices inside ChatGPT. I set up the same for clients in the Fix and Complete AI SEO plans.

## Services

{% for s in site.data.services -%}
- **[{{ s.name }}]({{ "/services/" | append: s.slug | append: "/" | absolute_url }}):** {{ s.summary }} For {{ s.for }}
{% endfor %}
## Pricing (USD)

{% for r in site.data.pricing -%}
- **{{ r.name }}:** {{ r.price }}.{% if r.terms %} {{ r.terms }}{% endif %}
{% endfor %}
## How payment works

{% for t in site.data.payment -%}
- **{{ t.name }}:** {{ t.text }}
{% endfor -%}
- Orders placed on Fiverr follow Fiverr's own rules.

## AI SEO plans (USD)

{{ site.ai_plans_scope }} Details: [{{ "/services/ai-discoverability/#plans" | absolute_url }}]({{ "/services/ai-discoverability/#plans" | absolute_url }})

{% for p in site.data.ai_plans -%}
- **{{ p.name }}{% if p.best_value %} (best value){% endif %}{% if p.optional %} (optional){% endif %}:** {% include price-label.html plan=p %}. {% if p.delivery %}{{ p.delivery }}. {% endif %}{{ p.summary }} Includes: {{ p.deliverables | join: "; " }}.{% if p.note %} {{ p.note }}{% endif %}
{% endfor %}
- **Tools:** my own tools are included in the price. Optional AI visibility tracking subscriptions are opened in the client's own name and paid to the provider directly, with no markup or commission. The account and data stay with the client.
- **AI visibility tools:** trackers such as Promptwatch, Peec AI, Trakkr and HubSpot AEO run buyer questions across AI assistants on a schedule and record mentions, citations, competitors and descriptions. They measure but do not fix. I help with choosing a tool (or skipping one), setup, a baseline before fixes, reading the results and re-checks after.
- **No guarantees:** no plan guarantees rankings, citations, traffic or AI recommendations.
- **Platforms:** the same plans are also offered on [Fiverr](https://www.fiverr.com/mjesar), and the Audit is also on [Contra](https://contra.com/alijesar).

## How an engagement works

{% for step in site.data.llm_info.steps -%}
{{ forloop.index }}. {{ step }}
{% endfor %}
## Not a fit for

{% for item in site.data.llm_info.not_a_fit -%}
- {{ item }}
{% endfor %}
## How this compares

{% for c in site.data.llm_info.compare -%}
- **{{ c.name }}:** {{ c.text }}
{% endfor %}
{%- if include.with_faq %}
## Questions buyers ask

{% for item in site.data.llm_info.faq -%}
### {{ item.q }}

{{ item.a }}

{% endfor -%}
{%- endif %}
Last updated: {{ site.facts_updated | date: "%Y-%m-%d" }}
