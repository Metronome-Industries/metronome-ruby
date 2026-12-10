# Changelog

## [3.14.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.13.1...v3.14.0) (2026-12-10)


### Features

* add fields and endpoint to support payment gated subscriptions ([63ac18f](https://github.com/Metronome-Industries/metronome-ruby/commit/63ac18fc0f00233934cfa5648e1e025b25df97a7))


### Chores

* promote SDK changes from staging ([955426a](https://github.com/Metronome-Industries/metronome-ruby/commit/955426a9b4fd26433b98a7fd181bc3f1a82f5581))

## [3.13.1](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.12.0...v3.13.1) (2026-12-07)

Adds customer filtering, invoice-suppression rules, package customizations, and billing schedule options.

### Features

- Filter customer lists by `stripe_customer_id` across active Stripe billing configurations. One Stripe customer ID can match multiple customers. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/6f8b7a9d7b017c7f2c2089e8cdca28ae21f9dae0).
- Set `unbillable_invoices_configuration` (Beta) when creating customers or setting billing configurations, and read the configured rules. Suppress invoice delivery by invoice type, currency, and maximum amount. [Configuration](https://github.com/Metronome-Industries/metronome-ruby/commit/cd376af4e4c0bb9e482dfdcd98787f067a4775d4); [customer creation](https://github.com/Metronome-Industries/metronome-ruby/commit/08ccabb9345e32a8524d92bfc45fb71dea42a12e).
- When creating contracts from packages, use `package_customizations` to add commits, credits, recurring commits/credits, subscriptions, scheduled charges, and rate overrides, or replace spend and prepaid-balance threshold configurations. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/cd376af4e4c0bb9e482dfdcd98787f067a4775d4).
- Configure package subscription aliases and billing-cycle anchors, and choose recurring commit/credit period anchors. [Subscription options](https://github.com/Metronome-Industries/metronome-ruby/commit/cd376af4e4c0bb9e482dfdcd98787f067a4775d4); [recurring anchors](https://github.com/Metronome-Industries/metronome-ruby/commit/ad847a2de21de7a2a0e51e626c84b6a3a69a18bb).
- Use `SEMI_ANNUAL` billing and recurrence frequencies in contract and package schedules and rate selection. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/cd376af4e4c0bb9e482dfdcd98787f067a4775d4).
- Select `TODAY` for supported Stripe billing-provider changes during contract edits. The change takes effect at the start of the current UTC day, bounded by the contract start date. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/6f8b7a9d7b017c7f2c2089e8cdca28ae21f9dae0).
- Read `payment_gate_config` on added commits in contract-edit responses and edit history. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/08ccabb9345e32a8524d92bfc45fb71dea42a12e).
- Read `quantity_to_fiat_conversion_rate` on invoice schedules for quantity-based postpaid commits to see the conversion rate from unused quantity units to invoice currency. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/88316f41169bc5f845f098c457701940d69a8df5).

### Documentation

- Explain recurring fees on usage invoices with `invoice_placement: ON_USAGE_INVOICE`. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/88316f41169bc5f845f098c457701940d69a8df5).
- Update customer-plan price-adjustment links to the current public guide. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/cd376af4e4c0bb9e482dfdcd98787f067a4775d4).
- Clarify that legacy customer-ID parameters in `billing_config` are ignored; use `billing_provider_customer_id`. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/2b95e54bfe706a7a1a670789fb623bbd886db481).

### Breaking changes

- Remove `TACKLE` from generated delivery-method enums. Update typed values to `direct_to_billing_provider`, `aws_sqs`, or `aws_sns`, as appropriate for your provider. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/2b95e54bfe706a7a1a670789fb623bbd886db481).
- Billing-provider configuration responses now return generated models instead of hashes. Use `configuration.to_h` before operations that require a Hash. [SDK change](https://github.com/Metronome-Industries/metronome-ruby/commit/2b95e54bfe706a7a1a670789fb623bbd886db481).

## [3.12.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.11.0-alpha.1...v3.12.0) (2026-10-27)

Adds public API support for quantity-based balances, pricing-unit management, and subscription updates. Contract listing now supports pagination; see the migration guidance below.

### Features

- Set `access_type` to `SPEND` or `QUANTITY` for commit and credit access schedules, and filter commits, balances, and net balances by access type. ([3f11961](https://github.com/Metronome-Industries/metronome-ruby/commit/3f119613eb1ca9bfdbe2d16ffc50d0110f159cce))
- Read the units deducted from quantity-based commits through invoice line-item `quantity_consumed`. ([62d2fac](https://github.com/Metronome-Industries/metronome-ruby/commit/62d2fac3d0d0f45b3c3de70d65e641395a8daa53))
- Update a billable metric's display name. ([bb67f19](https://github.com/Metronome-Industries/metronome-ruby/commit/bb67f193de2d7dfab3ee5162a5577c571674b37c))
- Create and archive custom pricing units. ([1da3c41](https://github.com/Metronome-Industries/metronome-ruby/commit/1da3c41b1a9efb110d27f50954b8114b634fd9d9))
- Read subscription product custom fields in contract responses, and rename subscriptions through contract edits. ([6fe8489](https://github.com/Metronome-Industries/metronome-ruby/commit/6fe84892ecc6330a41fec0329b2aa6183df8d224)) ([8441689](https://github.com/Metronome-Industries/metronome-ruby/commit/8441689bbd631599d97c0808447eebcd1d1a165b))
- Use `CUSTOM_DATE` as the billing-cycle anchor when creating a package. ([ae3f975](https://github.com/Metronome-Industries/metronome-ruby/commit/ae3f97579b8cc787427c62152344c3143b9f1a60))
- Configure the duration, rate type, and rollover fraction of commits created by prepaid-balance threshold billing. ([c0211f6](https://github.com/Metronome-Industries/metronome-ruby/commit/c0211f6daaa730d698ba053a95ec36b50c7be4e9))
- Set `include_composite_spend` to include spend from other composite products. ([8844080](https://github.com/Metronome-Industries/metronome-ruby/commit/884408098023336d329d4b644e7dc406ed25a333))
- Supply a `uniqueness_key` when adding a manual balance entry to prevent duplicate adjustments. ([95213a9](https://github.com/Metronome-Industries/metronome-ruby/commit/95213a9aa6e99539af27b48671f2f41c58726e04))
- Manage offset lifecycle notifications and list system notification types through `v2.notifications`. ([99e0bb8](https://github.com/Metronome-Industries/metronome-ruby/commit/99e0bb8631dc9aeb36e1111d064647dbf8cbe3eb))
- Include historical commit invoices when listing invoices with `include_historical_commit_invoices`. ([91338bc](https://github.com/Metronome-Industries/metronome-ruby/commit/91338bca0569f5423eba58d095f77fe94cef3887))

### Documentation

- Clarify that archiving an already archived threshold notification succeeds, and update links to the support portal. ([3f8d931](https://github.com/Metronome-Industries/metronome-ruby/commit/3f8d93141c9489a3eb3a896846491dcf8d823c22)) ([f545900](https://github.com/Metronome-Industries/metronome-ruby/commit/f5459008f431108d9e86c2cea41b385de3d14a81))

### Breaking changes

- V1 and V2 contract `list` methods now return a pagination object instead of `V1::ContractListResponse` or `V2::ContractListResponse`; those response classes are removed. Update explicit class references and type assertions. Use `page.data` for one page, `page.auto_paging_each` to process every contract, or `page.next_page?` / `page.next_page` for manual pagination. Requests accept `cursor` and `limit` (1–20); a single page contains at most 20 contracts. ([02a2ebe](https://github.com/Metronome-Industries/metronome-ruby/commit/02a2ebe01f4d29718377dd75c080db6f1bd71752))

## [3.11.0-alpha.1](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.10.0...v3.11.0-alpha.1) (2026-07-29)


### Features

* add release-please workflow ([#27](https://github.com/Metronome-Industries/metronome-ruby/issues/27)) ([03844d8](https://github.com/Metronome-Industries/metronome-ruby/commit/03844d89a8dcd94ae1af42a3adaab0e80e86c0ac))
* **release:** add App-token release workflow and in-PR overrides ([#30](https://github.com/Metronome-Industries/metronome-ruby/issues/30)) ([8e907d6](https://github.com/Metronome-Industries/metronome-ruby/commit/8e907d6a95aead3575af00f0123fa2762d7fca0c))
* **stlc:** dispatch custom-code seals to api ([3b86868](https://github.com/Metronome-Industries/metronome-ruby/commit/3b86868ff54438037af4f13ad6ae40409fa4b728))
* **stlc:** dispatch custom-code seals to api ([f3fc992](https://github.com/Metronome-Industries/metronome-ruby/commit/f3fc9929937ed044e5c3fa945ab4eb756260b1ff))


### Bug Fixes

* **stlc:** use bot token for sync ([d80fe13](https://github.com/Metronome-Industries/metronome-ruby/commit/d80fe13b320e348522129cdb8d4dbef19b030572))
* **stlc:** use bot token for sync ([25835bf](https://github.com/Metronome-Industries/metronome-ruby/commit/25835bfd8586274cdf7399cf4ffb74bb891e47b4))


### Chores

* initial promote from stlc staging ([a7c3956](https://github.com/Metronome-Industries/metronome-ruby/commit/a7c39562193758c563806594397f9c2b0df131dc))
* promote SDK changes from staging ([7659721](https://github.com/Metronome-Industries/metronome-ruby/commit/7659721dfa9b8482fb4c7c342e521f9d8f69c30c))
* **stlc:** reconcile production history into staging ([fbc1ce6](https://github.com/Metronome-Industries/metronome-ruby/commit/fbc1ce606c5ebe8377109b919bb9750fde62bfc2))
* **stlc:** reconcile Ruby production history into staging ([7984d3e](https://github.com/Metronome-Industries/metronome-ruby/commit/7984d3e146fffba603062f6d4e2cd54833c6ef89))

## 3.10.0 (2026-07-23)

Full Changelog: [v3.9.0...v3.10.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.9.0...v3.10.0)

### Features

* [ORCH-2018] fixes type issues created from breaking gql changes ([f21c903](https://github.com/Metronome-Industries/metronome-ruby/commit/f21c90353a4ad56440c447b713624df8b1583f3f))
* Add add_credit_type_conversions field to update_rate_card ([f9d1ca5](https://github.com/Metronome-Industries/metronome-ruby/commit/f9d1ca5a365285e27b63f89a1720e98e2685f3e4))
* Add cost_basis to commits ([276ba9b](https://github.com/Metronome-Industries/metronome-ruby/commit/276ba9b96f7784fa142a6ed5caf1fbe9edf32df5))
* Add daily recurring commit description to docs ([22ce79a](https://github.com/Metronome-Industries/metronome-ruby/commit/22ce79af31f1e1585ee16d53ea8103e23b9141ee))
* add stlc SDK generation workflow to api repo ([fe49163](https://github.com/Metronome-Industries/metronome-ruby/commit/fe49163f7be32e3eb9248c19b77d8d73a9c53687))
* Docs: embeddable dashboard doc updates ([6cdc3fb](https://github.com/Metronome-Industries/metronome-ruby/commit/6cdc3fbb56a486febbcb27b6c40b2169b965df93))
* Kmd/remove supersede from contract transition ([260c042](https://github.com/Metronome-Industries/metronome-ruby/commit/260c042cf1c63a78a9eb4687b78d11c07544af45))
* Plumb applicable_contract_ids in edit customer commit ([b35217d](https://github.com/Metronome-Industries/metronome-ruby/commit/b35217d2002003b7bbe3432a3bc2bcff3599999f))
* **stlc:** configurable CI runner and private-production-repo support in workflow templates ([702930f](https://github.com/Metronome-Industries/metronome-ruby/commit/702930fbea60e526f6bdbd68bc1d3fceb7c1355b))


### Bug Fixes

* remove webhook config that overwrites custom code ([d015d08](https://github.com/Metronome-Industries/metronome-ruby/commit/d015d08d5b3b8279626635a9e4136cce74fc5bbb))


### Chores

* update tracking files for promote workflow ([3b6573c](https://github.com/Metronome-Industries/metronome-ruby/commit/3b6573c4116bbe414677ac23afa186ad5f106b40))

## 3.9.0 (2026-07-02)

Full Changelog: [v3.8.0...v3.9.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.8.0...v3.9.0)

### Features

* [ORCH-1875] add billing config schedule to api ([d99c67a](https://github.com/Metronome-Industries/metronome-ruby/commit/d99c67a326f711abccba75cac0d8bb840a79583d))

## 3.8.0 (2026-06-29)

Full Changelog: [v3.7.0...v3.8.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.7.0...v3.8.0)

### Features

* [🪿] Remove `allow-subscriptions-custom-billing-anchor` feature flag ([4a67399](https://github.com/Metronome-Industries/metronome-ruby/commit/4a673991f9369fe744bc3a5a2f854c14c9b497ac))
* Add `Action` and `Action_hover` theme color options to embeddable dashboard ([ad6641d](https://github.com/Metronome-Industries/metronome-ruby/commit/ad6641d4ff8118e8acc920c143adb6e57bfd4201))
* Add alert specifiers to  for `low_remaining_contract_credit_and_commit_balance_reached` threshold notification creation payload ([8dccadf](https://github.com/Metronome-Industries/metronome-ruby/commit/8dccadf1cc4077759e004a8802cb603971b6f978))
* Add any_commit_and_credit_ids to override specifier fields ([797cfca](https://github.com/Metronome-Industries/metronome-ruby/commit/797cfca1e8f5179b99887b99ccbf8391366cdb74))
* add getSubscriptionSeatsHistory to Node SDK ([d288a2a](https://github.com/Metronome-Industries/metronome-ruby/commit/d288a2a109b6f0d6e0c45cdd4d3a8ab64ec9732c))
* Add notification_metadata to four API endpoints (Anthropic-only) ([fb4e252](https://github.com/Metronome-Industries/metronome-ruby/commit/fb4e252118ebc3ce523e12074af87a90dadf712a))
* added created by to commits ([a11cb6f](https://github.com/Metronome-Industries/metronome-ruby/commit/a11cb6fe06264f5d348818e77c8b1b1bb560b339))
* **CONN-980:** add contract_id, invoice_type, show_unbillable_invoices to embeddable dashboard API ([cccf877](https://github.com/Metronome-Industries/metronome-ruby/commit/cccf877456c646c28569fbf9e4e86cec7b32faf6))
* createdBy description specifies excluding system created commits ([d492e50](https://github.com/Metronome-Industries/metronome-ruby/commit/d492e5019a404dd6cfd0606a7fa959e45e79d42c))
* daily recurrence frequency for recurring commits ([b143c69](https://github.com/Metronome-Industries/metronome-ruby/commit/b143c690a98329e91830210aebb56d9fd910b8d3))
* Docs: Update v1.yml ([2b13cb9](https://github.com/Metronome-Industries/metronome-ruby/commit/2b13cb9e673f4af7a8413c581e8b0722f98905c2))
* Revert "[pgs] Remove `allow-subscriptions-custom-billing-anchor` and proration rounding feature flags" ([804fc62](https://github.com/Metronome-Industries/metronome-ruby/commit/804fc62384bd67a65e9f022349d8af18e7faf3e8))
* Revert "Revert "[pgs] Remove `allow-subscriptions-custom-billing-anchor` and proration rounding feature flags"" ([b5532d9](https://github.com/Metronome-Industries/metronome-ruby/commit/b5532d9ec1866c08629b7f7616bdb7eb12a2f541))
* skip seat IDs from balances ([242fa91](https://github.com/Metronome-Industries/metronome-ruby/commit/242fa91291d812744c214497ee2f87e03c20e048))
* Update copy ([911d292](https://github.com/Metronome-Industries/metronome-ruby/commit/911d2924cef101ec49077fe8a859e7b9a9d3f083))


### Bug Fixes

* **client:** send content-type header for requests with an omitted optional body ([4d4e05a](https://github.com/Metronome-Industries/metronome-ruby/commit/4d4e05aa6c499bc6f51e60d134225cccc49767d0))


### Chores

* (internal) Add description for threshold balance specifiers fields ([bbc523a](https://github.com/Metronome-Industries/metronome-ruby/commit/bbc523aae016d1a9d907bdae0a656164ffd242de))
* **internal:** bound formatter parallelism to CPU count ([b497f47](https://github.com/Metronome-Industries/metronome-ruby/commit/b497f478f4d039c50d4cf2366bd2d492d0489002))


### Documentation

* add RPS limit and batch recommendation to addRate endpoint ([aad17f7](https://github.com/Metronome-Industries/metronome-ruby/commit/aad17f7960f3caad7db5c4e4d3d78e1308b92676))

## 3.7.0 (2026-05-29)

Full Changelog: [v3.6.0...v3.7.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.6.0...v3.7.0)

### Features

* [LAUNCH-2814] editContract returns full edit in the response ([fd684bc](https://github.com/Metronome-Industries/metronome-ruby/commit/fd684bc491dc2083911a144ba0a455385eaf315d))
* [orch-1860] remove all deprecated `/payments/*` endpoints from API ([1c6cdb1](https://github.com/Metronome-Industries/metronome-ruby/commit/1c6cdb1d7629e6a29adc78a1dbd460eebbbab08b))
* create contract returns contract data ([16469e5](https://github.com/Metronome-Industries/metronome-ruby/commit/16469e57c6563dd35b5b2f3cf05893a69ec7d406))
* nikku-orch-1723-update-create-contract ([a5de974](https://github.com/Metronome-Industries/metronome-ruby/commit/a5de9740f141a211e0435fff858ceca62d2b5359))


### Chores

* (internal) Add threshold balance specifier to contract create & edit, package create and both contract and package retrievals ([eb1049d](https://github.com/Metronome-Industries/metronome-ruby/commit/eb1049d2826865a29710c274e13cc311005a0e91))

## 3.6.0 (2026-05-18)

Full Changelog: [v3.5.0...v3.6.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.5.0...v3.6.0)

### Features

* [docs] fix typo in "Create a Contract" [1] page ([1c944c1](https://github.com/Metronome-Industries/metronome-ruby/commit/1c944c186c83b405e283708850d5a608e6c21ed6))
* [orch-383] fix API docs for one-off payment-gated commits ([a4d2798](https://github.com/Metronome-Industries/metronome-ruby/commit/a4d27985195453b3546b5ecd8a420b4d768110db))
* Add alert specifiers to contract create API ([51db5ed](https://github.com/Metronome-Industries/metronome-ruby/commit/51db5ed0d8954978ac23e2ddc30a6b542a535828))
* add contract_id filter to list invoices endpoint ([a304fbe](https://github.com/Metronome-Industries/metronome-ruby/commit/a304fbe7fbdec29e84f6d7e00757ac8d53c4ddf2))
* add invoice type filter for list invoices api ([872e130](https://github.com/Metronome-Industries/metronome-ruby/commit/872e1300646c989ab9d1ae057358213651f140d9))
* Add list seat balances API endpoint to SDK ([b00dd28](https://github.com/Metronome-Industries/metronome-ruby/commit/b00dd2876202080710203143d27a3b592aa7333b))
* Add regenerated_from_invoice_id to getInvoice response ([4fcd94f](https://github.com/Metronome-Industries/metronome-ruby/commit/4fcd94f52de907beea33c5f619ee529cdf2ee295))
* Add sql_breakdown_granularity flag to product create/edit ([101c0ef](https://github.com/Metronome-Industries/metronome-ruby/commit/101c0efded08535d01f7d5ef67b80c3325be7e5a))
* added custom fields to create contract with package ([3df5eaf](https://github.com/Metronome-Industries/metronome-ruby/commit/3df5eafd29b0d030f2de6c9b1da6bd0f2d83fefd))
* doc updates ([a38c0ad](https://github.com/Metronome-Industries/metronome-ruby/commit/a38c0adccd0a9de33f91052cef6f8db0bfd054ba))
* Limit spend breakdown/seat balances to 100 vals ([019e16c](https://github.com/Metronome-Industries/metronome-ruby/commit/019e16ca2e5091d75d9674d3c1ae58e4af6c8786))
* Pranadreddy/launch 2486 remove dead billing anchor date field from api ([880922c](https://github.com/Metronome-Industries/metronome-ruby/commit/880922c776ce6b9026338097d22629153b06790d))
* support setting headers via env ([70a6689](https://github.com/Metronome-Industries/metronome-ruby/commit/70a66896bf1c85734adbcc3f90ec88e91b3b124d))
* Update stainless.yml to include Java configuration logic ([caadd1b](https://github.com/Metronome-Industries/metronome-ruby/commit/caadd1bcdfe6e513fa45e1ffe7ba16be4078f8e0))
* wip ([d85557d](https://github.com/Metronome-Industries/metronome-ruby/commit/d85557d5c8d4e42eaedeeb01d52e925cfaec2bf5))


### Bug Fixes

* add archived_at to Credit schema (parity with Commit) ([c4cb0de](https://github.com/Metronome-Industries/metronome-ruby/commit/c4cb0de6639d6260cd5cd4991c2bdbbca9a56308))
* **client:** elide content type header on requests without body ([3229b9e](https://github.com/Metronome-Industries/metronome-ruby/commit/3229b9ea9655734024eeacf899aef1559401c950))


### Chores

* configure new SDK language ([2318d44](https://github.com/Metronome-Industries/metronome-ruby/commit/2318d447232cd1368c1be58b004f4e56f6ec58f8))
* configure new SDK language ([c604e19](https://github.com/Metronome-Industries/metronome-ruby/commit/c604e191054d276f6620fe43ef76543c000703ee))
* configure new SDK language ([85c2a71](https://github.com/Metronome-Industries/metronome-ruby/commit/85c2a714681224c4e5b654ae2a0ffa0ff478c269))
* configure new SDK language ([7f6bb80](https://github.com/Metronome-Industries/metronome-ruby/commit/7f6bb80a5e0f7838849aa1fef4e255ac7a7c6d44))
* **internal:** more robust bootstrap script ([3f8dd59](https://github.com/Metronome-Industries/metronome-ruby/commit/3f8dd59db3d7878d6232f01d0fda804657de3e2a))

## 3.5.0 (2026-04-18)

Full Changelog: [v3.4.0...v3.5.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.4.0...v3.5.0)

### Features

* add override created at in api responses ([87dbd21](https://github.com/Metronome-Industries/metronome-ruby/commit/87dbd21032840c620459273377db9bb272cbfd22))
* Add recurring_commit_ids and remove recurring_credit_ids from api ([792197c](https://github.com/Metronome-Industries/metronome-ruby/commit/792197c773eb6235d4c29745b813d950746214dd))
* Docs: Dd/update balance guides ([a0c43b0](https://github.com/Metronome-Industries/metronome-ruby/commit/a0c43b07ceaa54836c753c40dc31a900ead0f30c))
* Enable OIDC auth for npm publisher ([6db4272](https://github.com/Metronome-Industries/metronome-ruby/commit/6db427233a322a94667e5e35e0de4aa8eb17fdde))
* External fixes for rollover credits ([6478a14](https://github.com/Metronome-Industries/metronome-ruby/commit/6478a14a3efa407fd1738dfcd94fc57719ced31d))
* Fully document CreditAdd/CreditUpdate fields in API spec ([eb852a3](https://github.com/Metronome-Industries/metronome-ruby/commit/eb852a392fc610d2a7207d06884bbf2061c11954))
* Fully document CreditAdd/CreditUpdate fields in API spec ([f0581f3](https://github.com/Metronome-Industries/metronome-ruby/commit/f0581f37f25e052401a9662c41580bd252f42ec8))
* Map missing `contract_name` when returning Packages ([3eee272](https://github.com/Metronome-Industries/metronome-ruby/commit/3eee272e7797350e99f372996728453946284d16))
* **ORCH-1361:** add priority to threshold commit OpenAPI schemas ([6461ec2](https://github.com/Metronome-Industries/metronome-ruby/commit/6461ec2ca1efd1b9a09cf33a4c5774dad5f535d1))
* ORCH-1410: Add discount_configuration to POST v2/contracts/edit ([852219d](https://github.com/Metronome-Industries/metronome-ruby/commit/852219d69ee7cb5e22fdb3e9b0611c463b191f67))
* remove dead field, pipe day through to MRI, return day when get package ([17f2939](https://github.com/Metronome-Industries/metronome-ruby/commit/17f2939a021072c53619250274aa89278fdb20d4))
* Support nullable discount fraction on contract update inputs ([c67304b](https://github.com/Metronome-Industries/metronome-ruby/commit/c67304b1a4a9d5ab1761e220e36d3bd1f71e153b))


### Bug Fixes

* align path encoding with RFC 3986 section 3.3 ([cba23c1](https://github.com/Metronome-Industries/metronome-ruby/commit/cba23c1734d5642be93612e3d562c43ce5281567))
* **internal:** correct multipart form field name encoding ([7744335](https://github.com/Metronome-Industries/metronome-ruby/commit/774433578aef086d6997faccc6e48e97c7381ec8))
* multipart encoding for file arrays ([824320c](https://github.com/Metronome-Industries/metronome-ruby/commit/824320cdfbacbeac8650c6179280d0a71eb24b44))
* variable name typo ([802a290](https://github.com/Metronome-Industries/metronome-ruby/commit/802a290f7a1eb290c8aad3ec0a6c7ad9eeed20bd))


### Chores

* **ci:** skip lint on metadata-only changes ([f14cdaa](https://github.com/Metronome-Industries/metronome-ruby/commit/f14cdaa8a02129e73fc1b32914ae14146b56b4ad))
* **ci:** support opting out of skipping builds on metadata-only commits ([6f4c5bc](https://github.com/Metronome-Industries/metronome-ruby/commit/6f4c5bc8f054ccafa69ba30514c91657021e871f))
* **internal:** tweak CI branches ([71b11a6](https://github.com/Metronome-Industries/metronome-ruby/commit/71b11a6dba46733ffec3b0ab10d5812308972c19))
* **internal:** update gitignore ([dd4bfc8](https://github.com/Metronome-Industries/metronome-ruby/commit/dd4bfc8cae02b3edd68f1104a07b982a6e2c1b3b))
* **tests:** bump steady to v0.19.4 ([da62d02](https://github.com/Metronome-Industries/metronome-ruby/commit/da62d027d99e26ef0f961336fd08af2926365d99))
* **tests:** bump steady to v0.19.5 ([76ea6a0](https://github.com/Metronome-Industries/metronome-ruby/commit/76ea6a0aaf684bc2e7c691fa860c8877e1943dc0))
* **tests:** bump steady to v0.19.6 ([1368bba](https://github.com/Metronome-Industries/metronome-ruby/commit/1368bbac0a69aa766786a9ed78d9195c73b31d09))
* **tests:** bump steady to v0.19.7 ([5e94fed](https://github.com/Metronome-Industries/metronome-ruby/commit/5e94fed2cf97a1b3a7565ac18952c70b47040847))
* **tests:** bump steady to v0.20.1 ([069329c](https://github.com/Metronome-Industries/metronome-ruby/commit/069329ca1cc50b77a5b76a057eae32e732066697))
* **tests:** bump steady to v0.20.2 ([add7ae8](https://github.com/Metronome-Industries/metronome-ruby/commit/add7ae85ea63ebeacbf3cf754ef7bd48a92c701d))
* **tests:** bump steady to v0.22.1 ([5908006](https://github.com/Metronome-Industries/metronome-ruby/commit/5908006482ed816f9960dc00e727f05067f2d0bc))


### Refactors

* **tests:** switch from prism to steady ([e8f7dbc](https://github.com/Metronome-Industries/metronome-ruby/commit/e8f7dbc646afdfa31bcce4a580e863258f76dd06))

## 3.4.0 (2026-03-11)

Full Changelog: [v3.3.0...v3.4.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.3.0...v3.4.0)

### Features

* (docs): update documentation for /usage/groups ([cb98f76](https://github.com/Metronome-Industries/metronome-ruby/commit/cb98f762fd49b8bc4bf1db518c4b3fca2dfbdd76))
* Add archive_billing_configurations endpoint ([693b236](https://github.com/Metronome-Industries/metronome-ruby/commit/693b236a57927c30bee80fa18708b335d5b3216c))
* **client:** add webhook support ([b80cc07](https://github.com/Metronome-Industries/metronome-ruby/commit/b80cc07d79fc8f86ee10c081260c60f72421b2cc))
* Enable rollover fraction on credits ([8cb1d11](https://github.com/Metronome-Industries/metronome-ruby/commit/8cb1d11bea6edbf2c37ebe651f37b5daea0c8e51))


### Chores

* **ci:** skip uploading artifacts on stainless-internal branches ([80252b9](https://github.com/Metronome-Industries/metronome-ruby/commit/80252b925a2136ac68afdcbc57105656b6b93d8e))
* **test:** do not count install time for mock server timeout ([c95574c](https://github.com/Metronome-Industries/metronome-ruby/commit/c95574c224e6565840f2c6ac6e47970ac151a5d4))

## 3.3.0 (2026-03-03)

Full Changelog: [v3.2.0...v3.3.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.2.0...v3.3.0)

### Features

* Skip stainless for non-GA's minimum config ([2205c30](https://github.com/Metronome-Industries/metronome-ruby/commit/2205c30516e9bff2446973db2590aace1e6a183a))


### Chores

* **ci:** add build step ([aac2ac7](https://github.com/Metronome-Industries/metronome-ruby/commit/aac2ac79783eaa45e1b4dd7486aae959f07231c4))

## 3.2.0 (2026-03-02)

Full Changelog: [v3.1.0...v3.2.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.1.0...v3.2.0)

### Features

* [ORCH-1333] removes AVALARA enum value from PaymetGateConfig ([ae00dc5](https://github.com/Metronome-Industries/metronome-ruby/commit/ae00dc54be07aa638d65dba0d3ce410ba9ba51f4))
* [orch-759] add `archiveCustomerRevenueSystemConfigurations` endpoint to API ([947cc3a](https://github.com/Metronome-Industries/metronome-ruby/commit/947cc3a597e726934a13f6493e5cc41c5333dd4b))
* Add minimum config to percentage and tiered percentage overwrites ([e4f1ac6](https://github.com/Metronome-Industries/metronome-ruby/commit/e4f1ac694574df4b6ff541783a57ec755a39117a))
* **api:** add minimum_config to rates/commits, specialized override tier types ([53c5cc8](https://github.com/Metronome-Industries/metronome-ruby/commit/53c5cc86ae5654a9a2052a01685f85763d344aaa))
* **api:** add netsuite billing provider to customers ([612a0b4](https://github.com/Metronome-Industries/metronome-ruby/commit/612a0b415510439e8cab101f449b45560ee5ebcd))
* **api:** add subscription_id field to invoice line items ([592027f](https://github.com/Metronome-Industries/metronome-ruby/commit/592027fcf304b460c86efdad5b60a62030a5d87f))
* **api:** support compound group keys in `v1/usage/groups` endpoint ([71d6b72](https://github.com/Metronome-Industries/metronome-ruby/commit/71d6b720f413295fb3cc90611ff8511692ad9ebd))
* update stainless sdk to include new package endpoints ([8599260](https://github.com/Metronome-Industries/metronome-ruby/commit/8599260388e5aaa5351af677cead0f5367273b5c))


### Bug Fixes

* **client:** loosen json header parsing ([b6a47c9](https://github.com/Metronome-Industries/metronome-ruby/commit/b6a47c9741309acba2d0fc7bcfeff7e8083108c3))
* **client:** serialize query parameters properly ([b3487d5](https://github.com/Metronome-Industries/metronome-ruby/commit/b3487d50e0477ccc61fb918a607a12eae7b2580d))
* properly mock time in ruby ci tests ([6469efe](https://github.com/Metronome-Industries/metronome-ruby/commit/6469efe98957025a21c45f8bea123f0862163037))


### Chores

* **api:** remove priority field from contracts ([8b768ca](https://github.com/Metronome-Industries/metronome-ruby/commit/8b768caf4b279de4f5f8e859a60baa1fae85bdea))
* configure new SDK language ([d029725](https://github.com/Metronome-Industries/metronome-ruby/commit/d0297256192d340b338cb8928708d15b7daa934a))
* **docs:** add missing descriptions ([67fc1c1](https://github.com/Metronome-Industries/metronome-ruby/commit/67fc1c199518a6e40923d1f31ddd3302980d451a))
* update mock server docs ([9a1b8ff](https://github.com/Metronome-Industries/metronome-ruby/commit/9a1b8ffc1423b9b038b02c248cfdabb0899a71ca))

## 3.1.0 (2026-02-04)

Full Changelog: [v3.0.0...v3.1.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v3.0.0...v3.1.0)

### Features

* Add `exclude` field to commit and override specifiers shape in the API ([f84b976](https://github.com/Metronome-Industries/metronome-ruby/commit/f84b9764622bc2eabf82eac2d93d3ca8df6deb75))
* **api:** Add getNetBalance endpoint ([eea5549](https://github.com/Metronome-Industries/metronome-ruby/commit/eea5549ea2e070596e78b4053eb65bc7a4bf5b04))
* bump schema version and update code to support TieredPercentage rate ([074cabf](https://github.com/Metronome-Industries/metronome-ruby/commit/074cabf0c588f01a35c0d3052ad8f5fae613d7d0))
* Expose add revenue config in edit contract api ([0d2838f](https://github.com/Metronome-Industries/metronome-ruby/commit/0d2838fd40981b134a5458fd99fc4ebaf8bf85bb))
* release account hierarchy ([a65ee30](https://github.com/Metronome-Industries/metronome-ruby/commit/a65ee30e99187f89918b22c8b57c16be395ff8cf))
* update api to allow editing net payment terms ([07aebe1](https://github.com/Metronome-Industries/metronome-ruby/commit/07aebe12f24e87988d0100ed9f288eb12a6e21a2))


### Bug Fixes

* **client:** always add content-length to post body, even when empty ([58347c8](https://github.com/Metronome-Industries/metronome-ruby/commit/58347c878c115b860e2496fbd10a6a7d3b8db02f))
* **docs:** fix mcp installation instructions for remote servers ([b1d0986](https://github.com/Metronome-Industries/metronome-ruby/commit/b1d098615709412d777dcbe4f261a14fa708bfe5))


### Chores

* **docs:** remove www prefix ([5b0a241](https://github.com/Metronome-Industries/metronome-ruby/commit/5b0a241f6a7fb97bf298aa830241efcb71681712))


### Documentation

* Update package docs for GA ([861c4a2](https://github.com/Metronome-Industries/metronome-ruby/commit/861c4a2ed4bb0521131079ba2e726b3725f6de0c))

## 3.0.0 (2026-01-17)

Full Changelog: [v2.2.0...v3.0.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v2.2.0...v3.0.0)

### Features

* [ORCH-739] expose rev rec data in api ([1e5912a](https://github.com/Metronome-Industries/metronome-ruby/commit/1e5912a60dd3bbfb37740057beac9055f96911e4))
* [ORCH-739] expose rev rec data in api ([ea99ea2](https://github.com/Metronome-Industries/metronome-ruby/commit/ea99ea27275244d1854395b0906bf1402f09308f))
* add recurring commit ID and subscription config to commit/credit response schema ([87a38ed](https://github.com/Metronome-Industries/metronome-ruby/commit/87a38ed2828cac15073a4650347ff2b6d3c14935))
* Add support for custom fields on package terms ([e6ca46b](https://github.com/Metronome-Industries/metronome-ruby/commit/e6ca46b3d30e047799c76d5b6e9407622c94f027))
* remove use list prices config in requests and responses ([44e02d3](https://github.com/Metronome-Industries/metronome-ruby/commit/44e02d367bedd33dca17c34d45006d21ef630abd))
* Revert [ORCH-739] expose rev rec data in api ([656d322](https://github.com/Metronome-Industries/metronome-ruby/commit/656d322008021add127b8b6a76e70f3576090e2b))


### Chores

* fix typo in descriptions ([fdce90d](https://github.com/Metronome-Industries/metronome-ruby/commit/fdce90df6ae0e1223005482011560ba7eb53821c))
* **internal:** codegen related update ([64bba19](https://github.com/Metronome-Industries/metronome-ruby/commit/64bba1958c92d4d260271fffc212a7ac904fe881))
* **internal:** codegen related update ([3237dc8](https://github.com/Metronome-Industries/metronome-ruby/commit/3237dc894931f5a4a4504f545f46be1a0d9b8841))
* **internal:** update `actions/checkout` version ([5aa0985](https://github.com/Metronome-Industries/metronome-ruby/commit/5aa09854840915a76d003d2e94ea7b25478ca198))


### Documentation

* prominently feature MCP server setup in root SDK readmes ([353dc18](https://github.com/Metronome-Industries/metronome-ruby/commit/353dc181c9ce9b55c3e588849391c257ca6e79d8))

## 2.2.0 (2025-12-18)

Full Changelog: [v2.1.0...v2.2.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v2.1.0...v2.2.0)

### Features

* [ORCH-605] uses x-mint groups to enable conditional rendering of gated revenue system config apis ([22ceee8](https://github.com/Metronome-Industries/metronome-ruby/commit/22ceee870bf6b1642ff4283b37485be599658e47))
* [ORCH-752] Update contract creation endpoints to allow setting revenue system configuration ([c2ca4f7](https://github.com/Metronome-Industries/metronome-ruby/commit/c2ca4f7ef46b0ead89b74a6e75a37a2ba55d9dc8))
* Add `commit_transactions` to the body of `/upsertAvalaraCredentials` endpoint ([d99cab3](https://github.com/Metronome-Industries/metronome-ruby/commit/d99cab3cda4f2da4f80ec925c76583e31ea1763a))
* Add `seat_filter` field to creation request and response parameters of the alert object ([165e3f0](https://github.com/Metronome-Industries/metronome-ruby/commit/165e3f0deab903b00fb7b4b235179b52a4f8093f))
* add quantity to plan pricing adjustment response ([cbf2539](https://github.com/Metronome-Industries/metronome-ruby/commit/cbf2539bbab6fac9f0d4984cd0f88c9f6b0ceea2))
* adds external_payment_id to ExternalInvoice ([ff5f18f](https://github.com/Metronome-Industries/metronome-ruby/commit/ff5f18f6b14e08b4c499689ca329b357a03177a9))
* everything ([6188141](https://github.com/Metronome-Industries/metronome-ruby/commit/618814115adbe126a1b0b5a330244034a14c98f7))
* GET-6845 get openapi specs ready for GA ([dc48f09](https://github.com/Metronome-Industries/metronome-ruby/commit/dc48f094c3283251a7f452aa4cc3db917ee7eba6))
* include aggregation BM info from searchEvents ([ea0dfc0](https://github.com/Metronome-Industries/metronome-ruby/commit/ea0dfc021a244b0e0d3ebfbcdacfc053f5194b61))
* ORCH-833/948/946/947 - updated the API to accept aws_customer_account_id all gated behind a feature flag ([4c2e292](https://github.com/Metronome-Industries/metronome-ruby/commit/4c2e2926ed8b6d0844b3670312f9780f14df2beb))
* remove beta language, FF, stainless skip ([b504def](https://github.com/Metronome-Industries/metronome-ruby/commit/b504defa5b97aa3f622bbc746e76ac12691d1e90))
* Return values for set customer billing configuration endpoint ([1641a74](https://github.com/Metronome-Industries/metronome-ruby/commit/1641a74439ebf507fb85f0478bbd056f6047c173))
* update create alert api to allow LowRemainingSeatBalanceReached alert ([54a60e6](https://github.com/Metronome-Industries/metronome-ruby/commit/54a60e6027b889e61554b7a006c780e3a9fc4815))


### Bug Fixes

* better thread safety via early initializing SSL store during HTTP client creation ([341992d](https://github.com/Metronome-Industries/metronome-ruby/commit/341992d633b9191d24209713f5f6a734d2229601))
* calling `break` out of streams should be instantaneous ([0db918b](https://github.com/Metronome-Industries/metronome-ruby/commit/0db918bb075b3420715faf0e73ef96cc01d58697))
* issue where json.parse errors when receiving HTTP 204 with nobody ([7a27bb6](https://github.com/Metronome-Industries/metronome-ruby/commit/7a27bb648e886deaf33358cde8f5c3c5d80ccf42))


### Chores

* **client:** send user-agent header ([379e4e4](https://github.com/Metronome-Industries/metronome-ruby/commit/379e4e46eb858bce94633dd193fbc1526ea1c42c))
* explicitly require "base64" gem ([5d4a7dc](https://github.com/Metronome-Industries/metronome-ruby/commit/5d4a7dc568346f2fc33ab39cf1517582923d98d5))
* **internal:** codegen related update ([9878983](https://github.com/Metronome-Industries/metronome-ruby/commit/9878983e4d67b0d04d543d7a49afdd14e9eb4f73))


### Documentation

* document missing fields for schemas related to recurring credits and commits ([d848e15](https://github.com/Metronome-Industries/metronome-ruby/commit/d848e159b2046aebccea5d2b3915779adf891791))

## 2.1.0 (2025-10-31)

Full Changelog: [v2.0.0...v2.1.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v2.0.0...v2.1.0)

### Features

* [ORCH-282] plumb `payment_method_id` to the payment gateway object ([bba092f](https://github.com/Metronome-Industries/metronome-ruby/commit/bba092fbe0b66d2f2df6187c579bdc0458375a65))
* [ORCH-797] add billing_provider_error to invoice.external_invoice ([7f77e42](https://github.com/Metronome-Industries/metronome-ruby/commit/7f77e42d219f720783d480096248bf153e771336))
* Add avalara creds + billing provider APIs to SDK. Add avalara creds API to docs. ([9808e39](https://github.com/Metronome-Industries/metronome-ruby/commit/9808e39003df39e50183c64e806ef4589819353d))
* add beta tag to stripe auto charge items ([652727e](https://github.com/Metronome-Industries/metronome-ruby/commit/652727e1f6df7269a3b6db00f401460aab32ce6d))
* add exclude_zero_balances field behind a FF for anthropic ([9e7b1a4](https://github.com/Metronome-Industries/metronome-ruby/commit/9e7b1a461fe7eb13fd846f18f0ea329f6b1083b7))
* add METRONOME to BillingProvider type ([2f7e988](https://github.com/Metronome-Industries/metronome-ruby/commit/2f7e9882bf53acae0356e748be68e37067ef9bd9))
* docs(api) Documentation for seat-based subscription linked recurring commits beta release ([2e53b04](https://github.com/Metronome-Industries/metronome-ruby/commit/2e53b04d23b9e49184bd91d32c712a4c59a73f0a))
* handle thread interrupts in the core HTTP client ([db696fe](https://github.com/Metronome-Industries/metronome-ruby/commit/db696fe074207b842d076aaafa549c5695c87dd5))
* ignore_duplicates ([cd50ce6](https://github.com/Metronome-Industries/metronome-ruby/commit/cd50ce63586d55d98557e050024cad863be60b99))
* internal: moving plans docs to deprecated section of new docs site ([f5f12b4](https://github.com/Metronome-Industries/metronome-ruby/commit/f5f12b4af2bbc39d892b885b6b6f768128330806))
* not ready for review ([efabbf6](https://github.com/Metronome-Industries/metronome-ruby/commit/efabbf64195a0575e5136ba7de0a0552a11a7592))
* not ready for review ([624dd4f](https://github.com/Metronome-Industries/metronome-ruby/commit/624dd4f2c827279317bb7ac53cb9c8ab9aa4dde8))
* Relax requirement on customer level commits for invoice_contract_id if do_not_invoice is set to true ([af4a8a7](https://github.com/Metronome-Industries/metronome-ruby/commit/af4a8a72d376d709a69b9cd248e54ef12eaa8124))
* update get customer alerts api to include low seat balance type ([1e08e6d](https://github.com/Metronome-Industries/metronome-ruby/commit/1e08e6d2f1186dd47e17a6bf986d8732ec9801b3))


### Bug Fixes

* **api:** Make id field required in /v2/notifications/edit ([34c16c6](https://github.com/Metronome-Industries/metronome-ruby/commit/34c16c6bcebdfc18765883b017708225cf6d312c))


### Chores

* **api:** Note SQL BM is not supported in previewCustomerEvents description ([1bb482c](https://github.com/Metronome-Industries/metronome-ruby/commit/1bb482c536bc70849b425b45a073431cf4dff009))


### Documentation

* add migrate amendments to edits page ([6b10754](https://github.com/Metronome-Industries/metronome-ruby/commit/6b1075422730cb9b1b254ac7549c76b8f5f8d475))

## 2.0.0 (2025-10-16)

Full Changelog: [v1.0.0...v2.0.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v1.0.0...v2.0.0)

### ⚠ BREAKING CHANGES

* **api:** Remove customer_id from preview events payload
* **api:** in getEditHistory endpoint, commit invoice schedule amount, unit price, and quantity are now optional values
* **api:** Added optional archive_filter param to /notifications/offset/list endpoint

### Features

* Add empty handler for cancelPayment ([7e99149](https://github.com/Metronome-Industries/metronome-ruby/commit/7e99149c22a82550ec373c0727351c4b70c852eb))
* Add payment APIs to the SDK ([616d0df](https://github.com/Metronome-Industries/metronome-ruby/commit/616d0df5ded63e16bb817733c839196ac9033074))
* **api:** add billing_periods to Subscription ([fadf0b8](https://github.com/Metronome-Industries/metronome-ruby/commit/fadf0b8e5db369baefffa0a7e30602da594eff03))
* **api:** add new payments/attempt v1 api endpoint ([da865e7](https://github.com/Metronome-Industries/metronome-ruby/commit/da865e7efa8e041a6e84f3482ec786fb9ae0bb91))
* **api:** Added optional archive_filter param to /notifications/offset/list endpoint ([2fdc9f4](https://github.com/Metronome-Industries/metronome-ruby/commit/2fdc9f4e905b00e8bdfcfc7c364d08bb60b40c5f))
* **api:** Remove customer_id from preview events payload ([20ca72d](https://github.com/Metronome-Industries/metronome-ruby/commit/20ca72d41c6793058ab236e67b29bc2e0d2b4143))
* Bump graphql version and fix type errors ([13a12b1](https://github.com/Metronome-Industries/metronome-ruby/commit/13a12b145a0cf9889315ebf05bb147943632e520))
* elia/orch 128 add external apis for payments ([91fb616](https://github.com/Metronome-Industries/metronome-ruby/commit/91fb6167790ec522698bdbdb22ccd370f1bddcc2))
* expose response headers for both streams and errors ([9f0e87e](https://github.com/Metronome-Industries/metronome-ruby/commit/9f0e87e8df28a54ccc7a913d687205dee5ccf9cb))
* feat(api):Allow clients retrieve archived config via `/notifications/get` ([466033c](https://github.com/Metronome-Industries/metronome-ruby/commit/466033c55325bd066a9a8c6669955bbec1328ce1))
* internal: releasing x-mint ([d14a332](https://github.com/Metronome-Industries/metronome-ruby/commit/d14a33277f46d61ab13a26e22dd88f343583d9d6))
* internal: Skip retrieve_pdf API SDK tests ([c079dc3](https://github.com/Metronome-Industries/metronome-ruby/commit/c079dc32fddf4862e271cf60fd0192cca3cb0ce1))
* internal(docs): adding confluent endpoints ([79bb81b](https://github.com/Metronome-Industries/metronome-ruby/commit/79bb81b1b17ebd05349fac0279bc17b0a71f9245))
* LAUNCH-516 add getSubscriptionSeatsScheduleHistory api ([bcc34f8](https://github.com/Metronome-Industries/metronome-ruby/commit/bcc34f8dd2fe1be818ecbd1dbf9108020a15f2f7))
* rename getSubscriptionSeatsScheduleHistory to getSubscriptionSeatsHistory ([68ef0a3](https://github.com/Metronome-Industries/metronome-ruby/commit/68ef0a3ddd9771fa4d810d750f37483d24d2d3f0))
* Return array of invoices instead of single invoice and handle multipl… ([129d95e](https://github.com/Metronome-Industries/metronome-ruby/commit/129d95ef9c26cd35adb9b493aa07f610f53c2a89))
* Set up contract get and create with new AH info ([9a174d7](https://github.com/Metronome-Industries/metronome-ruby/commit/9a174d758368c63f563b26e840afa7385c7040cc))
* update api docs ([e9ef5a1](https://github.com/Metronome-Industries/metronome-ruby/commit/e9ef5a1e3aa60612c73d0bb7f88fe95382e81549))


### Bug Fixes

* absolutely qualified uris should always override the default ([d2a34bf](https://github.com/Metronome-Industries/metronome-ruby/commit/d2a34bf32891e8e9938f939c53971cf8c824406b))
* always send `filename=...` for multipart requests where a file is expected ([618065e](https://github.com/Metronome-Industries/metronome-ruby/commit/618065efd1dfc5f78842f26047c63f8f8214d922))
* **api:** in getEditHistory endpoint, commit invoice schedule amount, unit price, and quantity are now optional values ([d2a37fb](https://github.com/Metronome-Industries/metronome-ruby/commit/d2a37fb61ca0bd828868a2b7d86ddd0d5a12f311))
* coroutine leaks from connection pool ([f44d189](https://github.com/Metronome-Industries/metronome-ruby/commit/f44d18933e585e241d04277911be69eedbb72be8))
* **internal:** use null byte as file separator in the fast formatting script ([dec574a](https://github.com/Metronome-Industries/metronome-ruby/commit/dec574a038c9a81c43efd52fadbe9ed4b41d9465))
* LAUNCH-1130 remove min and max in api spec for better valiation error message ([1e2282c](https://github.com/Metronome-Industries/metronome-ruby/commit/1e2282cd8b3feab83f0b487e29509a7591d854b1))
* shorten multipart boundary sep to less than RFC specificed max length ([b49e6f1](https://github.com/Metronome-Industries/metronome-ruby/commit/b49e6f16e1836ddb330d3bb22ed5cbe70ebe435d))
* should not reuse buffers for `IO.copy_stream` interop ([c80da18](https://github.com/Metronome-Industries/metronome-ruby/commit/c80da18b2978ee09675a8031db122a04450fcd24))


### Performance Improvements

* faster code formatting ([1a84007](https://github.com/Metronome-Industries/metronome-ruby/commit/1a8400771228e75a50f7003f8864740da000f583))


### Chores

* allow fast-format to use bsd sed as well ([10fad42](https://github.com/Metronome-Industries/metronome-ruby/commit/10fad42d511c0a696c22b4f94b5c6c828b855980))
* do not install brew dependencies in ./scripts/bootstrap by default ([92ff30c](https://github.com/Metronome-Industries/metronome-ruby/commit/92ff30cd9332917e0f465525ccf2ac809d8de48b))
* ignore linter error for tests having large collections ([785a441](https://github.com/Metronome-Industries/metronome-ruby/commit/785a441f773283af8731625e50de3ea7d67bdc81))

## 1.0.0 (2025-09-15)

Full Changelog: [v0.3.0...v1.0.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v0.3.0...v1.0.0)

### ⚠ BREAKING CHANGES

* **api:** add pagination support to multiple endpoints - Added pagination to CustomerList, AlertList, InvoiceList, CommitList, CreditList, CreditGrantList, CustomerAlerts, UsageList, CustomFields list, and ContractListBalances endpoints.
* **api:** enhance subscriptions and commits/credits - Added Individual enum to SubscriptionConfig and rate_type enums to UpdateCredit/UpdateCommit.
* **api:** add comprehensive shared types to SDK - Added 34 new shared types including BaseThresholdCommit, BaseUsageFilter, Commit, CommitHierarchyConfiguration, CommitRate, CommitSpecifier, CommitSpecifierInput, Contract, ContractV2, ContractWithoutAmendments, Credit, CreditTypeData, Discount, EventTypeFilter, HierarchyConfiguration, ID, Override, OverrideTier, OverwriteRate, PaymentGateConfig, PaymentGateConfigV2, PrepaidBalanceThresholdConfiguration, PrepaidBalanceThresholdConfigurationV2, PropertyFilter, ProService, Rate, RecurringCommitSubscriptionConfig, ScheduledCharge, ScheduleDuration, SchedulePointInTime, SpendThresholdConfiguration, SpendThresholdConfigurationV2, Subscription, Tier, and UpdateBaseThresholdCommit.

### Features

* **api:** add archived_at field to CustomerBillingConfiguration ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))
* **api:** add comprehensive shared types to SDK - Added 34 new shared types including BaseThresholdCommit, BaseUsageFilter, Commit, CommitHierarchyConfiguration, CommitRate, CommitSpecifier, CommitSpecifierInput, Contract, ContractV2, ContractWithoutAmendments, Credit, CreditTypeData, Discount, EventTypeFilter, HierarchyConfiguration, ID, Override, OverrideTier, OverwriteRate, PaymentGateConfig, PaymentGateConfigV2, PrepaidBalanceThresholdConfiguration, PrepaidBalanceThresholdConfigurationV2, PropertyFilter, ProService, Rate, RecurringCommitSubscriptionConfig, ScheduledCharge, ScheduleDuration, SchedulePointInTime, SpendThresholdConfiguration, SpendThresholdConfigurationV2, Subscription, Tier, and UpdateBaseThresholdCommit. ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))
* **api:** add created_at field to Commit ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))
* **api:** add customer billing configuration endpoints - Added set and retrieve endpoints for customer billing configurations. ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))
* **api:** add pagination support to multiple endpoints - Added pagination to CustomerList, AlertList, InvoiceList, CommitList, CreditList, CreditGrantList, CustomerAlerts, UsageList, CustomFields list, and ContractListBalances endpoints. ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))
* **api:** Add support for granular spend threshold alerts with group key filters. ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))
* **api:** enhance subscriptions and commits/credits - Added Individual enum to SubscriptionConfig and rate_type enums to UpdateCredit/UpdateCommit. ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))


### Bug Fixes

* bump sorbet version and fix new type errors from the breaking change ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))


### Chores

* add json schema comment for rubocop.yml ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))
* revert version bump ([d7acdc6](https://github.com/Metronome-Industries/metronome-ruby/commit/d7acdc6fe3c9ecd51ecb5d67b3033280d02400b6))


### Documentation

* enhance API documentation - Added more detailed descriptions and styling improvements, and enhanced usage filter documentation with additional context. ([8eb235f](https://github.com/Metronome-Industries/metronome-ruby/commit/8eb235f643fec7937b291ce3435598b5e09f0081))

## 0.3.0 (2025-08-15)

Full Changelog: [v0.2.0...v0.3.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v0.2.0...v0.3.0)

### Features

* **api:** api update ([dc85d2b](https://github.com/Metronome-Industries/metronome-ruby/commit/dc85d2b1e840bb8a99500a34d4560c635d023776))
* **api:** api update ([b2fe3ed](https://github.com/Metronome-Industries/metronome-ruby/commit/b2fe3edfa51151ff1c6a9f15da363591b46202b7))
* **api:** api update ([361462c](https://github.com/Metronome-Industries/metronome-ruby/commit/361462c038856e72c4e889b7365b204bb3a914c6))
* **api:** api update ([acc5999](https://github.com/Metronome-Industries/metronome-ruby/commit/acc599977b528e8d916ee99d9fd9ec2a35a91b65))
* **api:** api update ([f8ffd7b](https://github.com/Metronome-Industries/metronome-ruby/commit/f8ffd7bb950eef4563012f0b96bda2f9f4a9d160))
* **api:** api update ([760744e](https://github.com/Metronome-Industries/metronome-ruby/commit/760744ef3f5155ca5202810537943a80efaa1e0f))
* **api:** api update ([6a16947](https://github.com/Metronome-Industries/metronome-ruby/commit/6a169473afa8d1d1793304afb2cd742b9c1c1b7e))
* **api:** api update ([2b47d83](https://github.com/Metronome-Industries/metronome-ruby/commit/2b47d832c06878b9725cae05f887117ad98c73d8))
* **api:** api update ([1f496c7](https://github.com/Metronome-Industries/metronome-ruby/commit/1f496c72f3c73542350c357219ff2ec6b528d2f3))
* **api:** api update ([ff4d847](https://github.com/Metronome-Industries/metronome-ruby/commit/ff4d8478d49d587bdaf70a7b52fb18fb6662d7e3))
* **api:** api update ([49702e6](https://github.com/Metronome-Industries/metronome-ruby/commit/49702e67db92e2b7495ec88e127c8a60e862a685))


### Chores

* collect metadata from type DSL ([45d8eb1](https://github.com/Metronome-Industries/metronome-ruby/commit/45d8eb1c1ea599b68e3fcd6571d27390e52a09db))
* **internal:** update comment in script ([de52ac2](https://github.com/Metronome-Industries/metronome-ruby/commit/de52ac2965601808912f1e55952d731641132361))
* update @stainless-api/prism-cli to v5.15.0 ([6ad9705](https://github.com/Metronome-Industries/metronome-ruby/commit/6ad9705b1a25dfb037e3625e669f8d1cdc144b7a))

## 0.2.0 (2025-07-31)

Full Changelog: [v0.1.0...v0.2.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v0.1.0...v0.2.0)

### Features
* **api:** Add support for spend threshold alerts for specific group keys. See [updated alert documentation](https://docs.metronome.com/manage-product-access/create-manage-alerts/#spend-alerts).
* **api:** Add support for recurring commits linked to subscriptions. See documentation for [hybrid billing models](https://docs.metronome.com/launch-guides/hybrid-business/#implement-a-hybrid-model-for-a-customer).
* **api:** Add support for new styles in embeddable dashboards.
* **api:** Add reference to contract on commit objects.

### Chores

* **docs:** Improved documentation.

## 0.1.0 (2025-07-24)

Full Changelog: [v0.1.0-alpha.4...v0.1.0](https://github.com/Metronome-Industries/metronome-ruby/compare/v0.1.0-alpha.4...v0.1.0)

### Features

* **api:** Allow for Pagination past empty pages ([b608e5e](https://github.com/Metronome-Industries/metronome-ruby/commit/b608e5e7b9109f7859371c4816d07b4ccd25e976))
* **api:** api update ([44cce30](https://github.com/Metronome-Industries/metronome-ruby/commit/44cce30fe4d15233fe4bb0b42cd46ceda2faa0a7))
* **api:** api update ([d205568](https://github.com/Metronome-Industries/metronome-ruby/commit/d2055689feba86efebd0e926cf2c18a8f6682080))
* **api:** api update ([ead65db](https://github.com/Metronome-Industries/metronome-ruby/commit/ead65db988e30be27317d6e0dfc57fc8a58f8aad))


### Chores

* **internal:** version bump ([eabd459](https://github.com/Metronome-Industries/metronome-ruby/commit/eabd459fc04f484ee853a336b2f0d30f6b2382b1))

## 0.1.0-alpha.4 (2025-07-18)

Full Changelog: [v0.1.0-alpha.3...v0.1.0-alpha.4](https://github.com/Metronome-Industries/metronome-ruby/compare/v0.1.0-alpha.3...v0.1.0-alpha.4)

### Features

* **api:** Add Event Search API for finding events to match to customers and billable metrics ([26a0a0d](https://github.com/Metronome-Industries/metronome-ruby/commit/26a0a0d293496c532c635a9936dd2ba7c3f14683))
* **api:** add previewEvents API for generating draft invoices with provided events ([e2e5795](https://github.com/Metronome-Industries/metronome-ruby/commit/e2e579573a289ce749608a9c08a97b074ead387d))
* **api:** update v2 contracts list documentation to specify chronological order ([b322bbc](https://github.com/Metronome-Industries/metronome-ruby/commit/b322bbc373ac7b90fe771fa6a2a2bef1fdc504ff))
* **api:** add support for Anrok and Precalculated tax types in payment gateway configuration ([ee0d2af](https://github.com/Metronome-Industries/metronome-ruby/commit/ee0d2af6cc3cb1fb2bbc321f619ccd941db06c44))
* **api:** add hierarchy configuration to v1 contracts ([f076da2](https://github.com/Metronome-Industries/metronome-ruby/commit/f076da2387c85f5e4f94c2b9a5f0ab279a778c92))
* **api:** improve Event Search API documentation and rate limiting details ([e8618a3](https://github.com/Metronome-Industries/metronome-ruby/commit/e8618a3b86ec4d9e19df9dd24f5381288071313e))
* **api:** improve previewEvents API documentation and make custom_credit_type_id nullable ([12c5814](https://github.com/Metronome-Industries/metronome-ruby/commit/12c5814b48b6bf441c5b6b8a22adb683c185c007))
* **api:** add custom credit type support to prepaid balance thresholds ([1b75766](https://github.com/Metronome-Industries/metronome-ruby/commit/1b75766b321ca146dd911c56c47bf286f928f550))
* **api:** add Event Search API ([8065b4c](https://github.com/Metronome-Industries/metronome-ruby/commit/8065b4c8053818b19a40faf3dc99e17396d1f546))
* **api:** remove Event Search API and add contract priority field ([ae63c04](https://github.com/Metronome-Industries/metronome-ruby/commit/ae63c045c280949ba69c636c9ed25ea5942822ad))
* **api:** add shared type aliases for commit/credit types ([2f8a188](https://github.com/Metronome-Industries/metronome-ruby/commit/2f8a18824b0f5b6455dce126799de441be282a78))
* **api:** remove shared type aliases for commit/credit types ([e86a139](https://github.com/Metronome-Industries/metronome-ruby/commit/e86a139fca3e4b1919d8de7e1fb5841eb4835e3b))
* **api:** add contract hierarchy configuration to shared types ([4a31b46](https://github.com/Metronome-Industries/metronome-ruby/commit/4a31b4636526937656b65c265e74119c1944fb82))
* **api:** change recurring commit/credit access amount quantity field from required to optional ([2403df6](https://github.com/Metronome-Industries/metronome-ruby/commit/2403df68d460ddbdac8d0e5ef51c64b9d95a3029))
* **api:** add sort parameter to credit grant list entries API ([a56f5cb](https://github.com/Metronome-Industries/metronome-ruby/commit/a56f5cb1a04d956a282e21e520e25855b45807a6))
* **client:** add debug log helper ([fbc9042](https://github.com/Metronome-Industries/metronome-ruby/commit/fbc904277c1a3e96f3a0a03f3b2f65863802be2d))


### Bug Fixes

* `to_sorbet_type` should not return branded types ([9fda15f](https://github.com/Metronome-Industries/metronome-ruby/commit/9fda15fbb91924034acacadd4e4b88ba49bb9e61))
* **ci:** release-doctor — report correct token name ([ea3a4df](https://github.com/Metronome-Industries/metronome-ruby/commit/ea3a4dfc3c361601f10d7bf0bf9e8472404a413b))
* default content-type for text in multi-part formdata uploads should be text/plain ([c566bfd](https://github.com/Metronome-Industries/metronome-ruby/commit/c566bfd18faba7624ccf41b9275ecfa2610c40ed))
* issue where we cannot mutate arrays on base model derivatives ([8020ba8](https://github.com/Metronome-Industries/metronome-ruby/commit/8020ba8df6fbdb8362dd00223ad360a93acc0666))


### Chores

* **ci:** enable for pull requests ([0dbe09f](https://github.com/Metronome-Industries/metronome-ruby/commit/0dbe09f41e8b56a873bcf1151ab5dff3a39a2d30))
* **ci:** link to correct github repo ([ca6bdf8](https://github.com/Metronome-Industries/metronome-ruby/commit/ca6bdf8a4edfe037c672b8e1fc4a800656391a49))
* **ci:** only run for pushes and fork pull requests ([e21f43c](https://github.com/Metronome-Industries/metronome-ruby/commit/e21f43ca4d03f0246693dc04393c2f82391d617a))
* **internal:** allow streams to also be unwrapped on a per-row basis ([b40d49a](https://github.com/Metronome-Industries/metronome-ruby/commit/b40d49a3e3915cc4bb47ebdcebac5e139ad7f07b))
* **internal:** version bump ([c50a620](https://github.com/Metronome-Industries/metronome-ruby/commit/c50a620ff8154b422aeb80e827986f28eded7da5))

## 0.1.0-alpha.3 (2025-05-30)

Full Changelog: [v0.1.0-alpha.2...v0.1.0-alpha.3](https://github.com/Metronome-Industries/metronome-ruby/compare/v0.1.0-alpha.2...v0.1.0-alpha.3)

### Features

* **api:** add subscription quantity history endpoint ([e351c6a](https://github.com/Metronome-Industries/metronome-ruby/commit/e351c6a19805c7ee8b81bf91a53eba9aca23de3b))
* **api:** api update ([74509d0](https://github.com/Metronome-Industries/metronome-ruby/commit/74509d026a2b1d05de8f01d632265712ec76902c))
* **api:** api update ([fd3ee7b](https://github.com/Metronome-Industries/metronome-ruby/commit/fd3ee7b5a91c376610c43bca936275acc2496d9a))
* **api:** api update ([cf7391b](https://github.com/Metronome-Industries/metronome-ruby/commit/cf7391bae153f1ef054eca2b823c2ad24b2a4ca2))
* **api:** api update ([d20737d](https://github.com/Metronome-Industries/metronome-ruby/commit/d20737d6b20aff070f442cb3d839a6936cefbfd9))
* **api:** api update ([43088af](https://github.com/Metronome-Industries/metronome-ruby/commit/43088af50aedccdc33d881d798abae2ae43effd4))
* **api:** api update ([a594256](https://github.com/Metronome-Industries/metronome-ruby/commit/a5942561ba77e6737f173845b8c77851d01bc29e))
* **api:** api update ([abef131](https://github.com/Metronome-Industries/metronome-ruby/commit/abef13148c6c87616bf17b9d8ddd27fa0720b4d2))
* **api:** api update ([e43c423](https://github.com/Metronome-Industries/metronome-ruby/commit/e43c4232914c39e151e48408f5e7bc92e3bba344))
* **api:** api update ([b380b6b](https://github.com/Metronome-Industries/metronome-ruby/commit/b380b6b419c5632c69042c59e56da7dd77b1c48d))
* **api:** api update ([5f4769e](https://github.com/Metronome-Industries/metronome-ruby/commit/5f4769ef4d7618986889aa65eb27b216925b6b88))
* **api:** api update ([6bc1ed9](https://github.com/Metronome-Industries/metronome-ruby/commit/6bc1ed9258a3e91af051ad66ce1154ca8f935672))
* **api:** rename get subscription quantity history to retrieve ([f42dd95](https://github.com/Metronome-Industries/metronome-ruby/commit/f42dd9512d9753529e30d84581d773266d3430a1))
* bump default connection pool size limit to minimum of 99 ([3505102](https://github.com/Metronome-Industries/metronome-ruby/commit/35051025eee8e1cc82573c6cdb22e5cdbba8bac4))


### Bug Fixes

* correctly instantiate sorbet type aliases for enums and unions ([1f185c4](https://github.com/Metronome-Industries/metronome-ruby/commit/1f185c48f242edd584803dbe80446c7d1fda8dd0))
* prevent rubocop from mangling `===` to `is_a?` check ([c83f973](https://github.com/Metronome-Industries/metronome-ruby/commit/c83f9731040b4fb2681463e1462ce0c58fa76a9d))
* sorbet types for enums, and make tapioca detection ignore `tapioca dsl` ([20f971e](https://github.com/Metronome-Industries/metronome-ruby/commit/20f971e01e29c18fa9da3d8997501ced4201dbcf))


### Chores

* configure new SDK language ([f533e8d](https://github.com/Metronome-Industries/metronome-ruby/commit/f533e8dd8644c8ea438f6415107dae372e066b42))
* **docs:** grammar improvements ([75acd0d](https://github.com/Metronome-Industries/metronome-ruby/commit/75acd0d91d514981f2289a30d5814b22572937e1))
* force utf-8 locale via `RUBYOPT` when formatting ([f0d61eb](https://github.com/Metronome-Industries/metronome-ruby/commit/f0d61eb00cc448aea60b083e39becc33ca1dbcda))
* refine Yard and Sorbet types and ensure linting is turned on for examples ([17087f7](https://github.com/Metronome-Industries/metronome-ruby/commit/17087f718e886d75803b500f31e271eb1372fb1d))
* update SDK settings ([cba0fb7](https://github.com/Metronome-Industries/metronome-ruby/commit/cba0fb75b0455b8a49cdf6b184a4976792a34e6e))
* use fully qualified names for yard annotations and rbs aliases ([e6c95d3](https://github.com/Metronome-Industries/metronome-ruby/commit/e6c95d341d8d28396ccc7a986afe0930749d32c8))
* use sorbet union aliases where available ([0070ea5](https://github.com/Metronome-Industries/metronome-ruby/commit/0070ea559f406fa847bc4078f346923469a404d8))
* whitespaces ([e343538](https://github.com/Metronome-Industries/metronome-ruby/commit/e343538c481650b8e1ad74a25e32635261f4d132))


### Documentation

* rewrite much of README.md for readability ([c653f5e](https://github.com/Metronome-Industries/metronome-ruby/commit/c653f5e7a6c5b176c3ca4b566afd0ed612ef4e3d))

## 0.1.0-alpha.2 (2025-05-14)

Full Changelog: [v0.1.0-alpha.1...v0.1.0-alpha.2](https://github.com/Metronome-Industries/metronome-ruby/compare/v0.1.0-alpha.1...v0.1.0-alpha.2)

### Features

* **api:** api update ([a4f836d](https://github.com/Metronome-Industries/metronome-ruby/commit/a4f836d0ae211f507a54922859668ff35f94ce8e))
* **api:** api update ([688aade](https://github.com/Metronome-Industries/metronome-ruby/commit/688aade989f1758a41c10b7f7fe7e45a58f698bd))
* **api:** api update ([5ab431c](https://github.com/Metronome-Industries/metronome-ruby/commit/5ab431c2dc27ce3534f7d3afc3b4f5279438039d))
* **api:** api update ([b2a6fc9](https://github.com/Metronome-Industries/metronome-ruby/commit/b2a6fc947c7b844733d8064ec0e69997aeee34ce))
* **api:** api update ([01b3764](https://github.com/Metronome-Industries/metronome-ruby/commit/01b3764c3dcf27595b55098c751e1c2a93e5cfe5))
* **api:** api update ([6046a6d](https://github.com/Metronome-Industries/metronome-ruby/commit/6046a6db516552be6164f54f3e810461a9c18bd1))
* **api:** api update ([1aa390e](https://github.com/Metronome-Industries/metronome-ruby/commit/1aa390e7a464b8668e96574cf429b590ecc52914))
* **api:** api update ([c03bee8](https://github.com/Metronome-Industries/metronome-ruby/commit/c03bee8d5f7c5b9db872275edf5b69f912be7e13))
* **api:** api update ([9d59ec2](https://github.com/Metronome-Industries/metronome-ruby/commit/9d59ec25eed7f832cf734545fa50b3a5bd8c2bec))
* **api:** api update ([2650244](https://github.com/Metronome-Industries/metronome-ruby/commit/26502443fad8129531a2a74dcd69593a1fa64823))
* expose base client options as read only attributes ([4f569b2](https://github.com/Metronome-Industries/metronome-ruby/commit/4f569b2a9eee829bf49214da8f478f8588c600bb))
* expose recursive `#to_h` conversion ([d780fc3](https://github.com/Metronome-Industries/metronome-ruby/commit/d780fc3aa31b3d1b9418d86626ca8366f9e9a6ce))
* support sorbet aliases at the runtime ([9f251f3](https://github.com/Metronome-Industries/metronome-ruby/commit/9f251f3d72fe0032aa22feeed55417ac3ea87315))


### Bug Fixes

* **internal:** ensure formatting always uses c.utf-8 locale ([47ab8ad](https://github.com/Metronome-Industries/metronome-ruby/commit/47ab8ad4e70b382911b002a5d06c637ebb63e9f2))
* **internal:** fix formatting script for macos ([cd28a47](https://github.com/Metronome-Industries/metronome-ruby/commit/cd28a47d72d6e2c0ca42348bb0851ce5d10a7c5b))
* **internal:** update gemspec name ([1e9d5b2](https://github.com/Metronome-Industries/metronome-ruby/commit/1e9d5b242fb7a15182ce0908bc7dd2ce141f67e0))


### Chores

* accept all nd-json mimetype variants ([c8cc15c](https://github.com/Metronome-Industries/metronome-ruby/commit/c8cc15c35825ca171c9f831924d854bcf29a71f0))
* always check if current page is empty in `next_page?` ([af6bc25](https://github.com/Metronome-Industries/metronome-ruby/commit/af6bc253a97f594f109516027a76fb3ae143a529))
* fix misc linting / minor issues ([afd7f7c](https://github.com/Metronome-Industries/metronome-ruby/commit/afd7f7c2cd1ced12d750a19bb97c1789160d329b))
* **internal:** codegen related update ([4c6b071](https://github.com/Metronome-Industries/metronome-ruby/commit/4c6b071f35043f8f449a489fb893f83103933afa))
* **internal:** codegen related update ([ce299e2](https://github.com/Metronome-Industries/metronome-ruby/commit/ce299e225e9d43e7e7e55bfd057ffaa32d958368))
* **internal:** codegen related update ([f5b8a2b](https://github.com/Metronome-Industries/metronome-ruby/commit/f5b8a2b7e65c01e6bffd12f2c505bf175309b197))
* **internal:** codegen related update ([4e241c7](https://github.com/Metronome-Industries/metronome-ruby/commit/4e241c7c11c917708bca0abea5e9723922b3dc09))
* loosen rubocop rules that don't always make sense ([f69c36b](https://github.com/Metronome-Industries/metronome-ruby/commit/f69c36bb3fac830b3142cfceab8bb190c3c47c4f))
* migrate away from deprecated `JSON#fast_generate` ([8b10970](https://github.com/Metronome-Industries/metronome-ruby/commit/8b109703a565463d836b639dc1bd8770dfd4d650))
* re-export top level models under library namespace ([2498d75](https://github.com/Metronome-Industries/metronome-ruby/commit/2498d75c53a4aa16a05dd1776d2d1d2ca8c14815))
* remove Gemfile.lock during bootstrap ([459e324](https://github.com/Metronome-Industries/metronome-ruby/commit/459e324ac0108b3bc68e8c0a173e36dcd0242019))
* reorganize type aliases ([bc60bc8](https://github.com/Metronome-Industries/metronome-ruby/commit/bc60bc83989da9809c45477034015c6e993e5827))
* revert ignoring Gemfile.lock ([51f355e](https://github.com/Metronome-Industries/metronome-ruby/commit/51f355ec8087755200d92f1c499ee694d187288d))
* validate request option coercion correctness ([940e426](https://github.com/Metronome-Industries/metronome-ruby/commit/940e4261d5730dc65821703c5bb64971331f4be4))


### Documentation

* illustrate environmental defaults for auth variables ([731c295](https://github.com/Metronome-Industries/metronome-ruby/commit/731c2954a9fa2c3b60f6243a02b0afdefaf738c4))
* **readme:** fix typo ([c88281b](https://github.com/Metronome-Industries/metronome-ruby/commit/c88281b645e5f0c4cd1ec042cb8a4db0f83c156c))
* remove or fix invalid readme examples ([780d102](https://github.com/Metronome-Industries/metronome-ruby/commit/780d10248cd977d4d7cb6c5d99f3e60db5716ef0))

## 0.1.0-alpha.1 (2025-04-28)

Full Changelog: [v0.0.1-alpha.0...v0.1.0-alpha.1](https://github.com/Metronome-Industries/metronome-ruby/compare/v0.0.1-alpha.0...v0.1.0-alpha.1)

### ⚠ BREAKING CHANGES

* encode objects in multipart encoding as JSON
* base page should be module instead of class
* breaking change - improved request options signatures
* (breaking change) flatter error hierarchy

### Features

* ! (breaking change) introduce nesting for models under deeply nested resources ([6ac1b82](https://github.com/Metronome-Industries/metronome-ruby/commit/6ac1b82ae91a61605e556b523d0eadf3b28bbb2c))
* ! (breaking change) pull path params not in the last position into the params argument ([5704435](https://github.com/Metronome-Industries/metronome-ruby/commit/57044355b594313027ddf7f7c90b4c39b6f0d2db))
* (breaking change) flatter error hierarchy ([65ba737](https://github.com/Metronome-Industries/metronome-ruby/commit/65ba7373bd607190048e21bae3a2c9895e27caf6))
* add deprecation notice to enum members and resources ([93dc8c7](https://github.com/Metronome-Industries/metronome-ruby/commit/93dc8c7a8332c05ed1e3c7eb275349be2130b935))
* annotate client type on resources ([235f027](https://github.com/Metronome-Industries/metronome-ruby/commit/235f027e3aea5f437f67c7afcba840f66c6a3b79))
* **api:** api update ([dafead6](https://github.com/Metronome-Industries/metronome-ruby/commit/dafead6f9379af9713eeba7ecd4d519977eafc1e))
* **api:** api update ([e3d8c9f](https://github.com/Metronome-Industries/metronome-ruby/commit/e3d8c9f321de8db51e6ea7e0f7bf04245106da80))
* **api:** api update ([1b0996f](https://github.com/Metronome-Industries/metronome-ruby/commit/1b0996f348cc17251e6ff5f4d2a19beea09ba8ed))
* **api:** api update ([6918ba8](https://github.com/Metronome-Industries/metronome-ruby/commit/6918ba8ad35d65f2082f64ce94430a79a0430059))
* **api:** api update ([a22828c](https://github.com/Metronome-Industries/metronome-ruby/commit/a22828c22202220914aef0562c28f13b58f25bf3))
* **api:** api update ([468e257](https://github.com/Metronome-Industries/metronome-ruby/commit/468e2574fa204e887677d46b913b00705d34272b))
* **api:** api update ([96a34ba](https://github.com/Metronome-Industries/metronome-ruby/commit/96a34ba7b27ab4b11c8fc1edfdc6502d024a4ee6))
* **api:** api update ([efa94dc](https://github.com/Metronome-Industries/metronome-ruby/commit/efa94dc9949937d8f977aff2d3a3e2ad2b73e737))
* **api:** api update ([d31a9b2](https://github.com/Metronome-Industries/metronome-ruby/commit/d31a9b2d1d0bb728998a1d89a8bf2ff2f118541f))
* **api:** api update ([09e3205](https://github.com/Metronome-Industries/metronome-ruby/commit/09e3205686c0dc33c222c929fdfd315edbce75ce))
* **api:** api update ([7b2d49c](https://github.com/Metronome-Industries/metronome-ruby/commit/7b2d49c81a3125ddca9cf6268ce88bac504b0f4b))
* **api:** api update ([cc29515](https://github.com/Metronome-Industries/metronome-ruby/commit/cc295158d499d70848fb0fe413f568dd7f653b80))
* **api:** api update ([88d8b89](https://github.com/Metronome-Industries/metronome-ruby/commit/88d8b8989bd315377a6e8dac964ef3d8c54f74e7))
* **api:** api update ([16081f5](https://github.com/Metronome-Industries/metronome-ruby/commit/16081f55810a7dedf8fd01c21b914a83fe1d6e61))
* **api:** api update ([939c7e9](https://github.com/Metronome-Industries/metronome-ruby/commit/939c7e98c2d48b6a6cdf810d51a956d1503972a6))
* **api:** api update ([28b77f4](https://github.com/Metronome-Industries/metronome-ruby/commit/28b77f48721ae95c2e39cd3671a06743244fba75))
* **api:** api update ([5f0c8c6](https://github.com/Metronome-Industries/metronome-ruby/commit/5f0c8c6b7ebf2f921059f2f8ba2bd268f3752210))
* **api:** api update ([741bddf](https://github.com/Metronome-Industries/metronome-ruby/commit/741bddf20a1a987bf0e7646eca6bd520d667e54a))
* **api:** api update ([48ef8ae](https://github.com/Metronome-Industries/metronome-ruby/commit/48ef8ae23163407910c6f367c7d20dec9f361446))
* **api:** api update ([8841b19](https://github.com/Metronome-Industries/metronome-ruby/commit/8841b198b037b653196593b478875b0aa429662b))
* **api:** api update ([73d44ba](https://github.com/Metronome-Industries/metronome-ruby/commit/73d44ba7e9e4b3e5d6cdde6faedb9222cc6b633a))
* **api:** api update ([11b550f](https://github.com/Metronome-Industries/metronome-ruby/commit/11b550f0564671e753fbeae59b30e6f0a16543f8))
* **api:** api update ([2b121df](https://github.com/Metronome-Industries/metronome-ruby/commit/2b121df44f33285295feb2115d769c8a6b406511))
* **api:** api update ([3ac3c48](https://github.com/Metronome-Industries/metronome-ruby/commit/3ac3c4856be7b31a6126411d87041696b9af82c1))
* **api:** api update ([f7f8c7b](https://github.com/Metronome-Industries/metronome-ruby/commit/f7f8c7bac0550399b180769e91558262d7d50b94))
* **api:** api update ([846f13e](https://github.com/Metronome-Industries/metronome-ruby/commit/846f13e859410b863527c19a25ca53fe6cd10189))
* **api:** api update ([5ae0699](https://github.com/Metronome-Industries/metronome-ruby/commit/5ae06998a3c20db51fe231f283f5bcfc736189e7))
* **api:** api update ([b1b72b5](https://github.com/Metronome-Industries/metronome-ruby/commit/b1b72b58bda1a67a4ca7cfac04b257de4e6e1101))
* **api:** api update ([6c8bc7a](https://github.com/Metronome-Industries/metronome-ruby/commit/6c8bc7a2a978e5c8319f8d64ca41bf65ae087b80))
* **api:** api update ([7261cdc](https://github.com/Metronome-Industries/metronome-ruby/commit/7261cdc717e38857d95370e27387752f2e71c01d))
* **api:** api update ([655a076](https://github.com/Metronome-Industries/metronome-ruby/commit/655a076571f4a6b5da5aee1c401a5414c456618b))
* **api:** api update ([a0604ae](https://github.com/Metronome-Industries/metronome-ruby/commit/a0604ae509a489d9fa6a474c29497618c8deec21))
* **api:** api update ([9fc2248](https://github.com/Metronome-Industries/metronome-ruby/commit/9fc2248b8a1200314078f5259148a168eda68843))
* **api:** api update ([e87122d](https://github.com/Metronome-Industries/metronome-ruby/commit/e87122d72872961c584ef441a6de85efd1603316))
* **api:** api update ([cc0e686](https://github.com/Metronome-Industries/metronome-ruby/commit/cc0e686c786fd9c4d083243487fd1cadcf308733))
* **api:** api update ([15474c7](https://github.com/Metronome-Industries/metronome-ruby/commit/15474c79afe1a3c7b11e117ef39aa6571d85299a))
* **api:** api update ([36d4ca3](https://github.com/Metronome-Industries/metronome-ruby/commit/36d4ca3c61f9d5a4ec76acf409e7412b1e38baf1))
* **api:** api update ([d4df6c4](https://github.com/Metronome-Industries/metronome-ruby/commit/d4df6c43fd0a928b6227f3d5aebb738651e71aac))
* **api:** api update ([989ba75](https://github.com/Metronome-Industries/metronome-ruby/commit/989ba75fdd7de666bb08a1f42eb65d023bc80d05))
* **api:** api update ([71e66d9](https://github.com/Metronome-Industries/metronome-ruby/commit/71e66d906acef545dc8e078c286f22c7442fee97))
* **api:** api update ([904034f](https://github.com/Metronome-Industries/metronome-ruby/commit/904034fd621d71733260d87b997cde38791388d7))
* **api:** api update ([b709f63](https://github.com/Metronome-Industries/metronome-ruby/commit/b709f63ed9fcf678c9e748a792791319ef8f3cb5))
* **api:** api update ([f829205](https://github.com/Metronome-Industries/metronome-ruby/commit/f8292058e9fe9738883c3278930c38c948174706))
* **api:** api update ([7631b4e](https://github.com/Metronome-Industries/metronome-ruby/commit/7631b4e39bcf90eaf54b9cb4eac8159fbccc875f))
* **api:** api update ([3add6d3](https://github.com/Metronome-Industries/metronome-ruby/commit/3add6d312c3d0363a7eef264234b040c71c9e9b3))
* **api:** api update ([0598ede](https://github.com/Metronome-Industries/metronome-ruby/commit/0598ede138619f6d7c2e878c7e28ba3bdb27f4c6))
* **api:** OpenAPI spec update via Stainless API ([3749280](https://github.com/Metronome-Industries/metronome-ruby/commit/37492809d98f505a584b8d63e8299167d59dccba))
* **api:** OpenAPI spec update via Stainless API ([362ed1f](https://github.com/Metronome-Industries/metronome-ruby/commit/362ed1ff50eedb0d85654d81453d88167906c290))
* **api:** OpenAPI spec update via Stainless API ([dc52f5b](https://github.com/Metronome-Industries/metronome-ruby/commit/dc52f5bc9bf74dcb780a6071c6748da4cf1f7b52))
* **api:** OpenAPI spec update via Stainless API ([0d7d6e7](https://github.com/Metronome-Industries/metronome-ruby/commit/0d7d6e73cda13552940ea83f20ae4efd18389b62))
* **api:** OpenAPI spec update via Stainless API ([bd29e3d](https://github.com/Metronome-Industries/metronome-ruby/commit/bd29e3d641ebc2873e4f3ff0566e1c0a1a7f4b4a))
* **api:** OpenAPI spec update via Stainless API ([0cbfe8e](https://github.com/Metronome-Industries/metronome-ruby/commit/0cbfe8eeddc83f76c0f59e9009e1c419fdce8bbf))
* **api:** OpenAPI spec update via Stainless API ([05af5a7](https://github.com/Metronome-Industries/metronome-ruby/commit/05af5a704c96dfcd8e4f05cfe6c3e5098f0eae6d))
* **api:** OpenAPI spec update via Stainless API ([19704cc](https://github.com/Metronome-Industries/metronome-ruby/commit/19704ccdefe8df55c7e60f9a0c27a3c64d6c4625))
* **api:** OpenAPI spec update via Stainless API ([3f83806](https://github.com/Metronome-Industries/metronome-ruby/commit/3f83806175a24ed511c07cab9340acc07880efe3))
* **api:** OpenAPI spec update via Stainless API ([23cda87](https://github.com/Metronome-Industries/metronome-ruby/commit/23cda8790ca9c39a94b8d73669f618fb0ab2719b))
* **api:** OpenAPI spec update via Stainless API ([48ccd06](https://github.com/Metronome-Industries/metronome-ruby/commit/48ccd0668760a3b38b8b0dd7c33940de7992a62b))
* **api:** OpenAPI spec update via Stainless API ([f608e9c](https://github.com/Metronome-Industries/metronome-ruby/commit/f608e9c9b8392eeff763b7ec400e394a25309828))
* **api:** OpenAPI spec update via Stainless API ([e575028](https://github.com/Metronome-Industries/metronome-ruby/commit/e5750280261b18abf787a080c745f3bc0d9765ff))
* **api:** OpenAPI spec update via Stainless API ([e175d5e](https://github.com/Metronome-Industries/metronome-ruby/commit/e175d5e3220e0ca35ab13365c839df36943240af))
* **api:** OpenAPI spec update via Stainless API ([f7b779c](https://github.com/Metronome-Industries/metronome-ruby/commit/f7b779c751e7d545837baa72fb81cc1f274906bc))
* **api:** OpenAPI spec update via Stainless API ([e6275ab](https://github.com/Metronome-Industries/metronome-ruby/commit/e6275ab8be74980182d3698c2b55b9c1f3570604))
* **api:** OpenAPI spec update via Stainless API ([525aa34](https://github.com/Metronome-Industries/metronome-ruby/commit/525aa3452c77b1744971353d0ccf67d84ae3ee77))
* **api:** OpenAPI spec update via Stainless API ([9ddee79](https://github.com/Metronome-Industries/metronome-ruby/commit/9ddee793f85ab4c141741d32ef1da313603f6883))
* **api:** OpenAPI spec update via Stainless API ([a5bd4e4](https://github.com/Metronome-Industries/metronome-ruby/commit/a5bd4e4eaf6c0279cb77198d02dca73edf3609a5))
* **api:** OpenAPI spec update via Stainless API ([550f206](https://github.com/Metronome-Industries/metronome-ruby/commit/550f206c4fb8879b106dd5333f617a8a3daffd9b))
* **api:** OpenAPI spec update via Stainless API ([25b7450](https://github.com/Metronome-Industries/metronome-ruby/commit/25b7450fe876790199253d04127ec9e871a24510))
* **api:** OpenAPI spec update via Stainless API ([3075fbd](https://github.com/Metronome-Industries/metronome-ruby/commit/3075fbdca3de6c1fff69fbd86ef5cf71bf0d226d))
* **api:** OpenAPI spec update via Stainless API ([05696da](https://github.com/Metronome-Industries/metronome-ruby/commit/05696da7e791d4627703297b0b3eab8546a91d0f))
* **api:** OpenAPI spec update via Stainless API ([28bb87a](https://github.com/Metronome-Industries/metronome-ruby/commit/28bb87a4d391b664cd77cfe79ab66ba97502bfb1))
* **api:** OpenAPI spec update via Stainless API ([eeeac3f](https://github.com/Metronome-Industries/metronome-ruby/commit/eeeac3fabf8ee3e8f2c6bddeb77cd5e9ccb98a33))
* **api:** OpenAPI spec update via Stainless API ([f3cd894](https://github.com/Metronome-Industries/metronome-ruby/commit/f3cd8943535e48d53464f00276ef1bd07c75e12c))
* **api:** OpenAPI spec update via Stainless API ([598d012](https://github.com/Metronome-Industries/metronome-ruby/commit/598d01273b4d2f14d33dd2cf3ff32c6e585ee6e1))
* **api:** OpenAPI spec update via Stainless API ([582aaf7](https://github.com/Metronome-Industries/metronome-ruby/commit/582aaf7180932b3db7fc1355279e0ed834859a5b))
* **api:** OpenAPI spec update via Stainless API ([20d7b5e](https://github.com/Metronome-Industries/metronome-ruby/commit/20d7b5e23453223fb1bb477cce98f90b7ae6bd43))
* **api:** OpenAPI spec update via Stainless API ([e4bdb09](https://github.com/Metronome-Industries/metronome-ruby/commit/e4bdb09c08761cf306b6265e709a55e34660a569))
* **api:** OpenAPI spec update via Stainless API ([fd588a9](https://github.com/Metronome-Industries/metronome-ruby/commit/fd588a9c58216c558b9e792b93186e06b218e14c))
* **api:** OpenAPI spec update via Stainless API ([301742c](https://github.com/Metronome-Industries/metronome-ruby/commit/301742cc7738516287e790799ffa68bac8e51636))
* **api:** OpenAPI spec update via Stainless API ([3147a85](https://github.com/Metronome-Industries/metronome-ruby/commit/3147a85c490d0934d6dd898fffb7bb000e86096d))
* **api:** OpenAPI spec update via Stainless API ([0326f63](https://github.com/Metronome-Industries/metronome-ruby/commit/0326f63d41460e18b7ed26c19b2d14e5248b2fa4))
* **api:** OpenAPI spec update via Stainless API ([4a6e6e4](https://github.com/Metronome-Industries/metronome-ruby/commit/4a6e6e408552d5afaf4eab5cf502a74a4a9d28dd))
* **api:** OpenAPI spec update via Stainless API ([6fa682a](https://github.com/Metronome-Industries/metronome-ruby/commit/6fa682a8238189043451e6146ab257dfd661f9ff))
* **api:** OpenAPI spec update via Stainless API ([308638a](https://github.com/Metronome-Industries/metronome-ruby/commit/308638a5c104011b0b325465ab0bf05063758160))
* **api:** OpenAPI spec update via Stainless API ([1a34daf](https://github.com/Metronome-Industries/metronome-ruby/commit/1a34daf07c5d3ce18147fac2f73d9889389935a1))
* **api:** OpenAPI spec update via Stainless API ([7195b85](https://github.com/Metronome-Industries/metronome-ruby/commit/7195b8540440f4e08a42179b02e3bfbce7587966))
* **api:** OpenAPI spec update via Stainless API ([772e6c0](https://github.com/Metronome-Industries/metronome-ruby/commit/772e6c022a962f0849c9d8f6aa38f8f9412c317c))
* **api:** OpenAPI spec update via Stainless API ([f3c7abc](https://github.com/Metronome-Industries/metronome-ruby/commit/f3c7abc7e1db4ec68f35a6ea4d814dca802fc7a6))
* **api:** OpenAPI spec update via Stainless API ([a62506d](https://github.com/Metronome-Industries/metronome-ruby/commit/a62506dcd02cca8d88f904d34c833bce6140cf42))
* **api:** update via SDK Studio ([02124fd](https://github.com/Metronome-Industries/metronome-ruby/commit/02124fd9b8cd21a6950fcce272d3be1a5972a7ed))
* **api:** update via SDK Studio ([7ba48d5](https://github.com/Metronome-Industries/metronome-ruby/commit/7ba48d56fb5c72854db9c84166138a720533a887))
* **api:** update via SDK Studio ([3c3f97d](https://github.com/Metronome-Industries/metronome-ruby/commit/3c3f97dce767c8207446877940072bd32d8eb482))
* **api:** update via SDK Studio ([9e20d50](https://github.com/Metronome-Industries/metronome-ruby/commit/9e20d50827dc9684b64b5aa5ce842b437408da8f))
* breaking change - improved request options signatures ([5de0e02](https://github.com/Metronome-Industries/metronome-ruby/commit/5de0e029ea15cb50edc3600f98793fe1c3e1e76a))
* breaking change - replace deprecated 'DateTime' class in favour of 'Time' class ([a2c3f5b](https://github.com/Metronome-Industries/metronome-ruby/commit/a2c3f5bb863db25867726f3bcbb13e75321e342f))
* bundle typing manifests with gem release ([e37b311](https://github.com/Metronome-Industries/metronome-ruby/commit/e37b3119cdfaa86a9c7dc6b5181206f7d83fb141))
* **client:** add support for file uploads ([3ecaec9](https://github.com/Metronome-Industries/metronome-ruby/commit/3ecaec95494452452be47cccbd02848bf383ca33))
* **client:** follow redirects ([653d462](https://github.com/Metronome-Industries/metronome-ruby/commit/653d4629c1f93e44bf99759b6335f0b374497e02))
* **client:** generate classes for enums ([5a4eba2](https://github.com/Metronome-Industries/metronome-ruby/commit/5a4eba277814591f71f5d8fda030c8e589a5e78e))
* **client:** public model initializer ([bbb2ca7](https://github.com/Metronome-Industries/metronome-ruby/commit/bbb2ca70713d78cf90ae033a616cf9a835250aca))
* **client:** send `X-Stainless-Read-Timeout` header ([fd765f4](https://github.com/Metronome-Industries/metronome-ruby/commit/fd765f4c9b1c473d0fa016e2929ccde988ad4e69))
* enable gem building ([30e7ac3](https://github.com/Metronome-Industries/metronome-ruby/commit/30e7ac347d0dc93f4d2b592d885df1b7430e66d8))
* enable type annotations ([fd7e73f](https://github.com/Metronome-Industries/metronome-ruby/commit/fd7e73fb53b67d307878bf0ce54af117585ee324))
* escape path params ([e39d0d0](https://github.com/Metronome-Industries/metronome-ruby/commit/e39d0d083ab4d1982c535030ba54ece3df7404b6))
* examples for working with discriminated unions ([e6498dc](https://github.com/Metronome-Industries/metronome-ruby/commit/e6498dcf20d297292afda716f12879fa7c20e65b))
* exercise connection pool in tests ([37d7774](https://github.com/Metronome-Industries/metronome-ruby/commit/37d77740fc2d256c4be364e668c38b3320340932))
* generate enum examples ([ef00f31](https://github.com/Metronome-Industries/metronome-ruby/commit/ef00f3180512e3ec3b61073054d0dac36a439dbc))
* generate params classes ([7e6dd9c](https://github.com/Metronome-Industries/metronome-ruby/commit/7e6dd9c641af9926c3abceeddb4129920aa7524e))
* generate some omitted class names in doc comments ([2dcb0cc](https://github.com/Metronome-Industries/metronome-ruby/commit/2dcb0ccbb4b57e2e1c0a5cca4ed995921326b3fa))
* implement subsumption operator for base classes ([0baf4ce](https://github.com/Metronome-Industries/metronome-ruby/commit/0baf4cef5d8cba34b39be81221f8ea99293d68b0))
* implement unions ([56d5658](https://github.com/Metronome-Industries/metronome-ruby/commit/56d5658d55cf09717fe8e9999799ba277ad8da50))
* improve `ArrayOf` DSL to use `:[]` instead of `.new` ([7e28416](https://github.com/Metronome-Industries/metronome-ruby/commit/7e284162e88f8d6e0dc220bc34ceef639b961e74))
* improve interface readability, especially in `*.rbi` ([63d1303](https://github.com/Metronome-Industries/metronome-ruby/commit/63d13039bf17f7400ba5c66a6d9eef4cc445550c))
* improve sorbet attribute signatures ([298451e](https://github.com/Metronome-Industries/metronome-ruby/commit/298451e4893d18fb2d3fe51dc3aa2be693767e4d))
* inline sorbet type aliases ([4949b89](https://github.com/Metronome-Industries/metronome-ruby/commit/4949b89ca6410d77055a6b1cfb4e4d7413a1364b))
* isolate platform headers ([0d60f07](https://github.com/Metronome-Industries/metronome-ruby/commit/0d60f0710e60e320347fa28106c40c64523d3152))
* make `build_request` overridable ([c5b1d89](https://github.com/Metronome-Industries/metronome-ruby/commit/c5b1d899ce0339f5dc89d30cbca78d7968032dda))
* more consistent ArrayOf and HashOf DSL with re: lambda usage ([cafdfd2](https://github.com/Metronome-Industries/metronome-ruby/commit/cafdfd2738d5a4c4ed53b358444e7e4699e83188))
* render yard docs with hash and nil? info ([acc9209](https://github.com/Metronome-Industries/metronome-ruby/commit/acc9209bc1b6f7a7954b6d56eedf2969ba291075))
* replace test/unit with minitest to enable parallel testing ([67b4de1](https://github.com/Metronome-Industries/metronome-ruby/commit/67b4de141968609159ceb2942ae3f71416a268b5))
* replace test/unit with minitest to enable parallel testing ([28dcb74](https://github.com/Metronome-Industries/metronome-ruby/commit/28dcb7497c42702a16e80bc8be626630dc27843c))
* ruby add nilability annotations ([a6314a4](https://github.com/Metronome-Industries/metronome-ruby/commit/a6314a4cdf52ad3c04b523c2cb41312801595060))
* run rubocop in multiple processes when formatting ([86b1f46](https://github.com/Metronome-Industries/metronome-ruby/commit/86b1f4699d826789b8ab8a8384f547bef46d7b21))
* support const enums ([499f647](https://github.com/Metronome-Industries/metronome-ruby/commit/499f647e00cb53516ef48d6bf11f5f0ad9610d0b))
* unify param & return types in yard ([cd63374](https://github.com/Metronome-Industries/metronome-ruby/commit/cd63374af218293db114c7f6c84d231358a14bf2))


### Bug Fixes

* base client type annotations ([8a145fa](https://github.com/Metronome-Industries/metronome-ruby/commit/8a145fa464c46e5584a1ec03a33b8628594ef301))
* base page should be module instead of class ([4decd8b](https://github.com/Metronome-Industries/metronome-ruby/commit/4decd8bfc620ba4361be5f919f775b67d530b2a9))
* **client:** keep authorization headers on same-origin redirects ([9a59dba](https://github.com/Metronome-Industries/metronome-ruby/commit/9a59dba8861fca7054fea1a30d1e2e73341371d0))
* **client:** mark some request bodies as optional ([9a75479](https://github.com/Metronome-Industries/metronome-ruby/commit/9a75479b990072b12d422c19f05eff14124d2c2b))
* **client:** various items, including keying connection pool by origin, not host ([6965a6a](https://github.com/Metronome-Industries/metronome-ruby/commit/6965a6abb1df05dee7dc0dc3c1d3ecaa7c489a40))
* correctly annotate nil values in yard ([295c368](https://github.com/Metronome-Industries/metronome-ruby/commit/295c368afe8e5ee3970e309008ddb1cd34a541ad))
* correctly geneate array and map schemas with models ([67bb9f8](https://github.com/Metronome-Industries/metronome-ruby/commit/67bb9f82a098f434b93bec6a877b2ac32c2d6a4c))
* correctly mark optional arrays and hashes as nullable ([133fffb](https://github.com/Metronome-Industries/metronome-ruby/commit/133fffb8b5085a167caf4b311d027704fb492262))
* correctly mark some error values as optional ([706e1ee](https://github.com/Metronome-Industries/metronome-ruby/commit/706e1eeeb131000b88421e23f80c6cd82662a227))
* encode objects in multipart encoding as JSON ([d4a5fbf](https://github.com/Metronome-Industries/metronome-ruby/commit/d4a5fbfb526d0657b138b34310eba7e3be4dbd2d))
* error classes did not call `.to_s` on error uri ([7927bf4](https://github.com/Metronome-Industries/metronome-ruby/commit/7927bf43d73f728c6c33a33be553992e49963bf3))
* fix union variant duplication ([03a5584](https://github.com/Metronome-Industries/metronome-ruby/commit/03a5584655eada1c97fe96bcb99bae0d02e241be))
* make a typo for `FilePart.content` ([5e5fb6e](https://github.com/Metronome-Industries/metronome-ruby/commit/5e5fb6e25de223bc08c6fd48e671903152e65b4b))
* sorbet request method signatures should support default values ([5cb59e7](https://github.com/Metronome-Industries/metronome-ruby/commit/5cb59e75b00f916803e1e6b0be43715678a97a38))
* temporarily run CI without bundler cache ([a291716](https://github.com/Metronome-Industries/metronome-ruby/commit/a2917168de72d756bd28b2987890027dc3c21548))
* **type signature:** remove extraneous `params` from resource methods ([ab07462](https://github.com/Metronome-Industries/metronome-ruby/commit/ab07462d66c7c8032d1bb374d6406640a42e92d4))
* update outdated examples ([d2b14d0](https://github.com/Metronome-Industries/metronome-ruby/commit/d2b14d02011c76540564379a79b8b0f4a46d29b5))


### Chores

* accept `BaseClient` where `Client` were accepted ([c957f8e](https://github.com/Metronome-Industries/metronome-ruby/commit/c957f8ece8496720f309f95c539c2800a129c3db))
* add generator safe directory ([ad91a31](https://github.com/Metronome-Industries/metronome-ruby/commit/ad91a31e3c570353e423101bbf463776107dfa5d))
* add more private yard doc annotations ([3b8a1b8](https://github.com/Metronome-Industries/metronome-ruby/commit/3b8a1b8cbcec9b2644a5a721287a1e6cd3af6c68))
* add type annotations for requester ([3c68adb](https://github.com/Metronome-Industries/metronome-ruby/commit/3c68adbdba7b8dd8e955952e34deec483b5f752d))
* adjust method param class position in yard doc for convenience ([8aeacc4](https://github.com/Metronome-Industries/metronome-ruby/commit/8aeacc40953bcfa85a745d4967a589fb5278935e))
* adjust whitespace in comments ([0f23035](https://github.com/Metronome-Industries/metronome-ruby/commit/0f2303564428bab680654b5632dfa08be86c2429))
* bump lockfile ([91265b7](https://github.com/Metronome-Industries/metronome-ruby/commit/91265b781692994d02af5a0f83cfe67cd4be2cdc))
* **ci:** bump prism mock server version ([17b4722](https://github.com/Metronome-Industries/metronome-ruby/commit/17b4722a6c6d840a8dcd23be50b1614d6470ae15))
* **ci:** limit release doctor target branches ([98578e9](https://github.com/Metronome-Industries/metronome-ruby/commit/98578e92a88ebe75911dea0330b16a9252037509))
* **ci:** limit release doctor target branches ([e5b8fce](https://github.com/Metronome-Industries/metronome-ruby/commit/e5b8fcea34daf59750f426c7d70ca7b127a73c01))
* clamp timeout to range of positive floats ([d784dd5](https://github.com/Metronome-Industries/metronome-ruby/commit/d784dd5e94e136518e2111f48a500874c694f71d))
* **client:** extract out client agnostic code into utils ([44850f8](https://github.com/Metronome-Industries/metronome-ruby/commit/44850f8819986f3a37fac6c36189d8c15dd86fc6))
* **client:** normalize header names ([3dfd0e3](https://github.com/Metronome-Industries/metronome-ruby/commit/3dfd0e3de30697483413f1b5ea2e50d954073719))
* **client:** normalize header names ([38ab8ad](https://github.com/Metronome-Industries/metronome-ruby/commit/38ab8ad3714550572189e3017d0a9db6e77ff84e))
* **client:** refactor to use RFC3986_PARSER for URL handling ([dbcd17d](https://github.com/Metronome-Industries/metronome-ruby/commit/dbcd17d750479a973c7f664d823829d41d82ed07))
* consistent string literal escaping ([5f1f6a4](https://github.com/Metronome-Industries/metronome-ruby/commit/5f1f6a45c2aa0dfd8fcdbb2446bb0d751930cf99))
* do not git ignore `bin/` ([ee3fcf9](https://github.com/Metronome-Industries/metronome-ruby/commit/ee3fcf9d4a6331901dbc876e9c4d664ffbb24c43))
* enable full pagination tests ([b7141b1](https://github.com/Metronome-Industries/metronome-ruby/commit/b7141b14d8abe1e5fcacb5c0113698a7166e7ce6))
* **examples:** minor formatting changes ([f28ded7](https://github.com/Metronome-Industries/metronome-ruby/commit/f28ded7b9e6981bc54addbb56297c47cd8c6a402))
* fix a yard doc comment ([78ce784](https://github.com/Metronome-Industries/metronome-ruby/commit/78ce78409a8b1ff5625ebed022dae923b5b14558))
* formatting change for `*.rbi` files ([140ba0e](https://github.com/Metronome-Industries/metronome-ruby/commit/140ba0e15b5c2d29771a08969de59f28ea632baf))
* fully qualify `Array` and `Hash` in rbs files to avoid collisions ([2ac8035](https://github.com/Metronome-Industries/metronome-ruby/commit/2ac803586cff1353c9a2d5250946d70109ec2ee5))
* generate params class initializers ([ec10413](https://github.com/Metronome-Industries/metronome-ruby/commit/ec10413be30ee9d1d720e3ff16199b01bbfe4834))
* improve doc comment readability ([7c9ba94](https://github.com/Metronome-Industries/metronome-ruby/commit/7c9ba94d0f0c0c248748058aa88654802795f15b))
* improve uri interpolation internals ([3f2110f](https://github.com/Metronome-Industries/metronome-ruby/commit/3f2110f12c027fa462b76ae289151163480f6e8d))
* improve yard doc folding and reduce repetition ([bae738b](https://github.com/Metronome-Industries/metronome-ruby/commit/bae738b3241ace9603b11f83627d5aef28890b03))
* **internal:** annotate request options with type aliases in sorbet ([108ded5](https://github.com/Metronome-Industries/metronome-ruby/commit/108ded5ead93875c6206ee2335af2cd17e27d843))
* **internal:** codegen related update ([c6158a9](https://github.com/Metronome-Industries/metronome-ruby/commit/c6158a9c110e2c1f10fc6e89ed97742f3ef4704a))
* **internal:** codegen related update ([1756c82](https://github.com/Metronome-Industries/metronome-ruby/commit/1756c82ed32e404997b7fa1388344ed8887d9c2c))
* **internal:** codegen related update ([60d38da](https://github.com/Metronome-Industries/metronome-ruby/commit/60d38da95240e9e3fb95153d601c7b415e33e2cb))
* **internal:** codegen related update ([6d1daa0](https://github.com/Metronome-Industries/metronome-ruby/commit/6d1daa01e6253c2f5d815061472bce647a0ed72c))
* **internal:** codegen related update ([c4f2e10](https://github.com/Metronome-Industries/metronome-ruby/commit/c4f2e10bddd924f88bf920787886e1d1d2624c0d))
* **internal:** codegen related update ([77fe712](https://github.com/Metronome-Industries/metronome-ruby/commit/77fe71245cda1530202f7aaae5ad1b05b8489db1))
* **internal:** codegen related update ([772a686](https://github.com/Metronome-Industries/metronome-ruby/commit/772a6867de6ddef5e18ad7d83f7e4472757bc4a8))
* **internal:** codegen related update ([0c380cb](https://github.com/Metronome-Industries/metronome-ruby/commit/0c380cb12d733eb0c393bfa5c6cc05c15062bf7a))
* **internal:** codegen related update ([7522297](https://github.com/Metronome-Industries/metronome-ruby/commit/75222977acee3a21b9a857fdf432622b0c5cdc3e))
* **internal:** codegen related update ([cc99a68](https://github.com/Metronome-Industries/metronome-ruby/commit/cc99a68d70674cee594e58b8a92891500c878076))
* **internal:** codegen related update ([f7cd4dd](https://github.com/Metronome-Industries/metronome-ruby/commit/f7cd4ddd0602a144576e07e4d6d8a8c3e3a211b1))
* **internal:** codegen related update ([78e6e92](https://github.com/Metronome-Industries/metronome-ruby/commit/78e6e92b9965cbe10b5ffc41bb7ada0d520f3ab5))
* **internal:** codegen related update ([175708e](https://github.com/Metronome-Industries/metronome-ruby/commit/175708e6178c016c3c3c229ef7f1947cf91f780e))
* **internal:** codegen related update ([84331fd](https://github.com/Metronome-Industries/metronome-ruby/commit/84331fd00a4a84e449d7dc8df6f9cc2b8f53d904))
* **internal:** codegen related update ([a4040ae](https://github.com/Metronome-Industries/metronome-ruby/commit/a4040aecefc8b9b12ab050e45b4fdab5cc463667))
* **internal:** codegen related update ([723286f](https://github.com/Metronome-Industries/metronome-ruby/commit/723286f5bfae499bd6ea679781719c853e0c347c))
* **internal:** codegen related update ([313aaf4](https://github.com/Metronome-Industries/metronome-ruby/commit/313aaf42ff81361dd18b5eb676bb50b86c5896c0))
* **internal:** codegen related update ([ee81ba5](https://github.com/Metronome-Industries/metronome-ruby/commit/ee81ba5a15b224354cabf1e6042d8bf76dedde35))
* **internal:** codegen related update ([14a9230](https://github.com/Metronome-Industries/metronome-ruby/commit/14a9230d1c883009c2522868638934842df1e0d9))
* **internal:** codegen related update ([ba66732](https://github.com/Metronome-Industries/metronome-ruby/commit/ba6673239d3ab92727e60bff3ec486f3ed65778f))
* **internal:** codegen related update ([3fd3e90](https://github.com/Metronome-Industries/metronome-ruby/commit/3fd3e9097626829afd44f468ec4732c6b7e0e68c))
* **internal:** codegen related update ([965baa3](https://github.com/Metronome-Industries/metronome-ruby/commit/965baa34896e53df3d8319d794be410eb98fe8f1))
* **internal:** codegen related update ([54e4d96](https://github.com/Metronome-Industries/metronome-ruby/commit/54e4d96a5bc6463a2c8b42d875ffcbb393be3c42))
* **internal:** codegen related update ([7733e36](https://github.com/Metronome-Industries/metronome-ruby/commit/7733e368a3169f53515249100ea9873b161251a7))
* **internal:** codegen related update ([07d63f7](https://github.com/Metronome-Industries/metronome-ruby/commit/07d63f7622864fa2c535830e7d8f3944e5773779))
* **internal:** codegen related update ([7a82ba2](https://github.com/Metronome-Industries/metronome-ruby/commit/7a82ba2dfe94aed97e1ab957750dea3ca72c4a77))
* **internal:** codegen related update ([743daea](https://github.com/Metronome-Industries/metronome-ruby/commit/743daeaeda6bed9743804fdc2c66d3f2db69c74b))
* **internal:** codegen related update ([a005f4a](https://github.com/Metronome-Industries/metronome-ruby/commit/a005f4a2782f6f8ce4c48aeb9d802de3667bd34b))
* **internal:** codegen related update ([60d2150](https://github.com/Metronome-Industries/metronome-ruby/commit/60d21507bf2644e0532752420908a36f3c75bce9))
* **internal:** dependency updates ([dae1d9d](https://github.com/Metronome-Industries/metronome-ruby/commit/dae1d9dd4a1c337cb86df104fa3ac210e2ac99c7))
* **internal:** formatting ([6651519](https://github.com/Metronome-Industries/metronome-ruby/commit/6651519d69dba12cf6b982b017bd2b0c109a07df))
* **internal:** group related utils together ([a850951](https://github.com/Metronome-Industries/metronome-ruby/commit/a850951b30259c6d7694a8b144b61183cc3b447d))
* **internal:** improve sdk internal docs / types ([08e37ba](https://github.com/Metronome-Industries/metronome-ruby/commit/08e37ba0b69c5e4c5645d2eb746763efed913e79))
* **internal:** prune unused `extern` references ([e7b4589](https://github.com/Metronome-Industries/metronome-ruby/commit/e7b458967679f235b3b79c9303372ad90cc9f495))
* **internal:** refactor release doctor script ([3c6fae6](https://github.com/Metronome-Industries/metronome-ruby/commit/3c6fae6a21831394d312f0077d505cd83c1bc0c4))
* **internal:** refactor release doctor script ([f2d9529](https://github.com/Metronome-Industries/metronome-ruby/commit/f2d9529e3b1e56203cf922790cbc7dff9465713d))
* **internal:** refactor request stack ([1085406](https://github.com/Metronome-Industries/metronome-ruby/commit/10854060b28242c3948b2d168c6ce85179dd6103))
* **internal:** remove unnecessary `rbi/lib` folder ([f3782bd](https://github.com/Metronome-Industries/metronome-ruby/commit/f3782bd4fad07be3ec160f424ac709af9fba05ec))
* **internal:** restore release-please configuration files ([d1520bd](https://github.com/Metronome-Industries/metronome-ruby/commit/d1520bde30dd08d529c594bbabd61993c48dd071))
* **internal:** restore release-please configuration files ([518ba10](https://github.com/Metronome-Industries/metronome-ruby/commit/518ba10e60ab7908ded848c3a8b00cef8180a0cc))
* link to param model in method yard docs ([3712f5d](https://github.com/Metronome-Industries/metronome-ruby/commit/3712f5d130678765812ce18b215d0d855b16d383))
* make MFA optional depending on token ([e0b73b2](https://github.com/Metronome-Industries/metronome-ruby/commit/e0b73b2a9a866557f0abccc2c0b1f8c53ecccd0f))
* migrate to pattern matching for testing ([99eda74](https://github.com/Metronome-Industries/metronome-ruby/commit/99eda74ca1f5e91c43cd1514bddea817d3a41611))
* minor formatting changes ([07271c7](https://github.com/Metronome-Industries/metronome-ruby/commit/07271c7ee11426ffb7db85d3ecbc2a7ce3625aa6))
* minor scripting improvements ([6239d27](https://github.com/Metronome-Industries/metronome-ruby/commit/6239d27cf19780a7757321b2685952014c1473ba))
* misc code formatting changes ([0d6fcae](https://github.com/Metronome-Industries/metronome-ruby/commit/0d6fcaedc885e3c48d1263354434d6e673640922))
* more accurate type annotations and aliases ([b58e55f](https://github.com/Metronome-Industries/metronome-ruby/commit/b58e55f34e10a15920f2097fd4ce02358f68ddbe))
* more detailed yard docs for base client ([c873885](https://github.com/Metronome-Industries/metronome-ruby/commit/c87388590e929c67b65b9a555f57e2c51861a615))
* more detailed yard docs for sdk utils ([47fa25f](https://github.com/Metronome-Industries/metronome-ruby/commit/47fa25fe04ed67e90ed46a3d20f53a8fa48bcbde))
* more explicit privacy annotations ([0c89a6b](https://github.com/Metronome-Industries/metronome-ruby/commit/0c89a6bfad0207df01f8f974e620fd7b63d7b646))
* move basemodel examples into tests ([bdb0f60](https://github.com/Metronome-Industries/metronome-ruby/commit/bdb0f609ae5cd2a86e5c227e284c526abeef7200))
* re-arrange request-options method definitions ([13ad274](https://github.com/Metronome-Industries/metronome-ruby/commit/13ad27497d2dd1424a657ece1851cb37ff7d9ac3))
* re-order init params in accordance with their optionality ([a5de536](https://github.com/Metronome-Industries/metronome-ruby/commit/a5de53688f7bad2dd864059305d9bab307b0852e))
* re-order resource classes constructor position ([a924e08](https://github.com/Metronome-Industries/metronome-ruby/commit/a924e087f88ea1dfdc31a2b2e4833782bcd9af2f))
* rebuild project due to codegen change ([52652dc](https://github.com/Metronome-Industries/metronome-ruby/commit/52652dc3a7e2d1de45a1989da3b59d167b10a577))
* rebuild project due to codegen change ([d89e5dd](https://github.com/Metronome-Industries/metronome-ruby/commit/d89e5dd82aaf66b3bd3616b95e9bc615317527aa))
* rebuild project due to codegen change ([78c38cb](https://github.com/Metronome-Industries/metronome-ruby/commit/78c38cb5a9e0059d576bc8cfc7bae85d42a6c57c))
* rebuild project due to codegen change ([08dda8b](https://github.com/Metronome-Industries/metronome-ruby/commit/08dda8b3c9942d4992420ea137ee778aa6b0d34a))
* rebuild project due to codegen change ([704237e](https://github.com/Metronome-Industries/metronome-ruby/commit/704237e62fb2905b9ea89d97971a61ed89a27134))
* rebuild project due to codegen change ([7baf930](https://github.com/Metronome-Industries/metronome-ruby/commit/7baf930a80097802c4dbebddc298641f043959bb))
* rebuild project due to codegen change ([053a193](https://github.com/Metronome-Industries/metronome-ruby/commit/053a193db140f73227506096943c2d9e1db41687))
* rebuild project due to codegen change ([b6b60bd](https://github.com/Metronome-Industries/metronome-ruby/commit/b6b60bd9c80d2e038f4bdc05f678446c3e1b8eeb))
* rebuild project due to codegen change ([96b06c7](https://github.com/Metronome-Industries/metronome-ruby/commit/96b06c75cf9ba29aa96d65698928a08e80b7f5f9))
* rebuild project due to codegen change ([b280834](https://github.com/Metronome-Industries/metronome-ruby/commit/b2808340d4031be841cc8e069d27be02c7c4ed61))
* rebuild project due to codegen change ([ed63e4b](https://github.com/Metronome-Industries/metronome-ruby/commit/ed63e4b66f37983e5261b9ebe5fc36c7a8526eac))
* rebuild project due to codegen change ([ad195d4](https://github.com/Metronome-Industries/metronome-ruby/commit/ad195d4c4caec34028985c45cf66cebcdef26128))
* rebuild project due to oas spec rename ([a160fea](https://github.com/Metronome-Industries/metronome-ruby/commit/a160fea6efa816182262db87fb51594bf46c1890))
* reduce format task verbosity ([721ca55](https://github.com/Metronome-Industries/metronome-ruby/commit/721ca551a9620eff12bae9d56be0538c7eefafac))
* reduce format task verbosity ([f9e400c](https://github.com/Metronome-Industries/metronome-ruby/commit/f9e400c1dcafbdd804cea2f0f1a8373962b84e7a))
* reduce test verbosity ([67a6160](https://github.com/Metronome-Industries/metronome-ruby/commit/67a616009c4aa58be3545fc2a07a29c544cc2136))
* refactor util method signatures ([fa63217](https://github.com/Metronome-Industries/metronome-ruby/commit/fa63217b1e10f009ebc3b5976686b5facb83dab0))
* **refactor:** improve requester internals ([1ad1dfc](https://github.com/Metronome-Industries/metronome-ruby/commit/1ad1dfc4308a152e905d86de1a7698f871424f7b))
* rename internal type aliases ([3c6cbf7](https://github.com/Metronome-Industries/metronome-ruby/commit/3c6cbf7e864760f6eb41dfacb18b3ba6f31acb8c))
* rename internal variable ([e828e4a](https://github.com/Metronome-Industries/metronome-ruby/commit/e828e4a417f4c6b71974b6b30ae362ab759fbb5a))
* reorganize import ordering ([ca99cdc](https://github.com/Metronome-Industries/metronome-ruby/commit/ca99cdc25cc467e79e714014453a09e8cb49ac91))
* reorganize request construction hash to mirror HTTP semantics ([9751992](https://github.com/Metronome-Industries/metronome-ruby/commit/97519927e387548f583b4e9ca59543a235977bf0))
* slightly more robust utils ([2cfd5cf](https://github.com/Metronome-Industries/metronome-ruby/commit/2cfd5cf4f3e3265cd6a2bbcb918d274e97a502bb))
* sort imports via topological dependency & file path ([709dc2a](https://github.com/Metronome-Industries/metronome-ruby/commit/709dc2a388c141fc3437c27d24252028e12451a0))
* styling improvements in doc strings ([cf350e9](https://github.com/Metronome-Industries/metronome-ruby/commit/cf350e9222305ccbf4fe6c44daaa96a779ae392f))
* support (deprecated) ruby 3.0 as well ([cd49078](https://github.com/Metronome-Industries/metronome-ruby/commit/cd49078371269ebf17ebe111737dd234f9904a14))
* **tests:** add tests for all resources ([91e89f5](https://github.com/Metronome-Industries/metronome-ruby/commit/91e89f5a392d1fe7350ff25c673c3dab2b44c952))
* **tests:** update prism version ([9d45348](https://github.com/Metronome-Industries/metronome-ruby/commit/9d453484963802b82c24b7c6b9f8c62c2392f0ea))
* **tests:** update prism version ([b20fa51](https://github.com/Metronome-Industries/metronome-ruby/commit/b20fa51620eee1e507da42a5221b085b90613200))
* **types:** more detailed type documentation ([34ef8bc](https://github.com/Metronome-Industries/metronome-ruby/commit/34ef8bc2864e130e7b64256af875fb2ca5a6c034))
* update SDK settings ([44826ac](https://github.com/Metronome-Industries/metronome-ruby/commit/44826acfa40ec0b3d08abd9e88686f15cb602038))
* use concise syntax for pattern matching ([8819da9](https://github.com/Metronome-Industries/metronome-ruby/commit/8819da975c6262f89a5747713bcdb01490170f34))
* use more descriptive rubocop output format ([a5a4971](https://github.com/Metronome-Industries/metronome-ruby/commit/a5a49719004baf02f26d8791377c8ab85b8c4c94))
* whitespace changes ([5355e6a](https://github.com/Metronome-Industries/metronome-ruby/commit/5355e6a5ba59743e2cd5dbeb331c85916744092d))


### Refactors

* **client:** impose consistent sdk internals layout ([4229d92](https://github.com/Metronome-Industries/metronome-ruby/commit/4229d92d18e6d7a0ade7409b0f5ff6858454cd2b))
* remove special testing only request header ([0087801](https://github.com/Metronome-Industries/metronome-ruby/commit/00878010ee2ea4cadf8886202754a4c24d007f26))
