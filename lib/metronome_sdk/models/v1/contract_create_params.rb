# frozen_string_literal: true

module MetronomeSDK
  module Models
    module V1
      # @see MetronomeSDK::Resources::V1::Contracts#create
      class ContractCreateParams < MetronomeSDK::Internal::Type::BaseModel
        extend MetronomeSDK::Internal::Type::RequestParameters::Converter
        include MetronomeSDK::Internal::Type::RequestParameters

        # @!attribute customer_id
        #
        #   @return [String]
        required :customer_id, String

        # @!attribute starting_at
        #   inclusive contract start time
        #
        #   @return [Time]
        required :starting_at, Time

        # @!attribute allow_subhour_alignment
        #   If true, `starting_at` and `ending_before` may fall off an hour boundary (e.g.
        #   1:30 instead of 1:00). Defaults to false, which requires both to be on an hour
        #   boundary.
        #
        #   @return [Boolean, nil]
        optional :allow_subhour_alignment, MetronomeSDK::Internal::Type::Boolean

        # @!attribute billing_provider_configuration
        #   The billing provider configuration associated with a contract. Provide either an
        #   ID or the provider and delivery method.
        #
        #   @return [MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration, nil]
        optional :billing_provider_configuration,
                 -> { MetronomeSDK::V1::ContractCreateParams::BillingProviderConfiguration }

        # @!attribute commits
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Commit>, nil]
        optional :commits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Commit] }

        # @!attribute credits
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Credit>, nil]
        optional :credits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Credit] }

        # @!attribute custom_fields
        #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

        # @!attribute discounts
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Discount>, nil]
        optional :discounts,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Discount] }

        # @!attribute ending_before
        #   exclusive contract end time
        #
        #   @return [Time, nil]
        optional :ending_before, Time

        # @!attribute hierarchy_configuration
        #
        #   @return [MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration, nil]
        optional :hierarchy_configuration, -> { MetronomeSDK::V1::ContractCreateParams::HierarchyConfiguration }

        # @!attribute multiplier_override_prioritization
        #   Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
        #   prices automatically. EXPLICIT prioritization requires specifying priorities for
        #   each multiplier; the one with the lowest priority value will be prioritized
        #   first. If tiered overrides are used, prioritization must be explicit.
        #
        #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::MultiplierOverridePrioritization, nil]
        optional :multiplier_override_prioritization,
                 enum: -> { MetronomeSDK::V1::ContractCreateParams::MultiplierOverridePrioritization }

        # @!attribute name
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute net_payment_terms_days
        #
        #   @return [Float, nil]
        optional :net_payment_terms_days, Float

        # @!attribute netsuite_sales_order_id
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [String, nil]
        optional :netsuite_sales_order_id, String

        # @!attribute overrides
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Override>, nil]
        optional :overrides,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Override] }

        # @!attribute package_alias
        #   Selects the package linked to the specified alias as of the contract's start
        #   date. Mutually exclusive with package_id.
        #
        #   @return [String, nil]
        optional :package_alias, String

        # @!attribute package_customizations
        #   Adjustments applied on top of the package's baseline configuration when
        #   provisioning the contract.
        #
        #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations, nil]
        optional :package_customizations, -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations }

        # @!attribute package_id
        #   If provided, provisions a customer on a package instead of creating a
        #   traditional contract. When specified, only customer_id, starting_at, package_id,
        #   uniqueness_key, transition, and custom_fields are allowed.
        #
        #   @return [String, nil]
        optional :package_id, String

        # @!attribute prepaid_balance_threshold_configuration
        #
        #   @return [MetronomeSDK::Models::PrepaidBalanceThresholdConfiguration, nil]
        optional :prepaid_balance_threshold_configuration,
                 -> { MetronomeSDK::PrepaidBalanceThresholdConfiguration }

        # @!attribute professional_services
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::ProfessionalService>, nil]
        optional :professional_services,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::ProfessionalService] }

        # @!attribute rate_card_alias
        #   Selects the rate card linked to the specified alias as of the contract's start
        #   date.
        #
        #   @return [String, nil]
        optional :rate_card_alias, String

        # @!attribute rate_card_id
        #
        #   @return [String, nil]
        optional :rate_card_id, String

        # @!attribute recurring_commits
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit>, nil]
        optional :recurring_commits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::RecurringCommit] }

        # @!attribute recurring_credits
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit>, nil]
        optional :recurring_credits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::RecurringCredit] }

        # @!attribute reseller_royalties
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty>, nil]
        optional :reseller_royalties,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::ResellerRoyalty] }

        # @!attribute revenue_system_configuration
        #   The revenue system configuration associated with a contract. Provide either an
        #   ID or the provider and delivery method.
        #
        #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration, nil]
        optional :revenue_system_configuration,
                 -> { MetronomeSDK::V1::ContractCreateParams::RevenueSystemConfiguration }

        # @!attribute salesforce_opportunity_id
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [String, nil]
        optional :salesforce_opportunity_id, String

        # @!attribute scheduled_charges
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge>, nil]
        optional :scheduled_charges,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::ScheduledCharge] }

        # @!attribute scheduled_charges_on_usage_invoices
        #   Determines which scheduled and commit charges to consolidate onto the Contract's
        #   usage invoice. The charge's `timestamp` must match the usage invoice's
        #   `ending_before` date for consolidation to occur. This field cannot be modified
        #   after a Contract has been created. If this field is omitted, charges will appear
        #   on a separate invoice from usage charges.
        #
        #   For recurring fixed fees, such as a monthly platform fee, use a
        #   [subscription](/guides/pricing-packaging/subscription/provision-your-customer)
        #   with `billing_cycle_config.invoice_placement` set to `ON_USAGE_INVOICE` instead
        #   of recurring scheduled charges with this field set to `ALL`. Metronome
        #   recalculates a subscription's usage invoice line items from the current contract
        #   each time it invoices, so the charges stay on the correct usage invoice after
        #   contract edits such as end date changes or transitions. Use this field for
        #   one-time scheduled charges and commit purchases, which subscriptions can't
        #   represent.
        #
        #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::ScheduledChargesOnUsageInvoices, nil]
        optional :scheduled_charges_on_usage_invoices,
                 enum: -> { MetronomeSDK::V1::ContractCreateParams::ScheduledChargesOnUsageInvoices }

        # @!attribute spend_threshold_configuration
        #
        #   @return [MetronomeSDK::Models::SpendThresholdConfiguration, nil]
        optional :spend_threshold_configuration, -> { MetronomeSDK::SpendThresholdConfiguration }

        # @!attribute spend_trackers
        #   Spend trackers to attach to this contract. Aliases must be unique within a
        #   contract.
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker>, nil]
        optional :spend_trackers,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::SpendTracker] }

        # @!attribute subscriptions
        #   Optional list of
        #   [subscriptions](https://docs.metronome.com/manage-product-access/create-subscription/)
        #   to add to the contract.
        #
        #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Subscription>, nil]
        optional :subscriptions,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Subscription] }

        # @!attribute total_contract_value
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [Float, nil]
        optional :total_contract_value, Float

        # @!attribute transition
        #
        #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Transition, nil]
        optional :transition, -> { MetronomeSDK::V1::ContractCreateParams::Transition }

        # @!attribute uniqueness_key
        #   Prevents the creation of duplicates. If a request to create a record is made
        #   with a previously used uniqueness key, a new record will not be created and the
        #   request will fail with a 409 error.
        #
        #   @return [String, nil]
        optional :uniqueness_key, String

        # @!attribute usage_filter
        #
        #   @return [MetronomeSDK::Models::BaseUsageFilter, nil]
        optional :usage_filter, -> { MetronomeSDK::BaseUsageFilter }

        # @!attribute usage_statement_schedule
        #
        #   @return [MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule, nil]
        optional :usage_statement_schedule, -> { MetronomeSDK::V1::ContractCreateParams::UsageStatementSchedule }

        # @!method initialize(customer_id:, starting_at:, allow_subhour_alignment: nil, billing_provider_configuration: nil, commits: nil, credits: nil, custom_fields: nil, discounts: nil, ending_before: nil, hierarchy_configuration: nil, multiplier_override_prioritization: nil, name: nil, net_payment_terms_days: nil, netsuite_sales_order_id: nil, overrides: nil, package_alias: nil, package_customizations: nil, package_id: nil, prepaid_balance_threshold_configuration: nil, professional_services: nil, rate_card_alias: nil, rate_card_id: nil, recurring_commits: nil, recurring_credits: nil, reseller_royalties: nil, revenue_system_configuration: nil, salesforce_opportunity_id: nil, scheduled_charges: nil, scheduled_charges_on_usage_invoices: nil, spend_threshold_configuration: nil, spend_trackers: nil, subscriptions: nil, total_contract_value: nil, transition: nil, uniqueness_key: nil, usage_filter: nil, usage_statement_schedule: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::V1::ContractCreateParams} for more details.
        #
        #   @param customer_id [String]
        #
        #   @param starting_at [Time] inclusive contract start time
        #
        #   @param allow_subhour_alignment [Boolean] If true, `starting_at` and `ending_before` may fall off an hour boundary (e.g. 1
        #
        #   @param billing_provider_configuration [MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration] The billing provider configuration associated with a contract. Provide either an
        #
        #   @param commits [Array<MetronomeSDK::Models::V1::ContractCreateParams::Commit>]
        #
        #   @param credits [Array<MetronomeSDK::Models::V1::ContractCreateParams::Credit>]
        #
        #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @param discounts [Array<MetronomeSDK::Models::V1::ContractCreateParams::Discount>] This field's availability is dependent on your client's configuration.
        #
        #   @param ending_before [Time] exclusive contract end time
        #
        #   @param hierarchy_configuration [MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration]
        #
        #   @param multiplier_override_prioritization [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::MultiplierOverridePrioritization] Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list price
        #
        #   @param name [String]
        #
        #   @param net_payment_terms_days [Float]
        #
        #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
        #
        #   @param overrides [Array<MetronomeSDK::Models::V1::ContractCreateParams::Override>]
        #
        #   @param package_alias [String] Selects the package linked to the specified alias as of the contract's start dat
        #
        #   @param package_customizations [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations] Adjustments applied on top of the package's baseline configuration when provisio
        #
        #   @param package_id [String] If provided, provisions a customer on a package instead of creating a traditiona
        #
        #   @param prepaid_balance_threshold_configuration [MetronomeSDK::Models::PrepaidBalanceThresholdConfiguration]
        #
        #   @param professional_services [Array<MetronomeSDK::Models::V1::ContractCreateParams::ProfessionalService>] This field's availability is dependent on your client's configuration.
        #
        #   @param rate_card_alias [String] Selects the rate card linked to the specified alias as of the contract's start d
        #
        #   @param rate_card_id [String]
        #
        #   @param recurring_commits [Array<MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit>]
        #
        #   @param recurring_credits [Array<MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit>]
        #
        #   @param reseller_royalties [Array<MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty>] This field's availability is dependent on your client's configuration.
        #
        #   @param revenue_system_configuration [MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration] The revenue system configuration associated with a contract. Provide either an I
        #
        #   @param salesforce_opportunity_id [String] This field's availability is dependent on your client's configuration.
        #
        #   @param scheduled_charges [Array<MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge>]
        #
        #   @param scheduled_charges_on_usage_invoices [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::ScheduledChargesOnUsageInvoices] Determines which scheduled and commit charges to consolidate onto the Contract's
        #
        #   @param spend_threshold_configuration [MetronomeSDK::Models::SpendThresholdConfiguration]
        #
        #   @param spend_trackers [Array<MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker>] Spend trackers to attach to this contract. Aliases must be unique within a contr
        #
        #   @param subscriptions [Array<MetronomeSDK::Models::V1::ContractCreateParams::Subscription>] Optional list of [subscriptions](https://docs.metronome.com/manage-product-acces
        #
        #   @param total_contract_value [Float] This field's availability is dependent on your client's configuration.
        #
        #   @param transition [MetronomeSDK::Models::V1::ContractCreateParams::Transition]
        #
        #   @param uniqueness_key [String] Prevents the creation of duplicates. If a request to create a record is made wit
        #
        #   @param usage_filter [MetronomeSDK::Models::BaseUsageFilter]
        #
        #   @param usage_statement_schedule [MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule]
        #
        #   @param request_options [MetronomeSDK::RequestOptions, Hash{Symbol=>Object}]

        class BillingProviderConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute billing_provider
          #   Do not specify if using billing_provider_configuration_id.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration::BillingProvider, nil]
          optional :billing_provider,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::BillingProviderConfiguration::BillingProvider }

          # @!attribute billing_provider_configuration_id
          #   The Metronome ID of the billing provider configuration. Use when a customer has
          #   multiple configurations with the same billing provider and delivery method.
          #   Otherwise, specify the billing_provider and delivery_method.
          #
          #   @return [String, nil]
          optional :billing_provider_configuration_id, String

          # @!attribute delivery_method
          #   Do not specify if using billing_provider_configuration_id.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration::DeliveryMethod, nil]
          optional :delivery_method,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::BillingProviderConfiguration::DeliveryMethod }

          # @!method initialize(billing_provider: nil, billing_provider_configuration_id: nil, delivery_method: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration}
          #   for more details.
          #
          #   The billing provider configuration associated with a contract. Provide either an
          #   ID or the provider and delivery method.
          #
          #   @param billing_provider [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration::BillingProvider] Do not specify if using billing_provider_configuration_id.
          #
          #   @param billing_provider_configuration_id [String] The Metronome ID of the billing provider configuration. Use when a customer has
          #
          #   @param delivery_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration::DeliveryMethod] Do not specify if using billing_provider_configuration_id.

          # Do not specify if using billing_provider_configuration_id.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration#billing_provider
          module BillingProvider
            extend MetronomeSDK::Internal::Type::Enum

            AWS_MARKETPLACE = :aws_marketplace
            AZURE_MARKETPLACE = :azure_marketplace
            GCP_MARKETPLACE = :gcp_marketplace
            STRIPE = :stripe
            NETSUITE = :netsuite

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Do not specify if using billing_provider_configuration_id.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::BillingProviderConfiguration#delivery_method
          module DeliveryMethod
            extend MetronomeSDK::Internal::Type::Enum

            DIRECT_TO_BILLING_PROVIDER = :direct_to_billing_provider
            AWS_SQS = :aws_sqs
            AWS_SNS = :aws_sns

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Commit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute type
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::Type]
          required :type, enum: -> { MetronomeSDK::V1::ContractCreateParams::Commit::Type }

          # @!attribute access_schedule
          #   Required: Schedule for distributing the commit to the customer. For "POSTPAID"
          #   commits only one schedule item is allowed. Spend access must match the invoice
          #   total; quantity access specifies the committed quantity units.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Commit::AccessSchedule, nil]
          optional :access_schedule, -> { MetronomeSDK::V1::ContractCreateParams::Commit::AccessSchedule }

          # @!attribute amount
          #   (DEPRECATED) Use access_schedule and invoice_schedule instead.
          #
          #   @return [Float, nil]
          optional :amount, Float

          # @!attribute applicable_product_ids
          #   Which products the commit applies to. If applicable_product_ids,
          #   applicable_product_tags or specifiers are not provided, the commit applies to
          #   all products.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute applicable_product_tags
          #   Which tags the commit applies to. If applicable_product_ids,
          #   applicable_product_tags or specifiers are not provided, the commit applies to
          #   all products.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute custom_fields
          #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute description
          #   Used only in UI/API. It is not exposed to end customers.
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute hierarchy_configuration
          #   Optional configuration for commit hierarchy access control
          #
          #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
          optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

          # @!attribute invoice_schedule
          #   Required for "POSTPAID" commits: one true-up invoice date at or after access
          #   ends. Spend totals must match access; quantity commits require
          #   quantity_to_fiat_conversion_rate and an explicit fiat invoice total equal to
          #   access quantity times the conversion rate. Optional for "PREPAID" commits: if
          #   not provided, this will be a "complimentary" commit with no invoice.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule, nil]
          optional :invoice_schedule, -> { MetronomeSDK::V1::ContractCreateParams::Commit::InvoiceSchedule }

          # @!attribute name
          #   displayed on invoices
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute netsuite_sales_order_id
          #   This field's availability is dependent on your client's configuration.
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String

          # @!attribute priority
          #   If multiple commits are applicable, the one with the lower priority will apply
          #   first. Defaults to 100 if not specified. To consume credits and commits in
          #   earliest-expiration-first order, see
          #   [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
          #
          #   @return [Float, nil]
          optional :priority, Float

          # @!attribute rate_type
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V1::ContractCreateParams::Commit::RateType }

          # @!attribute rollover_fraction
          #   Fraction of unused segments that will be rolled over. Must be between 0 and 1.
          #   Quantity postpaid commits do not support rollover; omit this field or set it
          #   to 0.
          #
          #   @return [Float, nil]
          optional :rollover_fraction, Float

          # @!attribute specifiers
          #   List of filters that determine what kind of customer usage draws down a commit
          #   or credit. A customer's usage needs to meet the condition of at least one of the
          #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
          #   be used together with `applicable_product_ids` or `applicable_product_tags`.
          #
          #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
          optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

          # @!attribute spend_tracker_attributes
          #   Optional attributes for spend tracker integration. Immutable after creation.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Commit::SpendTrackerAttributes, nil]
          optional :spend_tracker_attributes,
                   -> { MetronomeSDK::V1::ContractCreateParams::Commit::SpendTrackerAttributes }

          # @!attribute temporary_id
          #   A temporary ID for the commit that can be used to reference the commit for
          #   commit specific overrides.
          #
          #   @return [String, nil]
          optional :temporary_id, String

          # @!method initialize(product_id:, type:, access_schedule: nil, amount: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, invoice_schedule: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, rate_type: nil, rollover_fraction: nil, specifiers: nil, spend_tracker_attributes: nil, temporary_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::Commit} for more details.
          #
          #   @param product_id [String]
          #
          #   @param type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::Type]
          #
          #   @param access_schedule [MetronomeSDK::Models::V1::ContractCreateParams::Commit::AccessSchedule] Required: Schedule for distributing the commit to the customer. For "POSTPAID" c
          #
          #   @param amount [Float] (DEPRECATED) Use access_schedule and invoice_schedule instead.
          #
          #   @param applicable_product_ids [Array<String>] Which products the commit applies to. If applicable_product_ids, applicable_prod
          #
          #   @param applicable_product_tags [Array<String>] Which tags the commit applies to. If applicable*product_ids, applicable_product*
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param description [String] Used only in UI/API. It is not exposed to end customers.
          #
          #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for commit hierarchy access control
          #
          #   @param invoice_schedule [MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule] Required for "POSTPAID" commits: one true-up invoice date at or after access end
          #
          #   @param name [String] displayed on invoices
          #
          #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
          #
          #   @param priority [Float] If multiple commits are applicable, the one with the lower priority will apply f
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::RateType]
          #
          #   @param rollover_fraction [Float] Fraction of unused segments that will be rolled over. Must be between 0 and 1. Q
          #
          #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
          #
          #   @param spend_tracker_attributes [MetronomeSDK::Models::V1::ContractCreateParams::Commit::SpendTrackerAttributes] Optional attributes for spend tracker integration. Immutable after creation.
          #
          #   @param temporary_id [String] A temporary ID for the commit that can be used to reference the commit for commi

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit#type
          module Type
            extend MetronomeSDK::Internal::Type::Enum

            PREPAID = :PREPAID
            POSTPAID = :POSTPAID

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit#access_schedule
          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Commit::AccessSchedule::ScheduleItem>]
            required :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Commit::AccessSchedule::ScheduleItem] }

            # @!attribute access_type
            #   Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            #   usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            #   omitted.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::AccessSchedule::AccessType, nil]
            optional :access_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Commit::AccessSchedule::AccessType }

            # @!attribute credit_type_id
            #   Defaults to USD (cents) if not passed
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!method initialize(schedule_items:, access_type: nil, credit_type_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Commit::AccessSchedule} for
            #   more details.
            #
            #   Required: Schedule for distributing the commit to the customer. For "POSTPAID"
            #   commits only one schedule item is allowed. Spend access must match the invoice
            #   total; quantity access specifies the committed quantity units.
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::Commit::AccessSchedule::ScheduleItem>]
            #
            #   @param access_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::AccessSchedule::AccessType] Determines how the balance is drawn down. `SPEND` deducts the dollar cost of usa
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount
              #
              #   @return [Float]
              required :amount, Float

              # @!attribute ending_before
              #   RFC 3339 timestamp (exclusive)
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute starting_at
              #   RFC 3339 timestamp (inclusive)
              #
              #   @return [Time]
              required :starting_at, Time

              # @!method initialize(amount:, ending_before:, starting_at:)
              #   @param amount [Float]
              #
              #   @param ending_before [Time] RFC 3339 timestamp (exclusive)
              #
              #   @param starting_at [Time] RFC 3339 timestamp (inclusive)
            end

            # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            # omitted.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit::AccessSchedule#access_type
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              SPEND = :SPEND
              QUANTITY = :QUANTITY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit#invoice_schedule
          class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute credit_type_id
            #   Defaults to USD (cents) if not passed.
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!attribute do_not_invoice
            #   This field is only applicable to commit invoice schedules. If true, this
            #   schedule will not generate an invoice.
            #
            #   @return [Boolean, nil]
            optional :do_not_invoice, MetronomeSDK::Internal::Type::Boolean

            # @!attribute quantity_to_fiat_conversion_rate
            #   Positive conversion rate from unused quantity units to the invoice currency.
            #   Must be greater than zero; zero-rate postpaid settlement is not supported.
            #   Required when adding quantity postpaid commits. Specify invoice amount or both
            #   unit_price and quantity; the invoice total must equal access quantity times this
            #   rate.
            #
            #   @return [Float, nil]
            optional :quantity_to_fiat_conversion_rate, Float

            # @!attribute recurring_schedule
            #   Enter the unit price and quantity for the charge or instead only send the
            #   amount. If amount is sent, the unit price is assumed to be the amount and
            #   quantity is inferred to be 1.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule, nil]
            optional :recurring_schedule,
                     -> { MetronomeSDK::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule }

            # @!attribute schedule_items
            #   Either provide amount or provide both unit_price and quantity.
            #
            #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::ScheduleItem>, nil]
            optional :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Commit::InvoiceSchedule::ScheduleItem] }

            # @!method initialize(credit_type_id: nil, do_not_invoice: nil, quantity_to_fiat_conversion_rate: nil, recurring_schedule: nil, schedule_items: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule} for
            #   more details.
            #
            #   Required for "POSTPAID" commits: one true-up invoice date at or after access
            #   ends. Spend totals must match access; quantity commits require
            #   quantity_to_fiat_conversion_rate and an explicit fiat invoice total equal to
            #   access quantity times the conversion rate. Optional for "PREPAID" commits: if
            #   not provided, this will be a "complimentary" commit with no invoice.
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed.
            #
            #   @param do_not_invoice [Boolean] This field is only applicable to commit invoice schedules. If true, this schedul
            #
            #   @param quantity_to_fiat_conversion_rate [Float] Positive conversion rate from unused quantity units to the invoice currency. Mus
            #
            #   @param recurring_schedule [MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule] Enter the unit price and quantity for the charge or instead only send the amount
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::ScheduleItem>] Either provide amount or provide both unit_price and quantity.

            # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule#recurring_schedule
            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount_distribution
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule::AmountDistribution]
              required :amount_distribution,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule::AmountDistribution }

              # @!attribute ending_before
              #   RFC 3339 timestamp (exclusive).
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule::Frequency]
              required :frequency,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule::Frequency }

              # @!attribute starting_at
              #   RFC 3339 timestamp (inclusive).
              #
              #   @return [Time]
              required :starting_at, Time

              # @!attribute amount
              #   Amount for the charge. Can be provided instead of unit_price and quantity. If
              #   amount is sent, the unit_price is assumed to be the amount and quantity is
              #   inferred to be 1.
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #   Quantity for the charge. Will be multiplied by unit_price to determine the
              #   amount and must be specified with unit_price. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute unit_price
              #   Unit price for the charge. Will be multiplied by quantity to determine the
              #   amount and must be specified with quantity. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(amount_distribution:, ending_before:, frequency:, starting_at:, amount: nil, quantity: nil, unit_price: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule}
              #   for more details.
              #
              #   Enter the unit price and quantity for the charge or instead only send the
              #   amount. If amount is sent, the unit price is assumed to be the amount and
              #   quantity is inferred to be 1.
              #
              #   @param amount_distribution [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule::AmountDistribution]
              #
              #   @param ending_before [Time] RFC 3339 timestamp (exclusive).
              #
              #   @param frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule::Frequency]
              #
              #   @param starting_at [Time] RFC 3339 timestamp (inclusive).
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun

              # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule#amount_distribution
              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                DIVIDED = :DIVIDED
                DIVIDED_ROUNDED = :DIVIDED_ROUNDED
                EACH = :EACH

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::RecurringSchedule#frequency
              module Frequency
                extend MetronomeSDK::Internal::Type::Enum

                MONTHLY = :MONTHLY
                QUARTERLY = :QUARTERLY
                SEMI_ANNUAL = :SEMI_ANNUAL
                ANNUAL = :ANNUAL

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute timestamp
              #   timestamp of the scheduled event
              #
              #   @return [Time]
              required :timestamp, Time

              # @!attribute amount
              #   Amount for the charge. Can be provided instead of unit_price and quantity. If
              #   amount is sent, the unit_price is assumed to be the amount and quantity is
              #   inferred to be 1.
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #   Quantity for the charge. Will be multiplied by unit_price to determine the
              #   amount and must be specified with unit_price. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute unit_price
              #   Unit price for the charge. Will be multiplied by quantity to determine the
              #   amount and must be specified with quantity. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(timestamp:, amount: nil, quantity: nil, unit_price: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::Commit::InvoiceSchedule::ScheduleItem}
              #   for more details.
              #
              #   @param timestamp [Time] timestamp of the scheduled event
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_RATE = :COMMIT_RATE
            LIST_RATE = :LIST_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Commit#spend_tracker_attributes
          class SpendTrackerAttributes < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute counts_as_discounted
            #   If true, this commit will be included in spend trackers with discounted set to
            #   DISCOUNTED_ONLY
            #
            #   @return [Boolean]
            required :counts_as_discounted, MetronomeSDK::Internal::Type::Boolean

            # @!method initialize(counts_as_discounted:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Commit::SpendTrackerAttributes}
            #   for more details.
            #
            #   Optional attributes for spend tracker integration. Immutable after creation.
            #
            #   @param counts_as_discounted [Boolean] If true, this commit will be included in spend trackers with discounted set to D
          end
        end

        class Credit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access_schedule
          #   Schedule for distributing the credit to the customer.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Credit::AccessSchedule]
          required :access_schedule, -> { MetronomeSDK::V1::ContractCreateParams::Credit::AccessSchedule }

          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute applicable_product_ids
          #   Which products the credit applies to. If both applicable_product_ids and
          #   applicable_product_tags are not provided, the credit applies to all products.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute applicable_product_tags
          #   Which tags the credit applies to. If both applicable_product_ids and
          #   applicable_product_tags are not provided, the credit applies to all products.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute custom_fields
          #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute description
          #   Used only in UI/API. It is not exposed to end customers.
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute hierarchy_configuration
          #   Optional configuration for credit hierarchy access control
          #
          #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
          optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

          # @!attribute name
          #   displayed on invoices
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute netsuite_sales_order_id
          #   This field's availability is dependent on your client's configuration.
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String

          # @!attribute priority
          #   If multiple credits are applicable, the one with the lower priority will apply
          #   first. Defaults to 100 if not specified. To consume credits and commits in
          #   earliest-expiration-first order, see
          #   [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
          #
          #   @return [Float, nil]
          optional :priority, Float

          # @!attribute rate_type
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Credit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V1::ContractCreateParams::Credit::RateType }

          # @!attribute rollover_fraction
          #   Fraction of unused segments that will be rolled over. Must be between 0 and 1.
          #
          #   @return [Float, nil]
          optional :rollover_fraction, Float

          # @!attribute specifiers
          #   List of filters that determine what kind of customer usage draws down a commit
          #   or credit. A customer's usage needs to meet the condition of at least one of the
          #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
          #   be used together with `applicable_product_ids` or `applicable_product_tags`.
          #
          #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
          optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

          # @!method initialize(access_schedule:, product_id:, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, rate_type: nil, rollover_fraction: nil, specifiers: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::Credit} for more details.
          #
          #   @param access_schedule [MetronomeSDK::Models::V1::ContractCreateParams::Credit::AccessSchedule] Schedule for distributing the credit to the customer.
          #
          #   @param product_id [String]
          #
          #   @param applicable_product_ids [Array<String>] Which products the credit applies to. If both applicable_product_ids and applica
          #
          #   @param applicable_product_tags [Array<String>] Which tags the credit applies to. If both applicable*product_ids and applicable*
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param description [String] Used only in UI/API. It is not exposed to end customers.
          #
          #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for credit hierarchy access control
          #
          #   @param name [String] displayed on invoices
          #
          #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
          #
          #   @param priority [Float] If multiple credits are applicable, the one with the lower priority will apply f
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Credit::RateType]
          #
          #   @param rollover_fraction [Float] Fraction of unused segments that will be rolled over. Must be between 0 and 1.
          #
          #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Credit#access_schedule
          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Credit::AccessSchedule::ScheduleItem>]
            required :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Credit::AccessSchedule::ScheduleItem] }

            # @!attribute access_type
            #   Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            #   usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            #   omitted.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Credit::AccessSchedule::AccessType, nil]
            optional :access_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Credit::AccessSchedule::AccessType }

            # @!attribute credit_type_id
            #   Defaults to USD (cents) if not passed
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!method initialize(schedule_items:, access_type: nil, credit_type_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Credit::AccessSchedule} for
            #   more details.
            #
            #   Schedule for distributing the credit to the customer.
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::Credit::AccessSchedule::ScheduleItem>]
            #
            #   @param access_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Credit::AccessSchedule::AccessType] Determines how the balance is drawn down. `SPEND` deducts the dollar cost of usa
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount
              #
              #   @return [Float]
              required :amount, Float

              # @!attribute ending_before
              #   RFC 3339 timestamp (exclusive)
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute starting_at
              #   RFC 3339 timestamp (inclusive)
              #
              #   @return [Time]
              required :starting_at, Time

              # @!method initialize(amount:, ending_before:, starting_at:)
              #   @param amount [Float]
              #
              #   @param ending_before [Time] RFC 3339 timestamp (exclusive)
              #
              #   @param starting_at [Time] RFC 3339 timestamp (inclusive)
            end

            # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            # omitted.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::Credit::AccessSchedule#access_type
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              SPEND = :SPEND
              QUANTITY = :QUANTITY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Credit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_RATE = :COMMIT_RATE
            LIST_RATE = :LIST_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Discount < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute schedule
          #   Must provide either schedule_items or recurring_schedule.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule]
          required :schedule, -> { MetronomeSDK::V1::ContractCreateParams::Discount::Schedule }

          # @!attribute custom_fields
          #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute name
          #   displayed on invoices
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute netsuite_sales_order_id
          #   This field's availability is dependent on your client's configuration.
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String

          # @!method initialize(product_id:, schedule:, custom_fields: nil, name: nil, netsuite_sales_order_id: nil)
          #   @param product_id [String]
          #
          #   @param schedule [MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule] Must provide either schedule_items or recurring_schedule.
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param name [String] displayed on invoices
          #
          #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Discount#schedule
          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute credit_type_id
            #   Defaults to USD (cents) if not passed.
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!attribute do_not_invoice
            #   This field is only applicable to commit invoice schedules. If true, this
            #   schedule will not generate an invoice.
            #
            #   @return [Boolean, nil]
            optional :do_not_invoice, MetronomeSDK::Internal::Type::Boolean

            # @!attribute quantity_to_fiat_conversion_rate
            #   Positive conversion rate from unused quantity units to the invoice currency.
            #   Must be greater than zero; zero-rate postpaid settlement is not supported.
            #   Required when adding quantity postpaid commits. Specify invoice amount or both
            #   unit_price and quantity; the invoice total must equal access quantity times this
            #   rate.
            #
            #   @return [Float, nil]
            optional :quantity_to_fiat_conversion_rate, Float

            # @!attribute recurring_schedule
            #   Enter the unit price and quantity for the charge or instead only send the
            #   amount. If amount is sent, the unit price is assumed to be the amount and
            #   quantity is inferred to be 1.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule, nil]
            optional :recurring_schedule,
                     -> { MetronomeSDK::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule }

            # @!attribute schedule_items
            #   Either provide amount or provide both unit_price and quantity.
            #
            #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::ScheduleItem>, nil]
            optional :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Discount::Schedule::ScheduleItem] }

            # @!method initialize(credit_type_id: nil, do_not_invoice: nil, quantity_to_fiat_conversion_rate: nil, recurring_schedule: nil, schedule_items: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule} for more
            #   details.
            #
            #   Must provide either schedule_items or recurring_schedule.
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed.
            #
            #   @param do_not_invoice [Boolean] This field is only applicable to commit invoice schedules. If true, this schedul
            #
            #   @param quantity_to_fiat_conversion_rate [Float] Positive conversion rate from unused quantity units to the invoice currency. Mus
            #
            #   @param recurring_schedule [MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule] Enter the unit price and quantity for the charge or instead only send the amount
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::ScheduleItem>] Either provide amount or provide both unit_price and quantity.

            # @see MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule#recurring_schedule
            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount_distribution
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule::AmountDistribution]
              required :amount_distribution,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule::AmountDistribution }

              # @!attribute ending_before
              #   RFC 3339 timestamp (exclusive).
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule::Frequency]
              required :frequency,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule::Frequency }

              # @!attribute starting_at
              #   RFC 3339 timestamp (inclusive).
              #
              #   @return [Time]
              required :starting_at, Time

              # @!attribute amount
              #   Amount for the charge. Can be provided instead of unit_price and quantity. If
              #   amount is sent, the unit_price is assumed to be the amount and quantity is
              #   inferred to be 1.
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #   Quantity for the charge. Will be multiplied by unit_price to determine the
              #   amount and must be specified with unit_price. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute unit_price
              #   Unit price for the charge. Will be multiplied by quantity to determine the
              #   amount and must be specified with quantity. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(amount_distribution:, ending_before:, frequency:, starting_at:, amount: nil, quantity: nil, unit_price: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule}
              #   for more details.
              #
              #   Enter the unit price and quantity for the charge or instead only send the
              #   amount. If amount is sent, the unit price is assumed to be the amount and
              #   quantity is inferred to be 1.
              #
              #   @param amount_distribution [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule::AmountDistribution]
              #
              #   @param ending_before [Time] RFC 3339 timestamp (exclusive).
              #
              #   @param frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule::Frequency]
              #
              #   @param starting_at [Time] RFC 3339 timestamp (inclusive).
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun

              # @see MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule#amount_distribution
              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                DIVIDED = :DIVIDED
                DIVIDED_ROUNDED = :DIVIDED_ROUNDED
                EACH = :EACH

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::RecurringSchedule#frequency
              module Frequency
                extend MetronomeSDK::Internal::Type::Enum

                MONTHLY = :MONTHLY
                QUARTERLY = :QUARTERLY
                SEMI_ANNUAL = :SEMI_ANNUAL
                ANNUAL = :ANNUAL

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute timestamp
              #   timestamp of the scheduled event
              #
              #   @return [Time]
              required :timestamp, Time

              # @!attribute amount
              #   Amount for the charge. Can be provided instead of unit_price and quantity. If
              #   amount is sent, the unit_price is assumed to be the amount and quantity is
              #   inferred to be 1.
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #   Quantity for the charge. Will be multiplied by unit_price to determine the
              #   amount and must be specified with unit_price. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute unit_price
              #   Unit price for the charge. Will be multiplied by quantity to determine the
              #   amount and must be specified with quantity. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(timestamp:, amount: nil, quantity: nil, unit_price: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::Discount::Schedule::ScheduleItem}
              #   for more details.
              #
              #   @param timestamp [Time] timestamp of the scheduled event
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun
            end
          end
        end

        class HierarchyConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute parent
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::Parent, nil]
          optional :parent, -> { MetronomeSDK::V1::ContractCreateParams::HierarchyConfiguration::Parent }

          # @!attribute parent_behavior
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::ParentBehavior, nil]
          optional :parent_behavior,
                   -> { MetronomeSDK::V1::ContractCreateParams::HierarchyConfiguration::ParentBehavior }

          # @!attribute payer
          #   Indicates which customer should pay for the child's invoice charges
          #
          #   **SELF**: The child pays for its own invoice charges
          #
          #   **PARENT**: The parent pays for the child's invoice charges
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::Payer, nil]
          optional :payer, enum: -> { MetronomeSDK::V1::ContractCreateParams::HierarchyConfiguration::Payer }

          # @!attribute usage_statement_behavior
          #   Indicates the behavior of the child's invoice statements on the parent's
          #   invoices.
          #
          #   **CONSOLIDATE**: Child's invoice statements will be added to parent's
          #   consolidated invoices
          #
          #   **SEPARATE**: Child's invoice statements will appear not appear on parent's
          #   consolidated invoices
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::UsageStatementBehavior, nil]
          optional :usage_statement_behavior,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::HierarchyConfiguration::UsageStatementBehavior }

          # @!method initialize(parent: nil, parent_behavior: nil, payer: nil, usage_statement_behavior: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration} for
          #   more details.
          #
          #   @param parent [MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::Parent]
          #
          #   @param parent_behavior [MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::ParentBehavior]
          #
          #   @param payer [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::Payer] Indicates which customer should pay for the child's invoice charges
          #
          #   @param usage_statement_behavior [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::UsageStatementBehavior] Indicates the behavior of the child's invoice statements on the parent's invoice

          # @see MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration#parent
          class Parent < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute contract_id
            #
            #   @return [String]
            required :contract_id, String

            # @!attribute customer_id
            #
            #   @return [String]
            required :customer_id, String

            # @!method initialize(contract_id:, customer_id:)
            #   @param contract_id [String]
            #   @param customer_id [String]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration#parent_behavior
          class ParentBehavior < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute invoice_consolidation_type
            #   Indicates the desired behavior of consolidated invoices generated by the parent
            #   in a customer hierarchy
            #
            #   **CONCATENATE**: Statements on the invoices of child customers will be appended
            #   to the consolidated invoice
            #
            #   **NONE**: Do not generate consolidated invoices
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::ParentBehavior::InvoiceConsolidationType, nil]
            optional :invoice_consolidation_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::HierarchyConfiguration::ParentBehavior::InvoiceConsolidationType }

            # @!method initialize(invoice_consolidation_type: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::ParentBehavior}
            #   for more details.
            #
            #   @param invoice_consolidation_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::ParentBehavior::InvoiceConsolidationType] Indicates the desired behavior of consolidated invoices generated by the parent

            # Indicates the desired behavior of consolidated invoices generated by the parent
            # in a customer hierarchy
            #
            # **CONCATENATE**: Statements on the invoices of child customers will be appended
            # to the consolidated invoice
            #
            # **NONE**: Do not generate consolidated invoices
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration::ParentBehavior#invoice_consolidation_type
            module InvoiceConsolidationType
              extend MetronomeSDK::Internal::Type::Enum

              CONCATENATE = :CONCATENATE
              NONE = :NONE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # Indicates which customer should pay for the child's invoice charges
          #
          # **SELF**: The child pays for its own invoice charges
          #
          # **PARENT**: The parent pays for the child's invoice charges
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration#payer
          module Payer
            extend MetronomeSDK::Internal::Type::Enum

            SELF = :SELF
            PARENT = :PARENT

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Indicates the behavior of the child's invoice statements on the parent's
          # invoices.
          #
          # **CONSOLIDATE**: Child's invoice statements will be added to parent's
          # consolidated invoices
          #
          # **SEPARATE**: Child's invoice statements will appear not appear on parent's
          # consolidated invoices
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::HierarchyConfiguration#usage_statement_behavior
          module UsageStatementBehavior
            extend MetronomeSDK::Internal::Type::Enum

            CONSOLIDATE = :CONSOLIDATE
            SEPARATE = :SEPARATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
        # prices automatically. EXPLICIT prioritization requires specifying priorities for
        # each multiplier; the one with the lowest priority value will be prioritized
        # first. If tiered overrides are used, prioritization must be explicit.
        module MultiplierOverridePrioritization
          extend MetronomeSDK::Internal::Type::Enum

          LOWEST_MULTIPLIER = :LOWEST_MULTIPLIER
          EXPLICIT = :EXPLICIT

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class Override < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute starting_at
          #   RFC 3339 timestamp indicating when the override will start applying (inclusive)
          #
          #   @return [Time]
          required :starting_at, Time

          # @!attribute applicable_product_tags
          #   tags identifying products whose rates are being overridden. Cannot be used in
          #   conjunction with override_specifiers.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute ending_before
          #   RFC 3339 timestamp indicating when the override will stop applying (exclusive)
          #
          #   @return [Time, nil]
          optional :ending_before, Time

          # @!attribute entitled
          #
          #   @return [Boolean, nil]
          optional :entitled, MetronomeSDK::Internal::Type::Boolean

          # @!attribute is_commit_specific
          #   Indicates whether the override should only apply to commits. Defaults to
          #   `false`. If `true` you can specify relevant commits in `override_specifiers` by
          #   passing `commit_ids`, `recurring_commit_ids`, or `any_commit_or_credit_ids`. If
          #   you do not specify any of these fields, the override will apply when consuming
          #   any prepaid commit, postpaid commit, or credit
          #
          #   @return [Boolean, nil]
          optional :is_commit_specific, MetronomeSDK::Internal::Type::Boolean

          # @!attribute multiplier
          #   Required for MULTIPLIER type. Must be >=0.
          #
          #   @return [Float, nil]
          optional :multiplier, Float

          # @!attribute override_specifiers
          #   Cannot be used in conjunction with product_id or applicable_product_tags. If
          #   provided, the override will apply to all products with the specified specifiers.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Override::OverrideSpecifier>, nil]
          optional :override_specifiers,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Override::OverrideSpecifier] }

          # @!attribute overwrite_rate
          #   Required for OVERWRITE type.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Override::OverwriteRate, nil]
          optional :overwrite_rate, -> { MetronomeSDK::V1::ContractCreateParams::Override::OverwriteRate }

          # @!attribute priority
          #   Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
          #   Under EXPLICIT prioritization, overwrites are prioritized first, and then tiered
          #   and multiplier overrides are prioritized by their priority value (lowest first).
          #   Must be > 0.
          #
          #   @return [Float, nil]
          optional :priority, Float

          # @!attribute product_id
          #   ID of the product whose rate is being overridden. Cannot be used in conjunction
          #   with override_specifiers.
          #
          #   @return [String, nil]
          optional :product_id, String

          # @!attribute target
          #   Indicates whether the override applies to commit rates or list rates. Can only
          #   be used for overrides that have `is_commit_specific` set to `true`. Defaults to
          #   `"LIST_RATE"`.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Override::Target, nil]
          optional :target, enum: -> { MetronomeSDK::V1::ContractCreateParams::Override::Target }

          # @!attribute tiers
          #   Required for TIERED type. Must have at least one tier.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::Override::Tier>, nil]
          optional :tiers,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::Override::Tier] }

          # @!attribute type
          #   Overwrites are prioritized over multipliers and tiered overrides.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Override::Type, nil]
          optional :type, enum: -> { MetronomeSDK::V1::ContractCreateParams::Override::Type }

          # @!method initialize(starting_at:, applicable_product_tags: nil, ending_before: nil, entitled: nil, is_commit_specific: nil, multiplier: nil, override_specifiers: nil, overwrite_rate: nil, priority: nil, product_id: nil, target: nil, tiers: nil, type: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::Override} for more details.
          #
          #   @param starting_at [Time] RFC 3339 timestamp indicating when the override will start applying (inclusive)
          #
          #   @param applicable_product_tags [Array<String>] tags identifying products whose rates are being overridden. Cannot be used in co
          #
          #   @param ending_before [Time] RFC 3339 timestamp indicating when the override will stop applying (exclusive)
          #
          #   @param entitled [Boolean]
          #
          #   @param is_commit_specific [Boolean] Indicates whether the override should only apply to commits. Defaults to `false`
          #
          #   @param multiplier [Float] Required for MULTIPLIER type. Must be >=0.
          #
          #   @param override_specifiers [Array<MetronomeSDK::Models::V1::ContractCreateParams::Override::OverrideSpecifier>] Cannot be used in conjunction with product_id or applicable_product_tags. If pro
          #
          #   @param overwrite_rate [MetronomeSDK::Models::V1::ContractCreateParams::Override::OverwriteRate] Required for OVERWRITE type.
          #
          #   @param priority [Float] Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
          #
          #   @param product_id [String] ID of the product whose rate is being overridden. Cannot be used in conjunction
          #
          #   @param target [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Override::Target] Indicates whether the override applies to commit rates or list rates. Can only b
          #
          #   @param tiers [Array<MetronomeSDK::Models::V1::ContractCreateParams::Override::Tier>] Required for TIERED type. Must have at least one tier.
          #
          #   @param type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Override::Type] Overwrites are prioritized over multipliers and tiered overrides.

          class OverrideSpecifier < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute any_commit_or_credit_ids
            #   Can only be used for commit specific overrides. Must be used in conjunction with
            #   one of `product_id`, `product_tags`, `pricing_group_values`, or
            #   `presentation_group_values`. Must be used instead of both `commit_ids` and
            #   `recurring_commit_ids` If provided, the override will apply to any specified
            #   commit, credit, recurring commit or recurring credit IDs.
            #
            #   @return [Array<String>, nil]
            optional :any_commit_or_credit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute billing_frequency
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Override::OverrideSpecifier::BillingFrequency, nil]
            optional :billing_frequency,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Override::OverrideSpecifier::BillingFrequency }

            # @!attribute commit_ids
            #   Can only be used for commit specific overrides. Must be used in conjunction with
            #   one of `product_id`, `product_tags`, `pricing_group_values`, or
            #   `presentation_group_values`. If provided, the override will only apply to the
            #   specified commits. If not provided, the override will apply to all commits.
            #
            #   @return [Array<String>, nil]
            optional :commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute presentation_group_values
            #   A map of group names to values. The override will only apply to line items with
            #   the specified presentation group values.
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :presentation_group_values, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute pricing_group_values
            #   A map of pricing group names to values. The override will only apply to products
            #   with the specified pricing group values.
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :pricing_group_values, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute product_id
            #   If provided, the override will only apply to the product with the specified ID.
            #
            #   @return [String, nil]
            optional :product_id, String

            # @!attribute product_tags
            #   If provided, the override will only apply to products with all the specified
            #   tags.
            #
            #   @return [Array<String>, nil]
            optional :product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute recurring_commit_ids
            #   Can only be used for commit specific overrides. Must be used in conjunction with
            #   one of `product_id`, `product_tags`, `pricing_group_values`, or
            #   `presentation_group_values`. If provided, the override will only apply to
            #   commits created by the specified recurring commit ids.
            #
            #   @return [Array<String>, nil]
            optional :recurring_commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!method initialize(any_commit_or_credit_ids: nil, billing_frequency: nil, commit_ids: nil, presentation_group_values: nil, pricing_group_values: nil, product_id: nil, product_tags: nil, recurring_commit_ids: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Override::OverrideSpecifier}
            #   for more details.
            #
            #   @param any_commit_or_credit_ids [Array<String>] Can only be used for commit specific overrides. Must be used in conjunction with
            #
            #   @param billing_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Override::OverrideSpecifier::BillingFrequency]
            #
            #   @param commit_ids [Array<String>] Can only be used for commit specific overrides. Must be used in conjunction with
            #
            #   @param presentation_group_values [Hash{Symbol=>String}] A map of group names to values. The override will only apply to line items with
            #
            #   @param pricing_group_values [Hash{Symbol=>String}] A map of pricing group names to values. The override will only apply to products
            #
            #   @param product_id [String] If provided, the override will only apply to the product with the specified ID.
            #
            #   @param product_tags [Array<String>] If provided, the override will only apply to products with all the specified tag
            #
            #   @param recurring_commit_ids [Array<String>] Can only be used for commit specific overrides. Must be used in conjunction with

            # @see MetronomeSDK::Models::V1::ContractCreateParams::Override::OverrideSpecifier#billing_frequency
            module BillingFrequency
              extend MetronomeSDK::Internal::Type::Enum

              MONTHLY = :MONTHLY
              QUARTERLY = :QUARTERLY
              SEMI_ANNUAL = :SEMI_ANNUAL
              ANNUAL = :ANNUAL
              WEEKLY = :WEEKLY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Override#overwrite_rate
          class OverwriteRate < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute rate_type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Override::OverwriteRate::RateType]
            required :rate_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Override::OverwriteRate::RateType }

            # @!attribute credit_type_id
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!attribute custom_rate
            #   Only set for CUSTOM rate_type. This field is interpreted by custom rate
            #   processors.
            #
            #   @return [Hash{Symbol=>Object}, nil]
            optional :custom_rate, MetronomeSDK::Internal::Type::HashOf[MetronomeSDK::Internal::Type::Unknown]

            # @!attribute is_prorated
            #   Default proration configuration. Only valid for SUBSCRIPTION rate_type. Must be
            #   set to true.
            #
            #   @return [Boolean, nil]
            optional :is_prorated, MetronomeSDK::Internal::Type::Boolean

            # @!attribute price
            #   Default price. For FLAT rate_type, this must be >=0. For PERCENTAGE rate_type,
            #   this is a decimal fraction, e.g. use 0.1 for 10%; this must be >=0 and <=1.
            #
            #   @return [Float, nil]
            optional :price, Float

            # @!attribute quantity
            #   Default quantity. For SUBSCRIPTION rate_type, this must be >=0.
            #
            #   @return [Float, nil]
            optional :quantity, Float

            # @!attribute tiers
            #   Only set for TIERED rate_type.
            #
            #   @return [Array<MetronomeSDK::Models::Tier>, nil]
            optional :tiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Tier] }

            # @!method initialize(rate_type:, credit_type_id: nil, custom_rate: nil, is_prorated: nil, price: nil, quantity: nil, tiers: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Override::OverwriteRate} for
            #   more details.
            #
            #   Required for OVERWRITE type.
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Override::OverwriteRate::RateType]
            #
            #   @param credit_type_id [String]
            #
            #   @param custom_rate [Hash{Symbol=>Object}] Only set for CUSTOM rate_type. This field is interpreted by custom rate processo
            #
            #   @param is_prorated [Boolean] Default proration configuration. Only valid for SUBSCRIPTION rate_type. Must be
            #
            #   @param price [Float] Default price. For FLAT rate_type, this must be >=0. For PERCENTAGE rate_type, t
            #
            #   @param quantity [Float] Default quantity. For SUBSCRIPTION rate_type, this must be >=0.
            #
            #   @param tiers [Array<MetronomeSDK::Models::Tier>] Only set for TIERED rate_type.

            # @see MetronomeSDK::Models::V1::ContractCreateParams::Override::OverwriteRate#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              FLAT = :FLAT
              PERCENTAGE = :PERCENTAGE
              SUBSCRIPTION = :SUBSCRIPTION
              TIERED = :TIERED
              TIERED_PERCENTAGE = :TIERED_PERCENTAGE
              CUSTOM = :CUSTOM

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # Indicates whether the override applies to commit rates or list rates. Can only
          # be used for overrides that have `is_commit_specific` set to `true`. Defaults to
          # `"LIST_RATE"`.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::Override#target
          module Target
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_RATE = :COMMIT_RATE
            LIST_RATE = :LIST_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class Tier < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute multiplier
            #
            #   @return [Float]
            required :multiplier, Float

            # @!attribute size
            #
            #   @return [Float, nil]
            optional :size, Float

            # @!method initialize(multiplier:, size: nil)
            #   @param multiplier [Float]
            #   @param size [Float]
          end

          # Overwrites are prioritized over multipliers and tiered overrides.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::Override#type
          module Type
            extend MetronomeSDK::Internal::Type::Enum

            OVERWRITE = :OVERWRITE
            MULTIPLIER = :MULTIPLIER
            TIERED = :TIERED

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class PackageCustomizations < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute add_commits
          #   Commits added to the contract on top of the package's baseline configuration.
          #   Same shape as create_contract's commits.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit>, nil]
          optional :add_commits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit] }

          # @!attribute add_credits
          #   Credits added to the contract on top of the package's baseline configuration.
          #   Same shape as create_contract's credits.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit>, nil]
          optional :add_credits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCredit] }

          # @!attribute add_overrides
          #   Rate overrides layered onto the contract on top of the package's baseline
          #   configuration. Same shape as create_contract's overrides, except override
          #   specifiers can also name commits defined on the package by template id.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride>, nil]
          optional :add_overrides,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddOverride] }

          # @!attribute add_recurring_commits
          #   Recurring commits added to the contract on top of the package's baseline
          #   configuration. Same shape as create_contract's recurring_commits, except
          #   subscription_config can also name a subscription defined on the package by
          #   template_subscription_id or template_subscription_alias.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit>, nil]
          optional :add_recurring_commits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit] }

          # @!attribute add_recurring_credits
          #   Recurring credits added to the contract on top of the package's baseline
          #   configuration. Same shape as create_contract's recurring_credits, except
          #   subscription_config can also name a subscription defined on the package by
          #   template_subscription_id or template_subscription_alias.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit>, nil]
          optional :add_recurring_credits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit] }

          # @!attribute add_scheduled_charges
          #   Scheduled charges added to the contract on top of the package's baseline
          #   configuration. Same shape as create_contract's scheduled_charges.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge>, nil]
          optional :add_scheduled_charges,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge] }

          # @!attribute add_spend_trackers
          #   Spend trackers added to the contract on top of the package's baseline
          #   configuration. Same shape as create_contract's spend_trackers; aliases must be
          #   unique within a contract.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker>, nil]
          optional :add_spend_trackers,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker] }

          # @!attribute add_subscriptions
          #   New subscriptions added to the contract on top of the package's baseline
          #   configuration. Distinct from modify_subscriptions, which adjusts subscriptions
          #   defined on the package template. Same shape as create_contract's subscriptions.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription>, nil]
          optional :add_subscriptions,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription] }

          # @!attribute modify_recurring_commits
          #   Per-contract values for recurring commits defined on the package. Every template
          #   recurring commit whose `anchor_date` is `CUSTOM_DATE` needs exactly one entry.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyRecurringCommit>, nil]
          optional :modify_recurring_commits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::ModifyRecurringCommit] }

          # @!attribute modify_recurring_credits
          #   Per-contract values for recurring credits defined on the package. Every template
          #   recurring credit whose `anchor_date` is `CUSTOM_DATE` needs exactly one entry.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyRecurringCredit>, nil]
          optional :modify_recurring_credits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::ModifyRecurringCredit] }

          # @!attribute modify_subscriptions
          #   Per-subscription overrides for the subscriptions defined on the package
          #   template. Each entry targets one template subscription and sets its starting
          #   quantity or seats.
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifySubscription>, nil]
          optional :modify_subscriptions,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::ModifySubscription] }

          # @!attribute modify_usage_statement_schedule
          #   Per-contract adjustments to the usage statement schedule defined on the package.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyUsageStatementSchedule, nil]
          optional :modify_usage_statement_schedule,
                   -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::ModifyUsageStatementSchedule }

          # @!attribute set_billing_provider_configuration
          #   Billing provider configuration for the contract, replacing the package's billing
          #   provider. Provide either an ID or the provider and delivery method, as for
          #   create_contract's billing_provider_configuration. Set
          #   billing_provider_configuration_id to null to create the contract with no billing
          #   provider.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration, nil]
          optional :set_billing_provider_configuration,
                   -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration }

          # @!attribute set_prepaid_balance_threshold_configuration
          #   Prepaid balance (credit balance recharge) threshold configuration for the
          #   contract, using set (create-or-replace) semantics: supply the complete
          #   configuration and it replaces the package's baseline in full. Same shape as
          #   create_contract's prepaid_balance_threshold_configuration.
          #
          #   @return [MetronomeSDK::Models::PrepaidBalanceThresholdConfiguration, nil]
          optional :set_prepaid_balance_threshold_configuration,
                   -> { MetronomeSDK::PrepaidBalanceThresholdConfiguration }

          # @!attribute set_spend_threshold_configuration
          #   Spend threshold configuration for the contract, using set (create-or-replace)
          #   semantics: supply the complete configuration and it replaces the package's
          #   baseline in full. Same shape as create_contract's spend_threshold_configuration.
          #
          #   @return [MetronomeSDK::Models::SpendThresholdConfiguration, nil]
          optional :set_spend_threshold_configuration, -> { MetronomeSDK::SpendThresholdConfiguration }

          # @!method initialize(add_commits: nil, add_credits: nil, add_overrides: nil, add_recurring_commits: nil, add_recurring_credits: nil, add_scheduled_charges: nil, add_spend_trackers: nil, add_subscriptions: nil, modify_recurring_commits: nil, modify_recurring_credits: nil, modify_subscriptions: nil, modify_usage_statement_schedule: nil, set_billing_provider_configuration: nil, set_prepaid_balance_threshold_configuration: nil, set_spend_threshold_configuration: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations} for more
          #   details.
          #
          #   Adjustments applied on top of the package's baseline configuration when
          #   provisioning the contract.
          #
          #   @param add_commits [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit>] Commits added to the contract on top of the package's baseline configuration. Sa
          #
          #   @param add_credits [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit>] Credits added to the contract on top of the package's baseline configuration. Sa
          #
          #   @param add_overrides [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride>] Rate overrides layered onto the contract on top of the package's baseline config
          #
          #   @param add_recurring_commits [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit>] Recurring commits added to the contract on top of the package's baseline configu
          #
          #   @param add_recurring_credits [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit>] Recurring credits added to the contract on top of the package's baseline configu
          #
          #   @param add_scheduled_charges [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge>] Scheduled charges added to the contract on top of the package's baseline configu
          #
          #   @param add_spend_trackers [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker>] Spend trackers added to the contract on top of the package's baseline configurat
          #
          #   @param add_subscriptions [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription>] New subscriptions added to the contract on top of the package's baseline configu
          #
          #   @param modify_recurring_commits [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyRecurringCommit>] Per-contract values for recurring commits defined on the package. Every template
          #
          #   @param modify_recurring_credits [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyRecurringCredit>] Per-contract values for recurring credits defined on the package. Every template
          #
          #   @param modify_subscriptions [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifySubscription>] Per-subscription overrides for the subscriptions defined on the package template
          #
          #   @param modify_usage_statement_schedule [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyUsageStatementSchedule] Per-contract adjustments to the usage statement schedule defined on the package.
          #
          #   @param set_billing_provider_configuration [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration] Billing provider configuration for the contract, replacing the package's billing
          #
          #   @param set_prepaid_balance_threshold_configuration [MetronomeSDK::Models::PrepaidBalanceThresholdConfiguration] Prepaid balance (credit balance recharge) threshold configuration for the contra
          #
          #   @param set_spend_threshold_configuration [MetronomeSDK::Models::SpendThresholdConfiguration] Spend threshold configuration for the contract, using set (create-or-replace) se

          class AddCommit < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute product_id
            #
            #   @return [String]
            required :product_id, String

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::Type]
            required :type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::Type }

            # @!attribute access_schedule
            #   Required: Schedule for distributing the commit to the customer. For "POSTPAID"
            #   commits only one schedule item is allowed. Spend access must match the invoice
            #   total; quantity access specifies the committed quantity units.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule, nil]
            optional :access_schedule,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule }

            # @!attribute amount
            #   (DEPRECATED) Use access_schedule and invoice_schedule instead.
            #
            #   @return [Float, nil]
            optional :amount, Float

            # @!attribute applicable_product_ids
            #   Which products the commit applies to. If applicable_product_ids,
            #   applicable_product_tags or specifiers are not provided, the commit applies to
            #   all products.
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute applicable_product_tags
            #   Which tags the commit applies to. If applicable_product_ids,
            #   applicable_product_tags or specifiers are not provided, the commit applies to
            #   all products.
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute description
            #   Used only in UI/API. It is not exposed to end customers.
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute hierarchy_configuration
            #   Optional configuration for commit hierarchy access control
            #
            #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
            optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

            # @!attribute invoice_schedule
            #   Required for "POSTPAID" commits: one true-up invoice date at or after access
            #   ends. Spend totals must match access; quantity commits require
            #   quantity_to_fiat_conversion_rate and an explicit fiat invoice total equal to
            #   access quantity times the conversion rate. Optional for "PREPAID" commits: if
            #   not provided, this will be a "complimentary" commit with no invoice.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule, nil]
            optional :invoice_schedule,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule }

            # @!attribute name
            #   displayed on invoices
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute netsuite_sales_order_id
            #   This field's availability is dependent on your client's configuration.
            #
            #   @return [String, nil]
            optional :netsuite_sales_order_id, String

            # @!attribute priority
            #   If multiple commits are applicable, the one with the lower priority will apply
            #   first. Defaults to 100 if not specified. To consume credits and commits in
            #   earliest-expiration-first order, see
            #   [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
            #
            #   @return [Float, nil]
            optional :priority, Float

            # @!attribute rate_type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::RateType, nil]
            optional :rate_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::RateType }

            # @!attribute rollover_fraction
            #   Fraction of unused segments that will be rolled over. Must be between 0 and 1.
            #   Quantity postpaid commits do not support rollover; omit this field or set it
            #   to 0.
            #
            #   @return [Float, nil]
            optional :rollover_fraction, Float

            # @!attribute specifiers
            #   List of filters that determine what kind of customer usage draws down a commit
            #   or credit. A customer's usage needs to meet the condition of at least one of the
            #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
            #   be used together with `applicable_product_ids` or `applicable_product_tags`.
            #
            #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
            optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

            # @!attribute spend_tracker_attributes
            #   Optional attributes for spend tracker integration. Immutable after creation.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::SpendTrackerAttributes, nil]
            optional :spend_tracker_attributes,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::SpendTrackerAttributes }

            # @!attribute temporary_id
            #   A temporary ID for the commit that can be used to reference the commit for
            #   commit specific overrides.
            #
            #   @return [String, nil]
            optional :temporary_id, String

            # @!method initialize(product_id:, type:, access_schedule: nil, amount: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, invoice_schedule: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, rate_type: nil, rollover_fraction: nil, specifiers: nil, spend_tracker_attributes: nil, temporary_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit}
            #   for more details.
            #
            #   @param product_id [String]
            #
            #   @param type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::Type]
            #
            #   @param access_schedule [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule] Required: Schedule for distributing the commit to the customer. For "POSTPAID" c
            #
            #   @param amount [Float] (DEPRECATED) Use access_schedule and invoice_schedule instead.
            #
            #   @param applicable_product_ids [Array<String>] Which products the commit applies to. If applicable_product_ids, applicable_prod
            #
            #   @param applicable_product_tags [Array<String>] Which tags the commit applies to. If applicable*product_ids, applicable_product*
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String] Used only in UI/API. It is not exposed to end customers.
            #
            #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for commit hierarchy access control
            #
            #   @param invoice_schedule [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule] Required for "POSTPAID" commits: one true-up invoice date at or after access end
            #
            #   @param name [String] displayed on invoices
            #
            #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
            #
            #   @param priority [Float] If multiple commits are applicable, the one with the lower priority will apply f
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::RateType]
            #
            #   @param rollover_fraction [Float] Fraction of unused segments that will be rolled over. Must be between 0 and 1. Q
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
            #
            #   @param spend_tracker_attributes [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::SpendTrackerAttributes] Optional attributes for spend tracker integration. Immutable after creation.
            #
            #   @param temporary_id [String] A temporary ID for the commit that can be used to reference the commit for commi

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID = :PREPAID
              POSTPAID = :POSTPAID

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit#access_schedule
            class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute schedule_items
              #
              #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule::ScheduleItem>]
              required :schedule_items,
                       -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule::ScheduleItem] }

              # @!attribute access_type
              #   Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
              #   usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
              #   omitted.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule::AccessType, nil]
              optional :access_type,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule::AccessType }

              # @!attribute credit_type_id
              #   Defaults to USD (cents) if not passed
              #
              #   @return [String, nil]
              optional :credit_type_id, String

              # @!method initialize(schedule_items:, access_type: nil, credit_type_id: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule}
              #   for more details.
              #
              #   Required: Schedule for distributing the commit to the customer. For "POSTPAID"
              #   commits only one schedule item is allowed. Spend access must match the invoice
              #   total; quantity access specifies the committed quantity units.
              #
              #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule::ScheduleItem>]
              #
              #   @param access_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule::AccessType] Determines how the balance is drawn down. `SPEND` deducts the dollar cost of usa
              #
              #   @param credit_type_id [String] Defaults to USD (cents) if not passed

              class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute amount
                #
                #   @return [Float]
                required :amount, Float

                # @!attribute ending_before
                #   RFC 3339 timestamp (exclusive)
                #
                #   @return [Time]
                required :ending_before, Time

                # @!attribute starting_at
                #   RFC 3339 timestamp (inclusive)
                #
                #   @return [Time]
                required :starting_at, Time

                # @!method initialize(amount:, ending_before:, starting_at:)
                #   @param amount [Float]
                #
                #   @param ending_before [Time] RFC 3339 timestamp (exclusive)
                #
                #   @param starting_at [Time] RFC 3339 timestamp (inclusive)
              end

              # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
              # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
              # omitted.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::AccessSchedule#access_type
              module AccessType
                extend MetronomeSDK::Internal::Type::Enum

                SPEND = :SPEND
                QUANTITY = :QUANTITY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit#invoice_schedule
            class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute credit_type_id
              #   Defaults to USD (cents) if not passed.
              #
              #   @return [String, nil]
              optional :credit_type_id, String

              # @!attribute do_not_invoice
              #   This field is only applicable to commit invoice schedules. If true, this
              #   schedule will not generate an invoice.
              #
              #   @return [Boolean, nil]
              optional :do_not_invoice, MetronomeSDK::Internal::Type::Boolean

              # @!attribute quantity_to_fiat_conversion_rate
              #   Positive conversion rate from unused quantity units to the invoice currency.
              #   Must be greater than zero; zero-rate postpaid settlement is not supported.
              #   Required when adding quantity postpaid commits. Specify invoice amount or both
              #   unit_price and quantity; the invoice total must equal access quantity times this
              #   rate.
              #
              #   @return [Float, nil]
              optional :quantity_to_fiat_conversion_rate, Float

              # @!attribute recurring_schedule
              #   Enter the unit price and quantity for the charge or instead only send the
              #   amount. If amount is sent, the unit price is assumed to be the amount and
              #   quantity is inferred to be 1.
              #
              #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule, nil]
              optional :recurring_schedule,
                       -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule }

              # @!attribute schedule_items
              #   Either provide amount or provide both unit_price and quantity.
              #
              #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::ScheduleItem>, nil]
              optional :schedule_items,
                       -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::ScheduleItem] }

              # @!method initialize(credit_type_id: nil, do_not_invoice: nil, quantity_to_fiat_conversion_rate: nil, recurring_schedule: nil, schedule_items: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule}
              #   for more details.
              #
              #   Required for "POSTPAID" commits: one true-up invoice date at or after access
              #   ends. Spend totals must match access; quantity commits require
              #   quantity_to_fiat_conversion_rate and an explicit fiat invoice total equal to
              #   access quantity times the conversion rate. Optional for "PREPAID" commits: if
              #   not provided, this will be a "complimentary" commit with no invoice.
              #
              #   @param credit_type_id [String] Defaults to USD (cents) if not passed.
              #
              #   @param do_not_invoice [Boolean] This field is only applicable to commit invoice schedules. If true, this schedul
              #
              #   @param quantity_to_fiat_conversion_rate [Float] Positive conversion rate from unused quantity units to the invoice currency. Mus
              #
              #   @param recurring_schedule [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule] Enter the unit price and quantity for the charge or instead only send the amount
              #
              #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::ScheduleItem>] Either provide amount or provide both unit_price and quantity.

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule#recurring_schedule
              class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute amount_distribution
                #
                #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution]
                required :amount_distribution,
                         enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution }

                # @!attribute ending_before
                #   RFC 3339 timestamp (exclusive).
                #
                #   @return [Time]
                required :ending_before, Time

                # @!attribute frequency
                #
                #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency]
                required :frequency,
                         enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency }

                # @!attribute starting_at
                #   RFC 3339 timestamp (inclusive).
                #
                #   @return [Time]
                required :starting_at, Time

                # @!attribute amount
                #   Amount for the charge. Can be provided instead of unit_price and quantity. If
                #   amount is sent, the unit_price is assumed to be the amount and quantity is
                #   inferred to be 1.
                #
                #   @return [Float, nil]
                optional :amount, Float

                # @!attribute quantity
                #   Quantity for the charge. Will be multiplied by unit_price to determine the
                #   amount and must be specified with unit_price. If specified amount cannot be
                #   provided.
                #
                #   @return [Float, nil]
                optional :quantity, Float

                # @!attribute unit_price
                #   Unit price for the charge. Will be multiplied by quantity to determine the
                #   amount and must be specified with quantity. If specified amount cannot be
                #   provided.
                #
                #   @return [Float, nil]
                optional :unit_price, Float

                # @!method initialize(amount_distribution:, ending_before:, frequency:, starting_at:, amount: nil, quantity: nil, unit_price: nil)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule}
                #   for more details.
                #
                #   Enter the unit price and quantity for the charge or instead only send the
                #   amount. If amount is sent, the unit price is assumed to be the amount and
                #   quantity is inferred to be 1.
                #
                #   @param amount_distribution [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution]
                #
                #   @param ending_before [Time] RFC 3339 timestamp (exclusive).
                #
                #   @param frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency]
                #
                #   @param starting_at [Time] RFC 3339 timestamp (inclusive).
                #
                #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
                #
                #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
                #
                #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun

                # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule#amount_distribution
                module AmountDistribution
                  extend MetronomeSDK::Internal::Type::Enum

                  DIVIDED = :DIVIDED
                  DIVIDED_ROUNDED = :DIVIDED_ROUNDED
                  EACH = :EACH

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::RecurringSchedule#frequency
                module Frequency
                  extend MetronomeSDK::Internal::Type::Enum

                  MONTHLY = :MONTHLY
                  QUARTERLY = :QUARTERLY
                  SEMI_ANNUAL = :SEMI_ANNUAL
                  ANNUAL = :ANNUAL

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute timestamp
                #   timestamp of the scheduled event
                #
                #   @return [Time]
                required :timestamp, Time

                # @!attribute amount
                #   Amount for the charge. Can be provided instead of unit_price and quantity. If
                #   amount is sent, the unit_price is assumed to be the amount and quantity is
                #   inferred to be 1.
                #
                #   @return [Float, nil]
                optional :amount, Float

                # @!attribute quantity
                #   Quantity for the charge. Will be multiplied by unit_price to determine the
                #   amount and must be specified with unit_price. If specified amount cannot be
                #   provided.
                #
                #   @return [Float, nil]
                optional :quantity, Float

                # @!attribute unit_price
                #   Unit price for the charge. Will be multiplied by quantity to determine the
                #   amount and must be specified with quantity. If specified amount cannot be
                #   provided.
                #
                #   @return [Float, nil]
                optional :unit_price, Float

                # @!method initialize(timestamp:, amount: nil, quantity: nil, unit_price: nil)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::InvoiceSchedule::ScheduleItem}
                #   for more details.
                #
                #   @param timestamp [Time] timestamp of the scheduled event
                #
                #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
                #
                #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
                #
                #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit#spend_tracker_attributes
            class SpendTrackerAttributes < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute counts_as_discounted
              #   If true, this commit will be included in spend trackers with discounted set to
              #   DISCOUNTED_ONLY
              #
              #   @return [Boolean]
              required :counts_as_discounted, MetronomeSDK::Internal::Type::Boolean

              # @!method initialize(counts_as_discounted:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCommit::SpendTrackerAttributes}
              #   for more details.
              #
              #   Optional attributes for spend tracker integration. Immutable after creation.
              #
              #   @param counts_as_discounted [Boolean] If true, this commit will be included in spend trackers with discounted set to D
            end
          end

          class AddCredit < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access_schedule
            #   Schedule for distributing the credit to the customer.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule]
            required :access_schedule,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule }

            # @!attribute product_id
            #
            #   @return [String]
            required :product_id, String

            # @!attribute applicable_product_ids
            #   Which products the credit applies to. If both applicable_product_ids and
            #   applicable_product_tags are not provided, the credit applies to all products.
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute applicable_product_tags
            #   Which tags the credit applies to. If both applicable_product_ids and
            #   applicable_product_tags are not provided, the credit applies to all products.
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute description
            #   Used only in UI/API. It is not exposed to end customers.
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute hierarchy_configuration
            #   Optional configuration for credit hierarchy access control
            #
            #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
            optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

            # @!attribute name
            #   displayed on invoices
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute netsuite_sales_order_id
            #   This field's availability is dependent on your client's configuration.
            #
            #   @return [String, nil]
            optional :netsuite_sales_order_id, String

            # @!attribute priority
            #   If multiple credits are applicable, the one with the lower priority will apply
            #   first. Defaults to 100 if not specified. To consume credits and commits in
            #   earliest-expiration-first order, see
            #   [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
            #
            #   @return [Float, nil]
            optional :priority, Float

            # @!attribute rate_type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::RateType, nil]
            optional :rate_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCredit::RateType }

            # @!attribute rollover_fraction
            #   Fraction of unused segments that will be rolled over. Must be between 0 and 1.
            #
            #   @return [Float, nil]
            optional :rollover_fraction, Float

            # @!attribute specifiers
            #   List of filters that determine what kind of customer usage draws down a commit
            #   or credit. A customer's usage needs to meet the condition of at least one of the
            #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
            #   be used together with `applicable_product_ids` or `applicable_product_tags`.
            #
            #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
            optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

            # @!method initialize(access_schedule:, product_id:, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, rate_type: nil, rollover_fraction: nil, specifiers: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit}
            #   for more details.
            #
            #   @param access_schedule [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule] Schedule for distributing the credit to the customer.
            #
            #   @param product_id [String]
            #
            #   @param applicable_product_ids [Array<String>] Which products the credit applies to. If both applicable_product_ids and applica
            #
            #   @param applicable_product_tags [Array<String>] Which tags the credit applies to. If both applicable*product_ids and applicable*
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String] Used only in UI/API. It is not exposed to end customers.
            #
            #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for credit hierarchy access control
            #
            #   @param name [String] displayed on invoices
            #
            #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
            #
            #   @param priority [Float] If multiple credits are applicable, the one with the lower priority will apply f
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::RateType]
            #
            #   @param rollover_fraction [Float] Fraction of unused segments that will be rolled over. Must be between 0 and 1.
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit#access_schedule
            class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute schedule_items
              #
              #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule::ScheduleItem>]
              required :schedule_items,
                       -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule::ScheduleItem] }

              # @!attribute access_type
              #   Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
              #   usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
              #   omitted.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule::AccessType, nil]
              optional :access_type,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule::AccessType }

              # @!attribute credit_type_id
              #   Defaults to USD (cents) if not passed
              #
              #   @return [String, nil]
              optional :credit_type_id, String

              # @!method initialize(schedule_items:, access_type: nil, credit_type_id: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule}
              #   for more details.
              #
              #   Schedule for distributing the credit to the customer.
              #
              #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule::ScheduleItem>]
              #
              #   @param access_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule::AccessType] Determines how the balance is drawn down. `SPEND` deducts the dollar cost of usa
              #
              #   @param credit_type_id [String] Defaults to USD (cents) if not passed

              class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute amount
                #
                #   @return [Float]
                required :amount, Float

                # @!attribute ending_before
                #   RFC 3339 timestamp (exclusive)
                #
                #   @return [Time]
                required :ending_before, Time

                # @!attribute starting_at
                #   RFC 3339 timestamp (inclusive)
                #
                #   @return [Time]
                required :starting_at, Time

                # @!method initialize(amount:, ending_before:, starting_at:)
                #   @param amount [Float]
                #
                #   @param ending_before [Time] RFC 3339 timestamp (exclusive)
                #
                #   @param starting_at [Time] RFC 3339 timestamp (inclusive)
              end

              # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
              # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
              # omitted.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit::AccessSchedule#access_type
              module AccessType
                extend MetronomeSDK::Internal::Type::Enum

                SPEND = :SPEND
                QUANTITY = :QUANTITY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddCredit#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class AddOverride < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute starting_at
            #   RFC 3339 timestamp indicating when the override will start applying (inclusive)
            #
            #   @return [Time]
            required :starting_at, Time

            # @!attribute applicable_product_tags
            #   tags identifying products whose rates are being overridden. Cannot be used in
            #   conjunction with override_specifiers.
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute ending_before
            #   RFC 3339 timestamp indicating when the override will stop applying (exclusive)
            #
            #   @return [Time, nil]
            optional :ending_before, Time

            # @!attribute entitled
            #
            #   @return [Boolean, nil]
            optional :entitled, MetronomeSDK::Internal::Type::Boolean

            # @!attribute is_commit_specific
            #   Indicates whether the override should only apply to commits. Defaults to
            #   `false`. If `true` you can specify relevant commits in `override_specifiers` by
            #   passing `commit_ids`, `recurring_commit_ids`, or `any_commit_or_credit_ids`. If
            #   you do not specify any of these fields, the override will apply when consuming
            #   any prepaid commit, postpaid commit, or credit
            #
            #   @return [Boolean, nil]
            optional :is_commit_specific, MetronomeSDK::Internal::Type::Boolean

            # @!attribute multiplier
            #   Required for MULTIPLIER type. Must be >=0.
            #
            #   @return [Float, nil]
            optional :multiplier, Float

            # @!attribute override_specifiers
            #   Cannot be used in conjunction with product_id or applicable_product_tags. If
            #   provided, the override will apply to all products with the specified specifiers.
            #
            #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverrideSpecifier>, nil]
            optional :override_specifiers,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverrideSpecifier] }

            # @!attribute overwrite_rate
            #   Required for OVERWRITE type.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverwriteRate, nil]
            optional :overwrite_rate,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverwriteRate }

            # @!attribute priority
            #   Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
            #   Under EXPLICIT prioritization, overwrites are prioritized first, and then tiered
            #   and multiplier overrides are prioritized by their priority value (lowest first).
            #   Must be > 0.
            #
            #   @return [Float, nil]
            optional :priority, Float

            # @!attribute product_id
            #   ID of the product whose rate is being overridden. Cannot be used in conjunction
            #   with override_specifiers.
            #
            #   @return [String, nil]
            optional :product_id, String

            # @!attribute target
            #   Indicates whether the override applies to commit rates or list rates. Can only
            #   be used for overrides that have `is_commit_specific` set to `true`. Defaults to
            #   `"LIST_RATE"`.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::Target, nil]
            optional :target,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddOverride::Target }

            # @!attribute tiers
            #   Required for TIERED type. Must have at least one tier.
            #
            #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::Tier>, nil]
            optional :tiers,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddOverride::Tier] }

            # @!attribute type
            #   Overwrites are prioritized over multipliers and tiered overrides.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::Type, nil]
            optional :type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddOverride::Type }

            # @!method initialize(starting_at:, applicable_product_tags: nil, ending_before: nil, entitled: nil, is_commit_specific: nil, multiplier: nil, override_specifiers: nil, overwrite_rate: nil, priority: nil, product_id: nil, target: nil, tiers: nil, type: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride}
            #   for more details.
            #
            #   @param starting_at [Time] RFC 3339 timestamp indicating when the override will start applying (inclusive)
            #
            #   @param applicable_product_tags [Array<String>] tags identifying products whose rates are being overridden. Cannot be used in co
            #
            #   @param ending_before [Time] RFC 3339 timestamp indicating when the override will stop applying (exclusive)
            #
            #   @param entitled [Boolean]
            #
            #   @param is_commit_specific [Boolean] Indicates whether the override should only apply to commits. Defaults to `false`
            #
            #   @param multiplier [Float] Required for MULTIPLIER type. Must be >=0.
            #
            #   @param override_specifiers [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverrideSpecifier>] Cannot be used in conjunction with product_id or applicable_product_tags. If pro
            #
            #   @param overwrite_rate [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverwriteRate] Required for OVERWRITE type.
            #
            #   @param priority [Float] Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
            #
            #   @param product_id [String] ID of the product whose rate is being overridden. Cannot be used in conjunction
            #
            #   @param target [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::Target] Indicates whether the override applies to commit rates or list rates. Can only b
            #
            #   @param tiers [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::Tier>] Required for TIERED type. Must have at least one tier.
            #
            #   @param type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::Type] Overwrites are prioritized over multipliers and tiered overrides.

            class OverrideSpecifier < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute any_commit_or_credit_ids
              #   Can only be used for commit specific overrides. Must be used in conjunction with
              #   one of `product_id`, `product_tags`, `pricing_group_values`, or
              #   `presentation_group_values`. Must be used instead of both `commit_ids` and
              #   `recurring_commit_ids` If provided, the override will apply to any specified
              #   commit, credit, recurring commit or recurring credit IDs.
              #
              #   @return [Array<String>, nil]
              optional :any_commit_or_credit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute billing_frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverrideSpecifier::BillingFrequency, nil]
              optional :billing_frequency,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverrideSpecifier::BillingFrequency }

              # @!attribute commit_ids
              #   Can only be used for commit specific overrides. Must be used in conjunction with
              #   one of `product_id`, `product_tags`, `pricing_group_values`, or
              #   `presentation_group_values`. If provided, the override will only apply to the
              #   specified commits. If not provided, the override will apply to all commits.
              #
              #   @return [Array<String>, nil]
              optional :commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute presentation_group_values
              #   A map of group names to values. The override will only apply to line items with
              #   the specified presentation group values.
              #
              #   @return [Hash{Symbol=>String}, nil]
              optional :presentation_group_values, MetronomeSDK::Internal::Type::HashOf[String]

              # @!attribute pricing_group_values
              #   A map of pricing group names to values. The override will only apply to products
              #   with the specified pricing group values.
              #
              #   @return [Hash{Symbol=>String}, nil]
              optional :pricing_group_values, MetronomeSDK::Internal::Type::HashOf[String]

              # @!attribute product_id
              #   If provided, the override will only apply to the product with the specified ID.
              #
              #   @return [String, nil]
              optional :product_id, String

              # @!attribute product_tags
              #   If provided, the override will only apply to products with all the specified
              #   tags.
              #
              #   @return [Array<String>, nil]
              optional :product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute recurring_commit_ids
              #   Can only be used for commit specific overrides. Must be used in conjunction with
              #   one of `product_id`, `product_tags`, `pricing_group_values`, or
              #   `presentation_group_values`. If provided, the override will only apply to
              #   commits created by the specified recurring commit ids.
              #
              #   @return [Array<String>, nil]
              optional :recurring_commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute template_any_commit_or_credit_ids
              #   Can only be used for commit specific overrides. Commits, credits, recurring
              #   commits, or recurring credits defined on the package, by the `id` of each
              #   template returned by getPackage. Each is resolved to the term the package
              #   creates on this contract and applied like `any_commit_or_credit_ids`. Cannot be
              #   combined with `commit_ids`, `template_commit_ids`, `recurring_commit_ids`, or
              #   `template_recurring_commit_ids`.
              #
              #   @return [Array<String>, nil]
              optional :template_any_commit_or_credit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute template_commit_ids
              #   Can only be used for commit specific overrides. Commits defined on the package,
              #   by the `id` of each commit template returned by getPackage. Each is resolved to
              #   the commit the package creates on this contract and applied like `commit_ids`;
              #   credits must use `template_any_commit_or_credit_ids`.
              #
              #   @return [Array<String>, nil]
              optional :template_commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute template_recurring_commit_ids
              #   Can only be used for commit specific overrides. Recurring commits defined on the
              #   package, by the `id` of each recurring commit template returned by getPackage.
              #   Each is resolved to the recurring commit the package creates on this contract
              #   and applied like `recurring_commit_ids`; recurring credits must use
              #   `template_any_commit_or_credit_ids`.
              #
              #   @return [Array<String>, nil]
              optional :template_recurring_commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!method initialize(any_commit_or_credit_ids: nil, billing_frequency: nil, commit_ids: nil, presentation_group_values: nil, pricing_group_values: nil, product_id: nil, product_tags: nil, recurring_commit_ids: nil, template_any_commit_or_credit_ids: nil, template_commit_ids: nil, template_recurring_commit_ids: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverrideSpecifier}
              #   for more details.
              #
              #   @param any_commit_or_credit_ids [Array<String>] Can only be used for commit specific overrides. Must be used in conjunction with
              #
              #   @param billing_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverrideSpecifier::BillingFrequency]
              #
              #   @param commit_ids [Array<String>] Can only be used for commit specific overrides. Must be used in conjunction with
              #
              #   @param presentation_group_values [Hash{Symbol=>String}] A map of group names to values. The override will only apply to line items with
              #
              #   @param pricing_group_values [Hash{Symbol=>String}] A map of pricing group names to values. The override will only apply to products
              #
              #   @param product_id [String] If provided, the override will only apply to the product with the specified ID.
              #
              #   @param product_tags [Array<String>] If provided, the override will only apply to products with all the specified tag
              #
              #   @param recurring_commit_ids [Array<String>] Can only be used for commit specific overrides. Must be used in conjunction with
              #
              #   @param template_any_commit_or_credit_ids [Array<String>] Can only be used for commit specific overrides. Commits, credits, recurring comm
              #
              #   @param template_commit_ids [Array<String>] Can only be used for commit specific overrides. Commits defined on the package,
              #
              #   @param template_recurring_commit_ids [Array<String>] Can only be used for commit specific overrides. Recurring commits defined on the

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverrideSpecifier#billing_frequency
              module BillingFrequency
                extend MetronomeSDK::Internal::Type::Enum

                MONTHLY = :MONTHLY
                QUARTERLY = :QUARTERLY
                SEMI_ANNUAL = :SEMI_ANNUAL
                ANNUAL = :ANNUAL
                WEEKLY = :WEEKLY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride#overwrite_rate
            class OverwriteRate < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute rate_type
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverwriteRate::RateType]
              required :rate_type,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverwriteRate::RateType }

              # @!attribute credit_type_id
              #
              #   @return [String, nil]
              optional :credit_type_id, String

              # @!attribute custom_rate
              #   Only set for CUSTOM rate_type. This field is interpreted by custom rate
              #   processors.
              #
              #   @return [Hash{Symbol=>Object}, nil]
              optional :custom_rate, MetronomeSDK::Internal::Type::HashOf[MetronomeSDK::Internal::Type::Unknown]

              # @!attribute is_prorated
              #   Default proration configuration. Only valid for SUBSCRIPTION rate_type. Must be
              #   set to true.
              #
              #   @return [Boolean, nil]
              optional :is_prorated, MetronomeSDK::Internal::Type::Boolean

              # @!attribute price
              #   Default price. For FLAT rate_type, this must be >=0. For PERCENTAGE rate_type,
              #   this is a decimal fraction, e.g. use 0.1 for 10%; this must be >=0 and <=1.
              #
              #   @return [Float, nil]
              optional :price, Float

              # @!attribute quantity
              #   Default quantity. For SUBSCRIPTION rate_type, this must be >=0.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute tiers
              #   Only set for TIERED rate_type.
              #
              #   @return [Array<MetronomeSDK::Models::Tier>, nil]
              optional :tiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Tier] }

              # @!method initialize(rate_type:, credit_type_id: nil, custom_rate: nil, is_prorated: nil, price: nil, quantity: nil, tiers: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverwriteRate}
              #   for more details.
              #
              #   Required for OVERWRITE type.
              #
              #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverwriteRate::RateType]
              #
              #   @param credit_type_id [String]
              #
              #   @param custom_rate [Hash{Symbol=>Object}] Only set for CUSTOM rate_type. This field is interpreted by custom rate processo
              #
              #   @param is_prorated [Boolean] Default proration configuration. Only valid for SUBSCRIPTION rate_type. Must be
              #
              #   @param price [Float] Default price. For FLAT rate_type, this must be >=0. For PERCENTAGE rate_type, t
              #
              #   @param quantity [Float] Default quantity. For SUBSCRIPTION rate_type, this must be >=0.
              #
              #   @param tiers [Array<MetronomeSDK::Models::Tier>] Only set for TIERED rate_type.

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride::OverwriteRate#rate_type
              module RateType
                extend MetronomeSDK::Internal::Type::Enum

                FLAT = :FLAT
                PERCENTAGE = :PERCENTAGE
                SUBSCRIPTION = :SUBSCRIPTION
                TIERED = :TIERED
                TIERED_PERCENTAGE = :TIERED_PERCENTAGE
                CUSTOM = :CUSTOM

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # Indicates whether the override applies to commit rates or list rates. Can only
            # be used for overrides that have `is_commit_specific` set to `true`. Defaults to
            # `"LIST_RATE"`.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride#target
            module Target
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            class Tier < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute multiplier
              #
              #   @return [Float]
              required :multiplier, Float

              # @!attribute size
              #
              #   @return [Float, nil]
              optional :size, Float

              # @!method initialize(multiplier:, size: nil)
              #   @param multiplier [Float]
              #   @param size [Float]
            end

            # Overwrites are prioritized over multipliers and tiered overrides.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddOverride#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              OVERWRITE = :OVERWRITE
              MULTIPLIER = :MULTIPLIER
              TIERED = :TIERED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class AddRecurringCommit < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access_amount
            #   The amount of commit to grant.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::AccessAmount]
            required :access_amount,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::AccessAmount }

            # @!attribute commit_duration
            #   Defines the length of the access schedule for each created commit/credit. The
            #   value represents the number of units. Unit defaults to "PERIODS", where the
            #   length of a period is determined by the recurrence_frequency.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::CommitDuration]
            required :commit_duration,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::CommitDuration }

            # @!attribute priority
            #   Will be passed down to the individual commits
            #
            #   @return [Float]
            required :priority, Float

            # @!attribute product_id
            #
            #   @return [String]
            required :product_id, String

            # @!attribute starting_at
            #   determines the start time for the first commit
            #
            #   @return [Time]
            required :starting_at, Time

            # @!attribute anchor_date
            #   The date this recurring commit's or credit's periods are anchored to. Must be on
            #   or before `starting_at`. If omitted, periods are anchored to `starting_at` when
            #   `recurrence_frequency` is set, and to the contract's usage statement billing
            #   anchor otherwise.
            #
            #   @return [Time, nil]
            optional :anchor_date, Time

            # @!attribute applicable_product_ids
            #   Will be passed down to the individual commits
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute applicable_product_tags
            #   Will be passed down to the individual commits
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute description
            #   Will be passed down to the individual commits
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute ending_before
            #   Determines when the contract will stop creating recurring commits. optional
            #
            #   @return [Time, nil]
            optional :ending_before, Time

            # @!attribute hierarchy_configuration
            #   Optional configuration for recurring commit/credit hierarchy access control
            #
            #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
            optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

            # @!attribute invoice_amount
            #   The amount the customer should be billed for the commit. Not required.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::InvoiceAmount, nil]
            optional :invoice_amount,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::InvoiceAmount }

            # @!attribute name
            #   displayed on invoices. will be passed through to the individual commits
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute netsuite_sales_order_id
            #   Will be passed down to the individual commits
            #
            #   @return [String, nil]
            optional :netsuite_sales_order_id, String

            # @!attribute proration
            #   Determines whether the first and last commit will be prorated. If not provided,
            #   the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::Proration, nil]
            optional :proration,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::Proration }

            # @!attribute proration_rounding
            #   Optional rounding configuration for prorated recurring commit amounts.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding, nil]
            optional :proration_rounding,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding }

            # @!attribute rate_type
            #   Whether the created commits will use the commit rate or list rate
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::RateType, nil]
            optional :rate_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::RateType }

            # @!attribute recurrence_frequency
            #   The frequency at which the recurring commits will be created. If not provided: -
            #   The commits will be created on the usage invoice frequency. If provided: - The
            #   period defined in the duration will correspond to this frequency. - Commits will
            #   be created aligned with the recurring commit's starting_at rather than the usage
            #   invoice dates. - Daily recurring commits have a limit of one per contract, and
            #   are unable to be created with seat-based subscriptions
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::RecurrenceFrequency, nil]
            optional :recurrence_frequency,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::RecurrenceFrequency }

            # @!attribute rollover_fraction
            #   Will be passed down to the individual commits. This controls how much of an
            #   individual unexpired commit will roll over upon contract transition. Must be
            #   between 0 and 1.
            #
            #   @return [Float, nil]
            optional :rollover_fraction, Float

            # @!attribute specifiers
            #   List of filters that determine what kind of customer usage draws down a commit
            #   or credit. A customer's usage needs to meet the condition of at least one of the
            #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
            #   be used together with `applicable_product_ids` or `applicable_product_tags`.
            #
            #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
            optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

            # @!attribute subscription_config
            #   Attach a subscription to the recurring commit/credit: a subscription added in
            #   the same customization (by its temporary_id) or a subscription defined on the
            #   package.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig, nil]
            optional :subscription_config,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig }

            # @!attribute temporary_id
            #   A temporary ID that can be used to reference the recurring commit for commit
            #   specific overrides.
            #
            #   @return [String, nil]
            optional :temporary_id, String

            # @!method initialize(access_amount:, commit_duration:, priority:, product_id:, starting_at:, anchor_date: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, ending_before: nil, hierarchy_configuration: nil, invoice_amount: nil, name: nil, netsuite_sales_order_id: nil, proration: nil, proration_rounding: nil, rate_type: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil, temporary_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit}
            #   for more details.
            #
            #   @param access_amount [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::AccessAmount] The amount of commit to grant.
            #
            #   @param commit_duration [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::CommitDuration] Defines the length of the access schedule for each created commit/credit. The va
            #
            #   @param priority [Float] Will be passed down to the individual commits
            #
            #   @param product_id [String]
            #
            #   @param starting_at [Time] determines the start time for the first commit
            #
            #   @param anchor_date [Time] The date this recurring commit's or credit's periods are anchored to. Must be on
            #
            #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
            #
            #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String] Will be passed down to the individual commits
            #
            #   @param ending_before [Time] Determines when the contract will stop creating recurring commits. optional
            #
            #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring commit/credit hierarchy access control
            #
            #   @param invoice_amount [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::InvoiceAmount] The amount the customer should be billed for the commit. Not required.
            #
            #   @param name [String] displayed on invoices. will be passed through to the individual commits
            #
            #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
            #
            #   @param proration [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::Proration] Determines whether the first and last commit will be prorated. If not provided,
            #
            #   @param proration_rounding [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding] Optional rounding configuration for prorated recurring commit amounts.
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::RateType] Whether the created commits will use the commit rate or list rate
            #
            #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
            #
            #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
            #
            #   @param subscription_config [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig] Attach a subscription to the recurring commit/credit: a subscription added in th
            #
            #   @param temporary_id [String] A temporary ID that can be used to reference the recurring commit for commit spe

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit#access_amount
            class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit_price
              #
              #   @return [Float]
              required :unit_price, Float

              # @!attribute access_type
              #   Indicates how the balance of child commits is drawn down. `SPEND` deducts the
              #   dollar cost of usage. `QUANTITY` deducts the number of units used.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::AccessAmount::AccessType, nil]
              optional :access_type,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::AccessAmount::AccessType }

              # @!attribute credit_type_id
              #   Defaults to USD (cents) if not passed
              #
              #   @return [String, nil]
              optional :credit_type_id, String

              # @!attribute quantity
              #   This field is required unless a subscription is attached via
              #   `subscription_config`.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!method initialize(unit_price:, access_type: nil, credit_type_id: nil, quantity: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::AccessAmount}
              #   for more details.
              #
              #   The amount of commit to grant.
              #
              #   @param unit_price [Float]
              #
              #   @param access_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
              #
              #   @param credit_type_id [String] Defaults to USD (cents) if not passed
              #
              #   @param quantity [Float] This field is required unless a subscription is attached via `subscription_confi

              # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
              # dollar cost of usage. `QUANTITY` deducts the number of units used.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::AccessAmount#access_type
              module AccessType
                extend MetronomeSDK::Internal::Type::Enum

                SPEND = :SPEND
                QUANTITY = :QUANTITY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit#commit_duration
            class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute value
              #
              #   @return [Float]
              required :value, Float

              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::CommitDuration::Unit, nil]
              optional :unit,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::CommitDuration::Unit }

              # @!method initialize(value:, unit: nil)
              #   Defines the length of the access schedule for each created commit/credit. The
              #   value represents the number of units. Unit defaults to "PERIODS", where the
              #   length of a period is determined by the recurrence_frequency.
              #
              #   @param value [Float]
              #   @param unit [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::CommitDuration::Unit]

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::CommitDuration#unit
              module Unit
                extend MetronomeSDK::Internal::Type::Enum

                PERIODS = :PERIODS

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit#invoice_amount
            class InvoiceAmount < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute credit_type_id
              #
              #   @return [String]
              required :credit_type_id, String

              # @!attribute quantity
              #
              #   @return [Float]
              required :quantity, Float

              # @!attribute unit_price
              #
              #   @return [Float]
              required :unit_price, Float

              # @!method initialize(credit_type_id:, quantity:, unit_price:)
              #   The amount the customer should be billed for the commit. Not required.
              #
              #   @param credit_type_id [String]
              #   @param quantity [Float]
              #   @param unit_price [Float]
            end

            # Determines whether the first and last commit will be prorated. If not provided,
            # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit#proration
            module Proration
              extend MetronomeSDK::Internal::Type::Enum

              NONE = :NONE
              FIRST = :FIRST
              LAST = :LAST
              FIRST_AND_LAST = :FIRST_AND_LAST

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit#proration_rounding
            class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute access
              #
              #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Access, nil]
              optional :access,
                       -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Access }

              # @!attribute invoice
              #
              #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Invoice, nil]
              optional :invoice,
                       -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Invoice }

              # @!method initialize(access: nil, invoice: nil)
              #   Optional rounding configuration for prorated recurring commit amounts.
              #
              #   @param access [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Access]
              #   @param invoice [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Invoice]

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding#access
              class Access < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute decimal_places
                #   Number of decimal places to round to. Applied directly to the stored monetary
                #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
                #   nearest 100 in the stored unit. For USD, this means rounding to the nearest
                #   dollar).
                #
                #   @return [Float]
                required :decimal_places, Float

                # @!attribute rounding_method
                #
                #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Access::RoundingMethod]
                required :rounding_method,
                         enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Access::RoundingMethod }

                # @!method initialize(decimal_places:, rounding_method:)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Access}
                #   for more details.
                #
                #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
                #
                #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Access::RoundingMethod]

                # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Access#rounding_method
                module RoundingMethod
                  extend MetronomeSDK::Internal::Type::Enum

                  HALF_UP = :HALF_UP
                  FLOOR = :FLOOR
                  CEILING = :CEILING

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding#invoice
              class Invoice < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute decimal_places
                #   Number of decimal places to round to. Applied directly to the stored monetary
                #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
                #   nearest 100 in the stored unit. For USD, this means rounding to the nearest
                #   dollar).
                #
                #   @return [Float]
                required :decimal_places, Float

                # @!attribute rounding_method
                #
                #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod]
                required :rounding_method,
                         enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod }

                # @!method initialize(decimal_places:, rounding_method:)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Invoice}
                #   for more details.
                #
                #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
                #
                #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod]

                # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::ProrationRounding::Invoice#rounding_method
                module RoundingMethod
                  extend MetronomeSDK::Internal::Type::Enum

                  HALF_UP = :HALF_UP
                  FLOOR = :FLOOR
                  CEILING = :CEILING

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # Whether the created commits will use the commit rate or list rate
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The frequency at which the recurring commits will be created. If not provided: -
            # The commits will be created on the usage invoice frequency. If provided: - The
            # period defined in the duration will correspond to this frequency. - Commits will
            # be created aligned with the recurring commit's starting_at rather than the usage
            # invoice dates. - Daily recurring commits have a limit of one per contract, and
            # are unable to be created with seat-based subscriptions
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit#recurrence_frequency
            module RecurrenceFrequency
              extend MetronomeSDK::Internal::Type::Enum

              MONTHLY = :MONTHLY
              QUARTERLY = :QUARTERLY
              SEMI_ANNUAL = :SEMI_ANNUAL
              ANNUAL = :ANNUAL
              WEEKLY = :WEEKLY
              DAILY = :DAILY

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit#subscription_config
            class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute apply_seat_increase_config
              #
              #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig]
              required :apply_seat_increase_config,
                       -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig }

              # @!attribute access_policy
              #   Controls when a customer can access recurring commit or credit child balances
              #   when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
              #   each balance after payment for its billing period.
              #   `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
              #   payment.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::AccessPolicy, nil]
              optional :access_policy,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::AccessPolicy }

              # @!attribute allocation
              #   If set to POOLED, allocation added per seat is pooled across the account. If set
              #   to INDIVIDUAL, each seat in the subscription will have its own allocation.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::Allocation, nil]
              optional :allocation,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::Allocation }

              # @!attribute subscription_id
              #   The temporary_id of a subscription added in the same customization
              #   (add_subscriptions).
              #
              #   @return [String, nil]
              optional :subscription_id, String

              # @!attribute template_subscription_alias
              #   Human-readable alias of a subscription template on the package, as an
              #   alternative to template_subscription_id.
              #
              #   @return [String, nil]
              optional :template_subscription_alias, String

              # @!attribute template_subscription_id
              #   ID of a subscription template on the package. The recurring commit/credit is
              #   attached to the subscription the contract creates from it.
              #
              #   @return [String, nil]
              optional :template_subscription_id, String

              # @!method initialize(apply_seat_increase_config:, access_policy: nil, allocation: nil, subscription_id: nil, template_subscription_alias: nil, template_subscription_id: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig}
              #   for more details.
              #
              #   Attach a subscription to the recurring commit/credit: a subscription added in
              #   the same customization (by its temporary_id) or a subscription defined on the
              #   package.
              #
              #   @param apply_seat_increase_config [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig]
              #
              #   @param access_policy [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh
              #
              #   @param allocation [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig::Allocation] If set to POOLED, allocation added per seat is pooled across the account. If set
              #
              #   @param subscription_id [String] The temporary_id of a subscription added in the same customization (add_subscrip
              #
              #   @param template_subscription_alias [String] Human-readable alias of a subscription template on the package, as an alternativ
              #
              #   @param template_subscription_id [String] ID of a subscription template on the package. The recurring commit/credit is att

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig#apply_seat_increase_config
              class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute is_prorated
                #   Indicates whether a mid-period seat increase should be prorated.
                #
                #   @return [Boolean]
                required :is_prorated, MetronomeSDK::Internal::Type::Boolean

                # @!method initialize(is_prorated:)
                #   @param is_prorated [Boolean] Indicates whether a mid-period seat increase should be prorated.
              end

              # Controls when a customer can access recurring commit or credit child balances
              # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
              # each balance after payment for its billing period.
              # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
              # payment.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig#access_policy
              module AccessPolicy
                extend MetronomeSDK::Internal::Type::Enum

                BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
                INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # If set to POOLED, allocation added per seat is pooled across the account. If set
              # to INDIVIDUAL, each seat in the subscription will have its own allocation.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCommit::SubscriptionConfig#allocation
              module Allocation
                extend MetronomeSDK::Internal::Type::Enum

                INDIVIDUAL = :INDIVIDUAL
                POOLED = :POOLED

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end

          class AddRecurringCredit < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access_amount
            #   The amount of commit to grant.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::AccessAmount]
            required :access_amount,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::AccessAmount }

            # @!attribute commit_duration
            #   Defines the length of the access schedule for each created commit/credit. The
            #   value represents the number of units. Unit defaults to "PERIODS", where the
            #   length of a period is determined by the recurrence_frequency.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::CommitDuration]
            required :commit_duration,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::CommitDuration }

            # @!attribute priority
            #   Will be passed down to the individual commits
            #
            #   @return [Float]
            required :priority, Float

            # @!attribute product_id
            #
            #   @return [String]
            required :product_id, String

            # @!attribute starting_at
            #   determines the start time for the first commit
            #
            #   @return [Time]
            required :starting_at, Time

            # @!attribute anchor_date
            #   The date this recurring commit's or credit's periods are anchored to. Must be on
            #   or before `starting_at`. If omitted, periods are anchored to `starting_at` when
            #   `recurrence_frequency` is set, and to the contract's usage statement billing
            #   anchor otherwise.
            #
            #   @return [Time, nil]
            optional :anchor_date, Time

            # @!attribute applicable_product_ids
            #   Will be passed down to the individual commits
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute applicable_product_tags
            #   Will be passed down to the individual commits
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute description
            #   Will be passed down to the individual commits
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute ending_before
            #   Determines when the contract will stop creating recurring commits. optional
            #
            #   @return [Time, nil]
            optional :ending_before, Time

            # @!attribute hierarchy_configuration
            #   Optional configuration for recurring commit/credit hierarchy access control
            #
            #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
            optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

            # @!attribute name
            #   displayed on invoices. will be passed through to the individual commits
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute netsuite_sales_order_id
            #   Will be passed down to the individual commits
            #
            #   @return [String, nil]
            optional :netsuite_sales_order_id, String

            # @!attribute proration
            #   Determines whether the first and last commit will be prorated. If not provided,
            #   the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::Proration, nil]
            optional :proration,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::Proration }

            # @!attribute proration_rounding
            #   Optional rounding configuration for prorated recurring credit amounts.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding, nil]
            optional :proration_rounding,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding }

            # @!attribute rate_type
            #   Whether the created commits will use the commit rate or list rate
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::RateType, nil]
            optional :rate_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::RateType }

            # @!attribute recurrence_frequency
            #   The frequency at which the recurring commits will be created. If not provided: -
            #   The commits will be created on the usage invoice frequency. If provided: - The
            #   period defined in the duration will correspond to this frequency. - Commits will
            #   be created aligned with the recurring commit's starting_at rather than the usage
            #   invoice dates. - Daily recurring commits have a limit of one per contract, and
            #   are unable to be created with seat-based subscriptions
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::RecurrenceFrequency, nil]
            optional :recurrence_frequency,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::RecurrenceFrequency }

            # @!attribute rollover_fraction
            #   Will be passed down to the individual commits. This controls how much of an
            #   individual unexpired commit will roll over upon contract transition. Must be
            #   between 0 and 1.
            #
            #   @return [Float, nil]
            optional :rollover_fraction, Float

            # @!attribute specifiers
            #   List of filters that determine what kind of customer usage draws down a commit
            #   or credit. A customer's usage needs to meet the condition of at least one of the
            #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
            #   be used together with `applicable_product_ids` or `applicable_product_tags`.
            #
            #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
            optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

            # @!attribute subscription_config
            #   Attach a subscription to the recurring commit/credit: a subscription added in
            #   the same customization (by its temporary_id) or a subscription defined on the
            #   package.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig, nil]
            optional :subscription_config,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig }

            # @!attribute temporary_id
            #   A temporary ID that can be used to reference the recurring commit for commit
            #   specific overrides.
            #
            #   @return [String, nil]
            optional :temporary_id, String

            # @!method initialize(access_amount:, commit_duration:, priority:, product_id:, starting_at:, anchor_date: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, ending_before: nil, hierarchy_configuration: nil, name: nil, netsuite_sales_order_id: nil, proration: nil, proration_rounding: nil, rate_type: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil, temporary_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit}
            #   for more details.
            #
            #   @param access_amount [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::AccessAmount] The amount of commit to grant.
            #
            #   @param commit_duration [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::CommitDuration] Defines the length of the access schedule for each created commit/credit. The va
            #
            #   @param priority [Float] Will be passed down to the individual commits
            #
            #   @param product_id [String]
            #
            #   @param starting_at [Time] determines the start time for the first commit
            #
            #   @param anchor_date [Time] The date this recurring commit's or credit's periods are anchored to. Must be on
            #
            #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
            #
            #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String] Will be passed down to the individual commits
            #
            #   @param ending_before [Time] Determines when the contract will stop creating recurring commits. optional
            #
            #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring commit/credit hierarchy access control
            #
            #   @param name [String] displayed on invoices. will be passed through to the individual commits
            #
            #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
            #
            #   @param proration [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::Proration] Determines whether the first and last commit will be prorated. If not provided,
            #
            #   @param proration_rounding [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding] Optional rounding configuration for prorated recurring credit amounts.
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::RateType] Whether the created commits will use the commit rate or list rate
            #
            #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
            #
            #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
            #
            #   @param subscription_config [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig] Attach a subscription to the recurring commit/credit: a subscription added in th
            #
            #   @param temporary_id [String] A temporary ID that can be used to reference the recurring commit for commit spe

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit#access_amount
            class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit_price
              #
              #   @return [Float]
              required :unit_price, Float

              # @!attribute access_type
              #   Indicates how the balance of child commits is drawn down. `SPEND` deducts the
              #   dollar cost of usage. `QUANTITY` deducts the number of units used.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::AccessAmount::AccessType, nil]
              optional :access_type,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::AccessAmount::AccessType }

              # @!attribute credit_type_id
              #   Defaults to USD (cents) if not passed
              #
              #   @return [String, nil]
              optional :credit_type_id, String

              # @!attribute quantity
              #   This field is required unless a subscription is attached via
              #   `subscription_config`.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!method initialize(unit_price:, access_type: nil, credit_type_id: nil, quantity: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::AccessAmount}
              #   for more details.
              #
              #   The amount of commit to grant.
              #
              #   @param unit_price [Float]
              #
              #   @param access_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
              #
              #   @param credit_type_id [String] Defaults to USD (cents) if not passed
              #
              #   @param quantity [Float] This field is required unless a subscription is attached via `subscription_confi

              # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
              # dollar cost of usage. `QUANTITY` deducts the number of units used.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::AccessAmount#access_type
              module AccessType
                extend MetronomeSDK::Internal::Type::Enum

                SPEND = :SPEND
                QUANTITY = :QUANTITY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit#commit_duration
            class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute value
              #
              #   @return [Float]
              required :value, Float

              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::CommitDuration::Unit, nil]
              optional :unit,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::CommitDuration::Unit }

              # @!method initialize(value:, unit: nil)
              #   Defines the length of the access schedule for each created commit/credit. The
              #   value represents the number of units. Unit defaults to "PERIODS", where the
              #   length of a period is determined by the recurrence_frequency.
              #
              #   @param value [Float]
              #   @param unit [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::CommitDuration::Unit]

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::CommitDuration#unit
              module Unit
                extend MetronomeSDK::Internal::Type::Enum

                PERIODS = :PERIODS

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # Determines whether the first and last commit will be prorated. If not provided,
            # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit#proration
            module Proration
              extend MetronomeSDK::Internal::Type::Enum

              NONE = :NONE
              FIRST = :FIRST
              LAST = :LAST
              FIRST_AND_LAST = :FIRST_AND_LAST

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit#proration_rounding
            class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute access
              #
              #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding::Access, nil]
              optional :access,
                       -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding::Access }

              # @!method initialize(access: nil)
              #   Optional rounding configuration for prorated recurring credit amounts.
              #
              #   @param access [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding::Access]

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding#access
              class Access < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute decimal_places
                #   Number of decimal places to round to. Applied directly to the stored monetary
                #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
                #   nearest 100 in the stored unit. For USD, this means rounding to the nearest
                #   dollar).
                #
                #   @return [Float]
                required :decimal_places, Float

                # @!attribute rounding_method
                #
                #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding::Access::RoundingMethod]
                required :rounding_method,
                         enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding::Access::RoundingMethod }

                # @!method initialize(decimal_places:, rounding_method:)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding::Access}
                #   for more details.
                #
                #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
                #
                #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding::Access::RoundingMethod]

                # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::ProrationRounding::Access#rounding_method
                module RoundingMethod
                  extend MetronomeSDK::Internal::Type::Enum

                  HALF_UP = :HALF_UP
                  FLOOR = :FLOOR
                  CEILING = :CEILING

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # Whether the created commits will use the commit rate or list rate
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The frequency at which the recurring commits will be created. If not provided: -
            # The commits will be created on the usage invoice frequency. If provided: - The
            # period defined in the duration will correspond to this frequency. - Commits will
            # be created aligned with the recurring commit's starting_at rather than the usage
            # invoice dates. - Daily recurring commits have a limit of one per contract, and
            # are unable to be created with seat-based subscriptions
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit#recurrence_frequency
            module RecurrenceFrequency
              extend MetronomeSDK::Internal::Type::Enum

              MONTHLY = :MONTHLY
              QUARTERLY = :QUARTERLY
              SEMI_ANNUAL = :SEMI_ANNUAL
              ANNUAL = :ANNUAL
              WEEKLY = :WEEKLY
              DAILY = :DAILY

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit#subscription_config
            class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute apply_seat_increase_config
              #
              #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig]
              required :apply_seat_increase_config,
                       -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig }

              # @!attribute access_policy
              #   Controls when a customer can access recurring commit or credit child balances
              #   when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
              #   each balance after payment for its billing period.
              #   `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
              #   payment.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::AccessPolicy, nil]
              optional :access_policy,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::AccessPolicy }

              # @!attribute allocation
              #   If set to POOLED, allocation added per seat is pooled across the account. If set
              #   to INDIVIDUAL, each seat in the subscription will have its own allocation.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::Allocation, nil]
              optional :allocation,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::Allocation }

              # @!attribute subscription_id
              #   The temporary_id of a subscription added in the same customization
              #   (add_subscriptions).
              #
              #   @return [String, nil]
              optional :subscription_id, String

              # @!attribute template_subscription_alias
              #   Human-readable alias of a subscription template on the package, as an
              #   alternative to template_subscription_id.
              #
              #   @return [String, nil]
              optional :template_subscription_alias, String

              # @!attribute template_subscription_id
              #   ID of a subscription template on the package. The recurring commit/credit is
              #   attached to the subscription the contract creates from it.
              #
              #   @return [String, nil]
              optional :template_subscription_id, String

              # @!method initialize(apply_seat_increase_config:, access_policy: nil, allocation: nil, subscription_id: nil, template_subscription_alias: nil, template_subscription_id: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig}
              #   for more details.
              #
              #   Attach a subscription to the recurring commit/credit: a subscription added in
              #   the same customization (by its temporary_id) or a subscription defined on the
              #   package.
              #
              #   @param apply_seat_increase_config [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig]
              #
              #   @param access_policy [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh
              #
              #   @param allocation [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig::Allocation] If set to POOLED, allocation added per seat is pooled across the account. If set
              #
              #   @param subscription_id [String] The temporary_id of a subscription added in the same customization (add_subscrip
              #
              #   @param template_subscription_alias [String] Human-readable alias of a subscription template on the package, as an alternativ
              #
              #   @param template_subscription_id [String] ID of a subscription template on the package. The recurring commit/credit is att

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig#apply_seat_increase_config
              class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute is_prorated
                #   Indicates whether a mid-period seat increase should be prorated.
                #
                #   @return [Boolean]
                required :is_prorated, MetronomeSDK::Internal::Type::Boolean

                # @!method initialize(is_prorated:)
                #   @param is_prorated [Boolean] Indicates whether a mid-period seat increase should be prorated.
              end

              # Controls when a customer can access recurring commit or credit child balances
              # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
              # each balance after payment for its billing period.
              # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
              # payment.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig#access_policy
              module AccessPolicy
                extend MetronomeSDK::Internal::Type::Enum

                BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
                INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # If set to POOLED, allocation added per seat is pooled across the account. If set
              # to INDIVIDUAL, each seat in the subscription will have its own allocation.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddRecurringCredit::SubscriptionConfig#allocation
              module Allocation
                extend MetronomeSDK::Internal::Type::Enum

                INDIVIDUAL = :INDIVIDUAL
                POOLED = :POOLED

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end

          class AddScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute product_id
            #
            #   @return [String]
            required :product_id, String

            # @!attribute schedule
            #   Must provide either schedule_items or recurring_schedule.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule]
            required :schedule,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule }

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute name
            #   displayed on invoices
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute netsuite_sales_order_id
            #   This field's availability is dependent on your client's configuration.
            #
            #   @return [String, nil]
            optional :netsuite_sales_order_id, String

            # @!method initialize(product_id:, schedule:, custom_fields: nil, name: nil, netsuite_sales_order_id: nil)
            #   @param product_id [String]
            #
            #   @param schedule [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule] Must provide either schedule_items or recurring_schedule.
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param name [String] displayed on invoices
            #
            #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge#schedule
            class Schedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute credit_type_id
              #   Defaults to USD (cents) if not passed.
              #
              #   @return [String, nil]
              optional :credit_type_id, String

              # @!attribute do_not_invoice
              #   This field is only applicable to commit invoice schedules. If true, this
              #   schedule will not generate an invoice.
              #
              #   @return [Boolean, nil]
              optional :do_not_invoice, MetronomeSDK::Internal::Type::Boolean

              # @!attribute quantity_to_fiat_conversion_rate
              #   Positive conversion rate from unused quantity units to the invoice currency.
              #   Must be greater than zero; zero-rate postpaid settlement is not supported.
              #   Required when adding quantity postpaid commits. Specify invoice amount or both
              #   unit_price and quantity; the invoice total must equal access quantity times this
              #   rate.
              #
              #   @return [Float, nil]
              optional :quantity_to_fiat_conversion_rate, Float

              # @!attribute recurring_schedule
              #   Enter the unit price and quantity for the charge or instead only send the
              #   amount. If amount is sent, the unit price is assumed to be the amount and
              #   quantity is inferred to be 1.
              #
              #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule, nil]
              optional :recurring_schedule,
                       -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule }

              # @!attribute schedule_items
              #   Either provide amount or provide both unit_price and quantity.
              #
              #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::ScheduleItem>, nil]
              optional :schedule_items,
                       -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::ScheduleItem] }

              # @!method initialize(credit_type_id: nil, do_not_invoice: nil, quantity_to_fiat_conversion_rate: nil, recurring_schedule: nil, schedule_items: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule}
              #   for more details.
              #
              #   Must provide either schedule_items or recurring_schedule.
              #
              #   @param credit_type_id [String] Defaults to USD (cents) if not passed.
              #
              #   @param do_not_invoice [Boolean] This field is only applicable to commit invoice schedules. If true, this schedul
              #
              #   @param quantity_to_fiat_conversion_rate [Float] Positive conversion rate from unused quantity units to the invoice currency. Mus
              #
              #   @param recurring_schedule [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule] Enter the unit price and quantity for the charge or instead only send the amount
              #
              #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::ScheduleItem>] Either provide amount or provide both unit_price and quantity.

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule#recurring_schedule
              class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute amount_distribution
                #
                #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution]
                required :amount_distribution,
                         enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution }

                # @!attribute ending_before
                #   RFC 3339 timestamp (exclusive).
                #
                #   @return [Time]
                required :ending_before, Time

                # @!attribute frequency
                #
                #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule::Frequency]
                required :frequency,
                         enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule::Frequency }

                # @!attribute starting_at
                #   RFC 3339 timestamp (inclusive).
                #
                #   @return [Time]
                required :starting_at, Time

                # @!attribute amount
                #   Amount for the charge. Can be provided instead of unit_price and quantity. If
                #   amount is sent, the unit_price is assumed to be the amount and quantity is
                #   inferred to be 1.
                #
                #   @return [Float, nil]
                optional :amount, Float

                # @!attribute quantity
                #   Quantity for the charge. Will be multiplied by unit_price to determine the
                #   amount and must be specified with unit_price. If specified amount cannot be
                #   provided.
                #
                #   @return [Float, nil]
                optional :quantity, Float

                # @!attribute unit_price
                #   Unit price for the charge. Will be multiplied by quantity to determine the
                #   amount and must be specified with quantity. If specified amount cannot be
                #   provided.
                #
                #   @return [Float, nil]
                optional :unit_price, Float

                # @!method initialize(amount_distribution:, ending_before:, frequency:, starting_at:, amount: nil, quantity: nil, unit_price: nil)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule}
                #   for more details.
                #
                #   Enter the unit price and quantity for the charge or instead only send the
                #   amount. If amount is sent, the unit price is assumed to be the amount and
                #   quantity is inferred to be 1.
                #
                #   @param amount_distribution [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution]
                #
                #   @param ending_before [Time] RFC 3339 timestamp (exclusive).
                #
                #   @param frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule::Frequency]
                #
                #   @param starting_at [Time] RFC 3339 timestamp (inclusive).
                #
                #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
                #
                #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
                #
                #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun

                # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule#amount_distribution
                module AmountDistribution
                  extend MetronomeSDK::Internal::Type::Enum

                  DIVIDED = :DIVIDED
                  DIVIDED_ROUNDED = :DIVIDED_ROUNDED
                  EACH = :EACH

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::RecurringSchedule#frequency
                module Frequency
                  extend MetronomeSDK::Internal::Type::Enum

                  MONTHLY = :MONTHLY
                  QUARTERLY = :QUARTERLY
                  SEMI_ANNUAL = :SEMI_ANNUAL
                  ANNUAL = :ANNUAL

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute timestamp
                #   timestamp of the scheduled event
                #
                #   @return [Time]
                required :timestamp, Time

                # @!attribute amount
                #   Amount for the charge. Can be provided instead of unit_price and quantity. If
                #   amount is sent, the unit_price is assumed to be the amount and quantity is
                #   inferred to be 1.
                #
                #   @return [Float, nil]
                optional :amount, Float

                # @!attribute quantity
                #   Quantity for the charge. Will be multiplied by unit_price to determine the
                #   amount and must be specified with unit_price. If specified amount cannot be
                #   provided.
                #
                #   @return [Float, nil]
                optional :quantity, Float

                # @!attribute unit_price
                #   Unit price for the charge. Will be multiplied by quantity to determine the
                #   amount and must be specified with quantity. If specified amount cannot be
                #   provided.
                #
                #   @return [Float, nil]
                optional :unit_price, Float

                # @!method initialize(timestamp:, amount: nil, quantity: nil, unit_price: nil)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddScheduledCharge::Schedule::ScheduleItem}
                #   for more details.
                #
                #   @param timestamp [Time] timestamp of the scheduled event
                #
                #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
                #
                #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
                #
                #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun
              end
            end
          end

          class AddSpendTracker < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute alias_
            #   Human-readable identifier, unique per contract.
            #
            #   @return [String]
            required :alias_, String, api_name: :alias

            # @!attribute applicable_spend_specifiers
            #
            #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier>]
            required :applicable_spend_specifiers,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier] }

            # @!attribute credit_type_id
            #
            #   @return [String]
            required :credit_type_id, String

            # @!attribute reset_frequency
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ResetFrequency]
            required :reset_frequency,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ResetFrequency }

            # @!method initialize(alias_:, applicable_spend_specifiers:, credit_type_id:, reset_frequency:)
            #   @param alias_ [String] Human-readable identifier, unique per contract.
            #
            #   @param applicable_spend_specifiers [Array<MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier>]
            #
            #   @param credit_type_id [String]
            #
            #   @param reset_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ResetFrequency]

            class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute sources
              #
              #   @return [Array<Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::Source>]
              required :sources,
                       -> do
                         MetronomeSDK::Internal::Type::ArrayOf[
                           enum: MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::Source
                         ]
                       end

              # @!attribute spend_type
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::SpendType]
              required :spend_type,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::SpendType }

              # @!attribute discounted
              #   Filter by whether the spend was discounted. Defaults to ANY if omitted.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::Discounted, nil]
              optional :discounted,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::Discounted }

              # @!method initialize(sources:, spend_type:, discounted: nil)
              #   @param sources [Array<Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::Source>]
              #
              #   @param spend_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::SpendType]
              #
              #   @param discounted [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier::Discounted] Filter by whether the spend was discounted. Defaults to ANY if omitted.

              module Source
                extend MetronomeSDK::Internal::Type::Enum

                THRESHOLD_RECHARGE = :THRESHOLD_RECHARGE
                MANUAL = :MANUAL

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier#spend_type
              module SpendType
                extend MetronomeSDK::Internal::Type::Enum

                COMMIT_PURCHASE = :COMMIT_PURCHASE

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Filter by whether the spend was discounted. Defaults to ANY if omitted.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker::ApplicableSpendSpecifier#discounted
              module Discounted
                extend MetronomeSDK::Internal::Type::Enum

                ANY = :ANY
                DISCOUNTED_ONLY = :DISCOUNTED_ONLY
                UNDISCOUNTED_ONLY = :UNDISCOUNTED_ONLY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSpendTracker#reset_frequency
            module ResetFrequency
              extend MetronomeSDK::Internal::Type::Enum

              BILLING_PERIOD = :BILLING_PERIOD

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class AddSubscription < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute collection_schedule
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::CollectionSchedule]
            required :collection_schedule,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::CollectionSchedule }

            # @!attribute proration
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration]
            required :proration,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration }

            # @!attribute subscription_rate
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SubscriptionRate]
            required :subscription_rate,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SubscriptionRate }

            # @!attribute billing_cycle_config
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::BillingCycleConfig, nil]
            optional :billing_cycle_config,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::BillingCycleConfig }

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute description
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute ending_before
            #   Exclusive end time for the subscription. If not provided, subscription inherits
            #   contract end date.
            #
            #   @return [Time, nil]
            optional :ending_before, Time

            # @!attribute initial_quantity
            #   The initial quantity for the subscription. It must be non-negative value.
            #   Required if quantity_management_mode is QUANTITY_ONLY.
            #
            #   @return [Float, nil]
            optional :initial_quantity, Float

            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute payment_gate_config
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig, nil]
            optional :payment_gate_config,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig }

            # @!attribute quantity_management_mode
            #   Determines how the subscription's quantity is controlled. Defaults to
            #   QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
            #   directly on the subscription. `initial_quantity` must be provided with this
            #   option. Compatible with recurring commits/credits that use POOLED allocation.
            #   **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
            #   user_123) to increment and decrement a subscription quantity, rather than
            #   directly providing the quantity. You must use a **SEAT_BASED** subscription to
            #   use a linked recurring credit with an allocation per seat. `seat_config` must be
            #   provided with this option.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::QuantityManagementMode, nil]
            optional :quantity_management_mode,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::QuantityManagementMode }

            # @!attribute seat_config
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SeatConfig, nil]
            optional :seat_config,
                     -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SeatConfig }

            # @!attribute starting_at
            #   Inclusive start time for the subscription. If not provided, defaults to contract
            #   start date
            #
            #   @return [Time, nil]
            optional :starting_at, Time

            # @!attribute temporary_id
            #   A temporary ID used to reference the subscription in recurring commit/credit
            #   subscription configs created within the same payload.
            #
            #   @return [String, nil]
            optional :temporary_id, String

            # @!method initialize(collection_schedule:, proration:, subscription_rate:, billing_cycle_config: nil, custom_fields: nil, description: nil, ending_before: nil, initial_quantity: nil, name: nil, payment_gate_config: nil, quantity_management_mode: nil, seat_config: nil, starting_at: nil, temporary_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription}
            #   for more details.
            #
            #   @param collection_schedule [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::CollectionSchedule]
            #
            #   @param proration [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration]
            #
            #   @param subscription_rate [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SubscriptionRate]
            #
            #   @param billing_cycle_config [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::BillingCycleConfig]
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String]
            #
            #   @param ending_before [Time] Exclusive end time for the subscription. If not provided, subscription inherits
            #
            #   @param initial_quantity [Float] The initial quantity for the subscription. It must be non-negative value. Requir
            #
            #   @param name [String]
            #
            #   @param payment_gate_config [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig]
            #
            #   @param quantity_management_mode [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::QuantityManagementMode] Determines how the subscription's quantity is controlled. Defaults to QUANTITY_O
            #
            #   @param seat_config [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SeatConfig]
            #
            #   @param starting_at [Time] Inclusive start time for the subscription. If not provided, defaults to contract
            #
            #   @param temporary_id [String] A temporary ID used to reference the subscription in recurring commit/credit sub

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription#collection_schedule
            module CollectionSchedule
              extend MetronomeSDK::Internal::Type::Enum

              ADVANCE = :ADVANCE
              ARREARS = :ARREARS

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription#proration
            class Proration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute invoice_behavior
              #   Indicates how mid-period quantity adjustments are invoiced.
              #   **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
              #   quantity increase will be billed immediately on the scheduled date.
              #   **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
              #   in-arrears at the end of the period.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::InvoiceBehavior, nil]
              optional :invoice_behavior,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::InvoiceBehavior }

              # @!attribute is_prorated
              #   Indicates if the partial period will be prorated or charged a full amount.
              #
              #   @return [Boolean, nil]
              optional :is_prorated, MetronomeSDK::Internal::Type::Boolean

              # @!attribute rounding
              #
              #   @return [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::Rounding, nil]
              optional :rounding,
                       -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::Rounding }

              # @!method initialize(invoice_behavior: nil, is_prorated: nil, rounding: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration}
              #   for more details.
              #
              #   @param invoice_behavior [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::InvoiceBehavior] Indicates how mid-period quantity adjustments are invoiced.
              #
              #   @param is_prorated [Boolean] Indicates if the partial period will be prorated or charged a full amount.
              #
              #   @param rounding [MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::Rounding]

              # Indicates how mid-period quantity adjustments are invoiced.
              # **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
              # quantity increase will be billed immediately on the scheduled date.
              # **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
              # in-arrears at the end of the period.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration#invoice_behavior
              module InvoiceBehavior
                extend MetronomeSDK::Internal::Type::Enum

                BILL_IMMEDIATELY = :BILL_IMMEDIATELY
                BILL_ON_NEXT_COLLECTION_DATE = :BILL_ON_NEXT_COLLECTION_DATE

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration#rounding
              class Rounding < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute decimal_places
                #   Number of decimal places to round to. Applied directly to the stored monetary
                #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
                #   nearest 100 in the stored unit. For USD, this means rounding to the nearest
                #   dollar).
                #
                #   @return [Float]
                required :decimal_places, Float

                # @!attribute rounding_method
                #
                #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::Rounding::RoundingMethod]
                required :rounding_method,
                         enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::Rounding::RoundingMethod }

                # @!method initialize(decimal_places:, rounding_method:)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::Rounding}
                #   for more details.
                #
                #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
                #
                #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::Rounding::RoundingMethod]

                # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::Proration::Rounding#rounding_method
                module RoundingMethod
                  extend MetronomeSDK::Internal::Type::Enum

                  HALF_UP = :HALF_UP
                  FLOOR = :FLOOR
                  CEILING = :CEILING

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription#subscription_rate
            class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute billing_frequency
              #   Frequency to bill subscription with. Together with product_id, must match
              #   existing rate on the rate card.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SubscriptionRate::BillingFrequency]
              required :billing_frequency,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SubscriptionRate::BillingFrequency }

              # @!attribute product_id
              #   Must be subscription type product
              #
              #   @return [String]
              required :product_id, String

              # @!method initialize(billing_frequency:, product_id:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SubscriptionRate}
              #   for more details.
              #
              #   @param billing_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SubscriptionRate::BillingFrequency] Frequency to bill subscription with. Together with product_id, must match existi
              #
              #   @param product_id [String] Must be subscription type product

              # Frequency to bill subscription with. Together with product_id, must match
              # existing rate on the rate card.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SubscriptionRate#billing_frequency
              module BillingFrequency
                extend MetronomeSDK::Internal::Type::Enum

                MONTHLY = :MONTHLY
                QUARTERLY = :QUARTERLY
                SEMI_ANNUAL = :SEMI_ANNUAL
                ANNUAL = :ANNUAL
                WEEKLY = :WEEKLY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription#billing_cycle_config
            class BillingCycleConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute anchor_date
              #   The date to anchor the billing cycle to. If omitted, defaults to the contract's
              #   usage invoice billing cycle anchor date.
              #
              #   @return [Time, nil]
              optional :anchor_date, Time

              # @!attribute invoice_placement
              #   Controls whether this subscription consolidates onto usage invoices or gets its
              #   own scheduled invoice. Defaults to ON_USAGE_INVOICE if omitted.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::BillingCycleConfig::InvoicePlacement, nil]
              optional :invoice_placement,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::BillingCycleConfig::InvoicePlacement }

              # @!method initialize(anchor_date: nil, invoice_placement: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::BillingCycleConfig}
              #   for more details.
              #
              #   @param anchor_date [Time] The date to anchor the billing cycle to. If omitted, defaults to the contract's
              #
              #   @param invoice_placement [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::BillingCycleConfig::InvoicePlacement] Controls whether this subscription consolidates onto usage invoices or gets its

              # Controls whether this subscription consolidates onto usage invoices or gets its
              # own scheduled invoice. Defaults to ON_USAGE_INVOICE if omitted.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::BillingCycleConfig#invoice_placement
              module InvoicePlacement
                extend MetronomeSDK::Internal::Type::Enum

                ON_SCHEDULED_INVOICE = :ON_SCHEDULED_INVOICE
                ON_USAGE_INVOICE = :ON_USAGE_INVOICE

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription#payment_gate_config
            class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute payment_gate_type
              #   Gate access to the subscription based on successful collection of payment.
              #   Select STRIPE for Metronome to facilitate payment via Stripe.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig::PaymentGateType]
              required :payment_gate_type,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig::PaymentGateType }

              # @!attribute tax_type
              #   Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
              #   not wish Metronome to calculate tax on your behalf. Leaving this field blank
              #   will default to NONE.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig::TaxType, nil]
              optional :tax_type,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig::TaxType }

              # @!method initialize(payment_gate_type:, tax_type: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig}
              #   for more details.
              #
              #   @param payment_gate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig::PaymentGateType] Gate access to the subscription based on successful collection of payment. Selec
              #
              #   @param tax_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig::TaxType] Stripe tax is only supported for Stripe payment gateway. Select NONE if you do n

              # Gate access to the subscription based on successful collection of payment.
              # Select STRIPE for Metronome to facilitate payment via Stripe.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig#payment_gate_type
              module PaymentGateType
                extend MetronomeSDK::Internal::Type::Enum

                STRIPE = :STRIPE

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
              # not wish Metronome to calculate tax on your behalf. Leaving this field blank
              # will default to NONE.
              #
              # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::PaymentGateConfig#tax_type
              module TaxType
                extend MetronomeSDK::Internal::Type::Enum

                NONE = :NONE
                STRIPE = :STRIPE

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # Determines how the subscription's quantity is controlled. Defaults to
            # QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
            # directly on the subscription. `initial_quantity` must be provided with this
            # option. Compatible with recurring commits/credits that use POOLED allocation.
            # **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
            # user_123) to increment and decrement a subscription quantity, rather than
            # directly providing the quantity. You must use a **SEAT_BASED** subscription to
            # use a linked recurring credit with an allocation per seat. `seat_config` must be
            # provided with this option.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription#quantity_management_mode
            module QuantityManagementMode
              extend MetronomeSDK::Internal::Type::Enum

              SEAT_BASED = :SEAT_BASED
              QUANTITY_ONLY = :QUANTITY_ONLY

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription#seat_config
            class SeatConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute initial_seat_ids
              #   The initial assigned seats on this subscription.
              #
              #   @return [Array<String>]
              required :initial_seat_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute seat_group_key
              #   The property name, sent on usage events, that identifies the seat ID associated
              #   with the usage event. For example, the property name might be seat_id or
              #   user_id. The property must be set as a group key on billable metrics and a
              #   presentation/pricing group key on contract products. This allows linked
              #   recurring credits with an allocation per seat to be consumed by only one seat's
              #   usage.
              #
              #   @return [String]
              required :seat_group_key, String

              # @!attribute initial_unassigned_seats
              #   The initial amount of unassigned seats on this subscription.
              #
              #   @return [Float, nil]
              optional :initial_unassigned_seats, Float

              # @!method initialize(initial_seat_ids:, seat_group_key:, initial_unassigned_seats: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::AddSubscription::SeatConfig}
              #   for more details.
              #
              #   @param initial_seat_ids [Array<String>] The initial assigned seats on this subscription.
              #
              #   @param seat_group_key [String] The property name, sent on usage events, that identifies the seat ID associated
              #
              #   @param initial_unassigned_seats [Float] The initial amount of unassigned seats on this subscription.
            end
          end

          class ModifyRecurringCommit < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute anchor_date
            #   Recurring cycle anchor date for this recurring commit or credit, required when
            #   the template's `anchor_date` is `CUSTOM_DATE` and disallowed otherwise. Must be
            #   on or before the recurring commit's or credit's `starting_at`.
            #
            #   @return [Time]
            required :anchor_date, Time

            # @!attribute template_recurring_commit_id
            #   ID of the template recurring commit on the package to customize.
            #
            #   @return [String]
            required :template_recurring_commit_id, String

            # @!method initialize(anchor_date:, template_recurring_commit_id:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyRecurringCommit}
            #   for more details.
            #
            #   @param anchor_date [Time] Recurring cycle anchor date for this recurring commit or credit, required when t
            #
            #   @param template_recurring_commit_id [String] ID of the template recurring commit on the package to customize.
          end

          class ModifyRecurringCredit < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute anchor_date
            #   Recurring cycle anchor date for this recurring commit or credit, required when
            #   the template's `anchor_date` is `CUSTOM_DATE` and disallowed otherwise. Must be
            #   on or before the recurring commit's or credit's `starting_at`.
            #
            #   @return [Time]
            required :anchor_date, Time

            # @!attribute template_recurring_credit_id
            #   ID of the template recurring credit on the package to customize.
            #
            #   @return [String]
            required :template_recurring_credit_id, String

            # @!method initialize(anchor_date:, template_recurring_credit_id:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyRecurringCredit}
            #   for more details.
            #
            #   @param anchor_date [Time] Recurring cycle anchor date for this recurring commit or credit, required when t
            #
            #   @param template_recurring_credit_id [String] ID of the template recurring credit on the package to customize.
          end

          class ModifySubscription < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute initial_quantity
            #   The initial quantity for the subscription. Must be a non-negative value. Provide
            #   for a QUANTITY_ONLY subscription.
            #
            #   @return [Float, nil]
            optional :initial_quantity, Float

            # @!attribute initial_seat_ids
            #   Seat identifiers to assign at the start of a SEAT_BASED subscription.
            #
            #   @return [Array<String>, nil]
            optional :initial_seat_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute initial_unassigned_seats
            #   Number of unassigned seats to provision at the start of a SEAT_BASED
            #   subscription.
            #
            #   @return [Float, nil]
            optional :initial_unassigned_seats, Float

            # @!attribute subscription_anchor_date
            #   Billing cycle anchor date for this subscription, required when the template's
            #   billing_cycle_anchor is CUSTOM_DATE and disallowed otherwise. Must be on or
            #   before the subscription's starting_at.
            #
            #   @return [Time, nil]
            optional :subscription_anchor_date, Time

            # @!attribute template_subscription_alias
            #   Human-readable alias of the template subscription on the package to customize,
            #   as an alternative to template_subscription_id. Provide exactly one of the two.
            #
            #   @return [String, nil]
            optional :template_subscription_alias, String

            # @!attribute template_subscription_id
            #   ID of the template subscription on the package to customize. Provide exactly one
            #   of template_subscription_id or template_subscription_alias.
            #
            #   @return [String, nil]
            optional :template_subscription_id, String

            # @!method initialize(initial_quantity: nil, initial_seat_ids: nil, initial_unassigned_seats: nil, subscription_anchor_date: nil, template_subscription_alias: nil, template_subscription_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifySubscription}
            #   for more details.
            #
            #   @param initial_quantity [Float] The initial quantity for the subscription. Must be a non-negative value. Provide
            #
            #   @param initial_seat_ids [Array<String>] Seat identifiers to assign at the start of a SEAT_BASED subscription.
            #
            #   @param initial_unassigned_seats [Float] Number of unassigned seats to provision at the start of a SEAT_BASED subscriptio
            #
            #   @param subscription_anchor_date [Time] Billing cycle anchor date for this subscription, required when the template's bi
            #
            #   @param template_subscription_alias [String] Human-readable alias of the template subscription on the package to customize, a
            #
            #   @param template_subscription_id [String] ID of the template subscription on the package to customize. Provide exactly one
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations#modify_usage_statement_schedule
          class ModifyUsageStatementSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute billing_anchor_date
            #   Billing cycle anchor date, required when the package's usage statement schedule
            #   uses a CUSTOM_DATE anchor and disallowed otherwise. Must be on or before the
            #   contract's starting_at.
            #
            #   @return [Time, nil]
            optional :billing_anchor_date, Time

            # @!method initialize(billing_anchor_date: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::ModifyUsageStatementSchedule}
            #   for more details.
            #
            #   Per-contract adjustments to the usage statement schedule defined on the package.
            #
            #   @param billing_anchor_date [Time] Billing cycle anchor date, required when the package's usage statement schedule
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations#set_billing_provider_configuration
          class SetBillingProviderConfiguration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute billing_provider
            #   Do not specify if using billing_provider_configuration_id.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration::BillingProvider, nil]
            optional :billing_provider,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration::BillingProvider }

            # @!attribute billing_provider_configuration_id
            #   The Metronome ID of the billing provider configuration. Use when a customer has
            #   multiple configurations with the same billing provider and delivery method.
            #   Otherwise, specify the billing_provider and delivery_method. Null creates the
            #   contract with no billing provider.
            #
            #   @return [String, nil]
            optional :billing_provider_configuration_id, String, nil?: true

            # @!attribute delivery_method
            #   Do not specify if using billing_provider_configuration_id.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration::DeliveryMethod, nil]
            optional :delivery_method,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration::DeliveryMethod }

            # @!method initialize(billing_provider: nil, billing_provider_configuration_id: nil, delivery_method: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration}
            #   for more details.
            #
            #   Billing provider configuration for the contract, replacing the package's billing
            #   provider. Provide either an ID or the provider and delivery method, as for
            #   create_contract's billing_provider_configuration. Set
            #   billing_provider_configuration_id to null to create the contract with no billing
            #   provider.
            #
            #   @param billing_provider [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration::BillingProvider] Do not specify if using billing_provider_configuration_id.
            #
            #   @param billing_provider_configuration_id [String, nil] The Metronome ID of the billing provider configuration. Use when a customer has
            #
            #   @param delivery_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration::DeliveryMethod] Do not specify if using billing_provider_configuration_id.

            # Do not specify if using billing_provider_configuration_id.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration#billing_provider
            module BillingProvider
              extend MetronomeSDK::Internal::Type::Enum

              AWS_MARKETPLACE = :aws_marketplace
              AZURE_MARKETPLACE = :azure_marketplace
              GCP_MARKETPLACE = :gcp_marketplace
              STRIPE = :stripe
              NETSUITE = :netsuite

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Do not specify if using billing_provider_configuration_id.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::PackageCustomizations::SetBillingProviderConfiguration#delivery_method
            module DeliveryMethod
              extend MetronomeSDK::Internal::Type::Enum

              DIRECT_TO_BILLING_PROVIDER = :direct_to_billing_provider
              AWS_SQS = :aws_sqs
              AWS_SNS = :aws_sns

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class ProfessionalService < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute max_amount
          #   Maximum amount for the term.
          #
          #   @return [Float]
          required :max_amount, Float

          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute quantity
          #   Quantity for the charge. Will be multiplied by unit_price to determine the
          #   amount.
          #
          #   @return [Float]
          required :quantity, Float

          # @!attribute unit_price
          #   Unit price for the charge. Will be multiplied by quantity to determine the
          #   amount and must be specified.
          #
          #   @return [Float]
          required :unit_price, Float

          # @!attribute custom_fields
          #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute netsuite_sales_order_id
          #   This field's availability is dependent on your client's configuration.
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String

          # @!method initialize(max_amount:, product_id:, quantity:, unit_price:, custom_fields: nil, description: nil, netsuite_sales_order_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::ProfessionalService} for more
          #   details.
          #
          #   @param max_amount [Float] Maximum amount for the term.
          #
          #   @param product_id [String]
          #
          #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
          #
          #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param description [String]
          #
          #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
        end

        class RecurringCommit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access_amount
          #   The amount of commit to grant.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::AccessAmount]
          required :access_amount, -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::AccessAmount }

          # @!attribute commit_duration
          #   Defines the length of the access schedule for each created commit/credit. The
          #   value represents the number of units. Unit defaults to "PERIODS", where the
          #   length of a period is determined by the recurrence_frequency.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::CommitDuration]
          required :commit_duration, -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::CommitDuration }

          # @!attribute priority
          #   Will be passed down to the individual commits
          #
          #   @return [Float]
          required :priority, Float

          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute starting_at
          #   determines the start time for the first commit
          #
          #   @return [Time]
          required :starting_at, Time

          # @!attribute anchor_date
          #   The date this recurring commit's or credit's periods are anchored to. Must be on
          #   or before `starting_at`. If omitted, periods are anchored to `starting_at` when
          #   `recurrence_frequency` is set, and to the contract's usage statement billing
          #   anchor otherwise.
          #
          #   @return [Time, nil]
          optional :anchor_date, Time

          # @!attribute applicable_product_ids
          #   Will be passed down to the individual commits
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute applicable_product_tags
          #   Will be passed down to the individual commits
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute custom_fields
          #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute description
          #   Will be passed down to the individual commits
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute ending_before
          #   Determines when the contract will stop creating recurring commits. optional
          #
          #   @return [Time, nil]
          optional :ending_before, Time

          # @!attribute hierarchy_configuration
          #   Optional configuration for recurring commit/credit hierarchy access control
          #
          #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
          optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

          # @!attribute invoice_amount
          #   The amount the customer should be billed for the commit. Not required.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::InvoiceAmount, nil]
          optional :invoice_amount, -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::InvoiceAmount }

          # @!attribute name
          #   displayed on invoices. will be passed through to the individual commits
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute netsuite_sales_order_id
          #   Will be passed down to the individual commits
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String

          # @!attribute proration
          #   Determines whether the first and last commit will be prorated. If not provided,
          #   the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::Proration, nil]
          optional :proration, enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::Proration }

          # @!attribute proration_rounding
          #   Optional rounding configuration for prorated recurring commit amounts.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding, nil]
          optional :proration_rounding,
                   -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::ProrationRounding }

          # @!attribute rate_type
          #   Whether the created commits will use the commit rate or list rate
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::RateType }

          # @!attribute recurrence_frequency
          #   The frequency at which the recurring commits will be created. If not provided: -
          #   The commits will be created on the usage invoice frequency. If provided: - The
          #   period defined in the duration will correspond to this frequency. - Commits will
          #   be created aligned with the recurring commit's starting_at rather than the usage
          #   invoice dates. - Daily recurring commits have a limit of one per contract, and
          #   are unable to be created with seat-based subscriptions
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::RecurrenceFrequency, nil]
          optional :recurrence_frequency,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::RecurrenceFrequency }

          # @!attribute rollover_fraction
          #   Will be passed down to the individual commits. This controls how much of an
          #   individual unexpired commit will roll over upon contract transition. Must be
          #   between 0 and 1.
          #
          #   @return [Float, nil]
          optional :rollover_fraction, Float

          # @!attribute specifiers
          #   List of filters that determine what kind of customer usage draws down a commit
          #   or credit. A customer's usage needs to meet the condition of at least one of the
          #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
          #   be used together with `applicable_product_ids` or `applicable_product_tags`.
          #
          #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
          optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

          # @!attribute subscription_config
          #   Attach a subscription to the recurring commit/credit.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig, nil]
          optional :subscription_config,
                   -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig }

          # @!attribute temporary_id
          #   A temporary ID that can be used to reference the recurring commit for commit
          #   specific overrides.
          #
          #   @return [String, nil]
          optional :temporary_id, String

          # @!method initialize(access_amount:, commit_duration:, priority:, product_id:, starting_at:, anchor_date: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, ending_before: nil, hierarchy_configuration: nil, invoice_amount: nil, name: nil, netsuite_sales_order_id: nil, proration: nil, proration_rounding: nil, rate_type: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil, temporary_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit} for more
          #   details.
          #
          #   @param access_amount [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::AccessAmount] The amount of commit to grant.
          #
          #   @param commit_duration [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::CommitDuration] Defines the length of the access schedule for each created commit/credit. The va
          #
          #   @param priority [Float] Will be passed down to the individual commits
          #
          #   @param product_id [String]
          #
          #   @param starting_at [Time] determines the start time for the first commit
          #
          #   @param anchor_date [Time] The date this recurring commit's or credit's periods are anchored to. Must be on
          #
          #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
          #
          #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param description [String] Will be passed down to the individual commits
          #
          #   @param ending_before [Time] Determines when the contract will stop creating recurring commits. optional
          #
          #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring commit/credit hierarchy access control
          #
          #   @param invoice_amount [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::InvoiceAmount] The amount the customer should be billed for the commit. Not required.
          #
          #   @param name [String] displayed on invoices. will be passed through to the individual commits
          #
          #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
          #
          #   @param proration [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::Proration] Determines whether the first and last commit will be prorated. If not provided,
          #
          #   @param proration_rounding [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding] Optional rounding configuration for prorated recurring commit amounts.
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::RateType] Whether the created commits will use the commit rate or list rate
          #
          #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
          #
          #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
          #
          #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
          #
          #   @param subscription_config [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig] Attach a subscription to the recurring commit/credit.
          #
          #   @param temporary_id [String] A temporary ID that can be used to reference the recurring commit for commit spe

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit#access_amount
          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute unit_price
            #
            #   @return [Float]
            required :unit_price, Float

            # @!attribute access_type
            #   Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            #   dollar cost of usage. `QUANTITY` deducts the number of units used.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::AccessAmount::AccessType, nil]
            optional :access_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::AccessAmount::AccessType }

            # @!attribute credit_type_id
            #   Defaults to USD (cents) if not passed
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!attribute quantity
            #   This field is required unless a subscription is attached via
            #   `subscription_config`.
            #
            #   @return [Float, nil]
            optional :quantity, Float

            # @!method initialize(unit_price:, access_type: nil, credit_type_id: nil, quantity: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::AccessAmount}
            #   for more details.
            #
            #   The amount of commit to grant.
            #
            #   @param unit_price [Float]
            #
            #   @param access_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed
            #
            #   @param quantity [Float] This field is required unless a subscription is attached via `subscription_confi

            # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            # dollar cost of usage. `QUANTITY` deducts the number of units used.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::AccessAmount#access_type
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              SPEND = :SPEND
              QUANTITY = :QUANTITY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit#commit_duration
          class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute value
            #
            #   @return [Float]
            required :value, Float

            # @!attribute unit
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::CommitDuration::Unit, nil]
            optional :unit, enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::CommitDuration::Unit }

            # @!method initialize(value:, unit: nil)
            #   Defines the length of the access schedule for each created commit/credit. The
            #   value represents the number of units. Unit defaults to "PERIODS", where the
            #   length of a period is determined by the recurrence_frequency.
            #
            #   @param value [Float]
            #   @param unit [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::CommitDuration::Unit]

            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::CommitDuration#unit
            module Unit
              extend MetronomeSDK::Internal::Type::Enum

              PERIODS = :PERIODS

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit#invoice_amount
          class InvoiceAmount < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute credit_type_id
            #
            #   @return [String]
            required :credit_type_id, String

            # @!attribute quantity
            #
            #   @return [Float]
            required :quantity, Float

            # @!attribute unit_price
            #
            #   @return [Float]
            required :unit_price, Float

            # @!method initialize(credit_type_id:, quantity:, unit_price:)
            #   The amount the customer should be billed for the commit. Not required.
            #
            #   @param credit_type_id [String]
            #   @param quantity [Float]
            #   @param unit_price [Float]
          end

          # Determines whether the first and last commit will be prorated. If not provided,
          # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit#proration
          module Proration
            extend MetronomeSDK::Internal::Type::Enum

            NONE = :NONE
            FIRST = :FIRST
            LAST = :LAST
            FIRST_AND_LAST = :FIRST_AND_LAST

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit#proration_rounding
          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Access, nil]
            optional :access,
                     -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Access }

            # @!attribute invoice
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Invoice, nil]
            optional :invoice,
                     -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Invoice }

            # @!method initialize(access: nil, invoice: nil)
            #   Optional rounding configuration for prorated recurring commit amounts.
            #
            #   @param access [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Access]
            #   @param invoice [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Invoice]

            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding#access
            class Access < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute decimal_places
              #   Number of decimal places to round to. Applied directly to the stored monetary
              #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
              #   nearest 100 in the stored unit. For USD, this means rounding to the nearest
              #   dollar).
              #
              #   @return [Float]
              required :decimal_places, Float

              # @!attribute rounding_method
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Access}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod]

              # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Access#rounding_method
              module RoundingMethod
                extend MetronomeSDK::Internal::Type::Enum

                HALF_UP = :HALF_UP
                FLOOR = :FLOOR
                CEILING = :CEILING

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding#invoice
            class Invoice < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute decimal_places
              #   Number of decimal places to round to. Applied directly to the stored monetary
              #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
              #   nearest 100 in the stored unit. For USD, this means rounding to the nearest
              #   dollar).
              #
              #   @return [Float]
              required :decimal_places, Float

              # @!attribute rounding_method
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Invoice}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod]

              # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::ProrationRounding::Invoice#rounding_method
              module RoundingMethod
                extend MetronomeSDK::Internal::Type::Enum

                HALF_UP = :HALF_UP
                FLOOR = :FLOOR
                CEILING = :CEILING

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end

          # Whether the created commits will use the commit rate or list rate
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_RATE = :COMMIT_RATE
            LIST_RATE = :LIST_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The frequency at which the recurring commits will be created. If not provided: -
          # The commits will be created on the usage invoice frequency. If provided: - The
          # period defined in the duration will correspond to this frequency. - Commits will
          # be created aligned with the recurring commit's starting_at rather than the usage
          # invoice dates. - Daily recurring commits have a limit of one per contract, and
          # are unable to be created with seat-based subscriptions
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit#recurrence_frequency
          module RecurrenceFrequency
            extend MetronomeSDK::Internal::Type::Enum

            MONTHLY = :MONTHLY
            QUARTERLY = :QUARTERLY
            SEMI_ANNUAL = :SEMI_ANNUAL
            ANNUAL = :ANNUAL
            WEEKLY = :WEEKLY
            DAILY = :DAILY

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit#subscription_config
          class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute apply_seat_increase_config
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig]
            required :apply_seat_increase_config,
                     -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig }

            # @!attribute subscription_id
            #   ID of the subscription to configure on the recurring commit/credit.
            #
            #   @return [String]
            required :subscription_id, String

            # @!attribute access_policy
            #   Controls when a customer can access recurring commit or credit child balances
            #   when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
            #   each balance after payment for its billing period.
            #   `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
            #   payment.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy, nil]
            optional :access_policy,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy }

            # @!attribute allocation
            #   If set to POOLED, allocation added per seat is pooled across the account. If set
            #   to INDIVIDUAL, each seat in the subscription will have its own allocation.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::Allocation, nil]
            optional :allocation,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::Allocation }

            # @!method initialize(apply_seat_increase_config:, subscription_id:, access_policy: nil, allocation: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig}
            #   for more details.
            #
            #   Attach a subscription to the recurring commit/credit.
            #
            #   @param apply_seat_increase_config [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig]
            #
            #   @param subscription_id [String] ID of the subscription to configure on the recurring commit/credit.
            #
            #   @param access_policy [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh
            #
            #   @param allocation [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig::Allocation] If set to POOLED, allocation added per seat is pooled across the account. If set

            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig#apply_seat_increase_config
            class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute is_prorated
              #   Indicates whether a mid-period seat increase should be prorated.
              #
              #   @return [Boolean]
              required :is_prorated, MetronomeSDK::Internal::Type::Boolean

              # @!method initialize(is_prorated:)
              #   @param is_prorated [Boolean] Indicates whether a mid-period seat increase should be prorated.
            end

            # Controls when a customer can access recurring commit or credit child balances
            # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
            # each balance after payment for its billing period.
            # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
            # payment.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig#access_policy
            module AccessPolicy
              extend MetronomeSDK::Internal::Type::Enum

              BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
              INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # If set to POOLED, allocation added per seat is pooled across the account. If set
            # to INDIVIDUAL, each seat in the subscription will have its own allocation.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCommit::SubscriptionConfig#allocation
            module Allocation
              extend MetronomeSDK::Internal::Type::Enum

              INDIVIDUAL = :INDIVIDUAL
              POOLED = :POOLED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class RecurringCredit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access_amount
          #   The amount of commit to grant.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::AccessAmount]
          required :access_amount, -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::AccessAmount }

          # @!attribute commit_duration
          #   Defines the length of the access schedule for each created commit/credit. The
          #   value represents the number of units. Unit defaults to "PERIODS", where the
          #   length of a period is determined by the recurrence_frequency.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::CommitDuration]
          required :commit_duration, -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::CommitDuration }

          # @!attribute priority
          #   Will be passed down to the individual commits
          #
          #   @return [Float]
          required :priority, Float

          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute starting_at
          #   determines the start time for the first commit
          #
          #   @return [Time]
          required :starting_at, Time

          # @!attribute anchor_date
          #   The date this recurring commit's or credit's periods are anchored to. Must be on
          #   or before `starting_at`. If omitted, periods are anchored to `starting_at` when
          #   `recurrence_frequency` is set, and to the contract's usage statement billing
          #   anchor otherwise.
          #
          #   @return [Time, nil]
          optional :anchor_date, Time

          # @!attribute applicable_product_ids
          #   Will be passed down to the individual commits
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute applicable_product_tags
          #   Will be passed down to the individual commits
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute custom_fields
          #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute description
          #   Will be passed down to the individual commits
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute ending_before
          #   Determines when the contract will stop creating recurring commits. optional
          #
          #   @return [Time, nil]
          optional :ending_before, Time

          # @!attribute hierarchy_configuration
          #   Optional configuration for recurring commit/credit hierarchy access control
          #
          #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
          optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

          # @!attribute name
          #   displayed on invoices. will be passed through to the individual commits
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute netsuite_sales_order_id
          #   Will be passed down to the individual commits
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String

          # @!attribute proration
          #   Determines whether the first and last commit will be prorated. If not provided,
          #   the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::Proration, nil]
          optional :proration, enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::Proration }

          # @!attribute proration_rounding
          #   Optional rounding configuration for prorated recurring credit amounts.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding, nil]
          optional :proration_rounding,
                   -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::ProrationRounding }

          # @!attribute rate_type
          #   Whether the created commits will use the commit rate or list rate
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::RateType }

          # @!attribute recurrence_frequency
          #   The frequency at which the recurring commits will be created. If not provided: -
          #   The commits will be created on the usage invoice frequency. If provided: - The
          #   period defined in the duration will correspond to this frequency. - Commits will
          #   be created aligned with the recurring commit's starting_at rather than the usage
          #   invoice dates. - Daily recurring commits have a limit of one per contract, and
          #   are unable to be created with seat-based subscriptions
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::RecurrenceFrequency, nil]
          optional :recurrence_frequency,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::RecurrenceFrequency }

          # @!attribute rollover_fraction
          #   Will be passed down to the individual commits. This controls how much of an
          #   individual unexpired commit will roll over upon contract transition. Must be
          #   between 0 and 1.
          #
          #   @return [Float, nil]
          optional :rollover_fraction, Float

          # @!attribute specifiers
          #   List of filters that determine what kind of customer usage draws down a commit
          #   or credit. A customer's usage needs to meet the condition of at least one of the
          #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
          #   be used together with `applicable_product_ids` or `applicable_product_tags`.
          #
          #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
          optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

          # @!attribute subscription_config
          #   Attach a subscription to the recurring commit/credit.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig, nil]
          optional :subscription_config,
                   -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig }

          # @!attribute temporary_id
          #   A temporary ID that can be used to reference the recurring commit for commit
          #   specific overrides.
          #
          #   @return [String, nil]
          optional :temporary_id, String

          # @!method initialize(access_amount:, commit_duration:, priority:, product_id:, starting_at:, anchor_date: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, ending_before: nil, hierarchy_configuration: nil, name: nil, netsuite_sales_order_id: nil, proration: nil, proration_rounding: nil, rate_type: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil, temporary_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit} for more
          #   details.
          #
          #   @param access_amount [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::AccessAmount] The amount of commit to grant.
          #
          #   @param commit_duration [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::CommitDuration] Defines the length of the access schedule for each created commit/credit. The va
          #
          #   @param priority [Float] Will be passed down to the individual commits
          #
          #   @param product_id [String]
          #
          #   @param starting_at [Time] determines the start time for the first commit
          #
          #   @param anchor_date [Time] The date this recurring commit's or credit's periods are anchored to. Must be on
          #
          #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
          #
          #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param description [String] Will be passed down to the individual commits
          #
          #   @param ending_before [Time] Determines when the contract will stop creating recurring commits. optional
          #
          #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring commit/credit hierarchy access control
          #
          #   @param name [String] displayed on invoices. will be passed through to the individual commits
          #
          #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
          #
          #   @param proration [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::Proration] Determines whether the first and last commit will be prorated. If not provided,
          #
          #   @param proration_rounding [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding] Optional rounding configuration for prorated recurring credit amounts.
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::RateType] Whether the created commits will use the commit rate or list rate
          #
          #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
          #
          #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
          #
          #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
          #
          #   @param subscription_config [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig] Attach a subscription to the recurring commit/credit.
          #
          #   @param temporary_id [String] A temporary ID that can be used to reference the recurring commit for commit spe

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit#access_amount
          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute unit_price
            #
            #   @return [Float]
            required :unit_price, Float

            # @!attribute access_type
            #   Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            #   dollar cost of usage. `QUANTITY` deducts the number of units used.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::AccessAmount::AccessType, nil]
            optional :access_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::AccessAmount::AccessType }

            # @!attribute credit_type_id
            #   Defaults to USD (cents) if not passed
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!attribute quantity
            #   This field is required unless a subscription is attached via
            #   `subscription_config`.
            #
            #   @return [Float, nil]
            optional :quantity, Float

            # @!method initialize(unit_price:, access_type: nil, credit_type_id: nil, quantity: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::AccessAmount}
            #   for more details.
            #
            #   The amount of commit to grant.
            #
            #   @param unit_price [Float]
            #
            #   @param access_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed
            #
            #   @param quantity [Float] This field is required unless a subscription is attached via `subscription_confi

            # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            # dollar cost of usage. `QUANTITY` deducts the number of units used.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::AccessAmount#access_type
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              SPEND = :SPEND
              QUANTITY = :QUANTITY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit#commit_duration
          class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute value
            #
            #   @return [Float]
            required :value, Float

            # @!attribute unit
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::CommitDuration::Unit, nil]
            optional :unit, enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::CommitDuration::Unit }

            # @!method initialize(value:, unit: nil)
            #   Defines the length of the access schedule for each created commit/credit. The
            #   value represents the number of units. Unit defaults to "PERIODS", where the
            #   length of a period is determined by the recurrence_frequency.
            #
            #   @param value [Float]
            #   @param unit [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::CommitDuration::Unit]

            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::CommitDuration#unit
            module Unit
              extend MetronomeSDK::Internal::Type::Enum

              PERIODS = :PERIODS

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # Determines whether the first and last commit will be prorated. If not provided,
          # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit#proration
          module Proration
            extend MetronomeSDK::Internal::Type::Enum

            NONE = :NONE
            FIRST = :FIRST
            LAST = :LAST
            FIRST_AND_LAST = :FIRST_AND_LAST

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit#proration_rounding
          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding::Access, nil]
            optional :access,
                     -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::ProrationRounding::Access }

            # @!method initialize(access: nil)
            #   Optional rounding configuration for prorated recurring credit amounts.
            #
            #   @param access [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding::Access]

            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding#access
            class Access < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute decimal_places
              #   Number of decimal places to round to. Applied directly to the stored monetary
              #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
              #   nearest 100 in the stored unit. For USD, this means rounding to the nearest
              #   dollar).
              #
              #   @return [Float]
              required :decimal_places, Float

              # @!attribute rounding_method
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding::Access}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod]

              # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::ProrationRounding::Access#rounding_method
              module RoundingMethod
                extend MetronomeSDK::Internal::Type::Enum

                HALF_UP = :HALF_UP
                FLOOR = :FLOOR
                CEILING = :CEILING

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end

          # Whether the created commits will use the commit rate or list rate
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_RATE = :COMMIT_RATE
            LIST_RATE = :LIST_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The frequency at which the recurring commits will be created. If not provided: -
          # The commits will be created on the usage invoice frequency. If provided: - The
          # period defined in the duration will correspond to this frequency. - Commits will
          # be created aligned with the recurring commit's starting_at rather than the usage
          # invoice dates. - Daily recurring commits have a limit of one per contract, and
          # are unable to be created with seat-based subscriptions
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit#recurrence_frequency
          module RecurrenceFrequency
            extend MetronomeSDK::Internal::Type::Enum

            MONTHLY = :MONTHLY
            QUARTERLY = :QUARTERLY
            SEMI_ANNUAL = :SEMI_ANNUAL
            ANNUAL = :ANNUAL
            WEEKLY = :WEEKLY
            DAILY = :DAILY

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit#subscription_config
          class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute apply_seat_increase_config
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig]
            required :apply_seat_increase_config,
                     -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig }

            # @!attribute subscription_id
            #   ID of the subscription to configure on the recurring commit/credit.
            #
            #   @return [String]
            required :subscription_id, String

            # @!attribute access_policy
            #   Controls when a customer can access recurring commit or credit child balances
            #   when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
            #   each balance after payment for its billing period.
            #   `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
            #   payment.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy, nil]
            optional :access_policy,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy }

            # @!attribute allocation
            #   If set to POOLED, allocation added per seat is pooled across the account. If set
            #   to INDIVIDUAL, each seat in the subscription will have its own allocation.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::Allocation, nil]
            optional :allocation,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::Allocation }

            # @!method initialize(apply_seat_increase_config:, subscription_id:, access_policy: nil, allocation: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig}
            #   for more details.
            #
            #   Attach a subscription to the recurring commit/credit.
            #
            #   @param apply_seat_increase_config [MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig]
            #
            #   @param subscription_id [String] ID of the subscription to configure on the recurring commit/credit.
            #
            #   @param access_policy [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh
            #
            #   @param allocation [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig::Allocation] If set to POOLED, allocation added per seat is pooled across the account. If set

            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig#apply_seat_increase_config
            class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute is_prorated
              #   Indicates whether a mid-period seat increase should be prorated.
              #
              #   @return [Boolean]
              required :is_prorated, MetronomeSDK::Internal::Type::Boolean

              # @!method initialize(is_prorated:)
              #   @param is_prorated [Boolean] Indicates whether a mid-period seat increase should be prorated.
            end

            # Controls when a customer can access recurring commit or credit child balances
            # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
            # each balance after payment for its billing period.
            # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
            # payment.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig#access_policy
            module AccessPolicy
              extend MetronomeSDK::Internal::Type::Enum

              BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
              INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # If set to POOLED, allocation added per seat is pooled across the account. If set
            # to INDIVIDUAL, each seat in the subscription will have its own allocation.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::RecurringCredit::SubscriptionConfig#allocation
            module Allocation
              extend MetronomeSDK::Internal::Type::Enum

              INDIVIDUAL = :INDIVIDUAL
              POOLED = :POOLED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class ResellerRoyalty < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute fraction
          #
          #   @return [Float]
          required :fraction, Float

          # @!attribute netsuite_reseller_id
          #
          #   @return [String]
          required :netsuite_reseller_id, String

          # @!attribute reseller_type
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty::ResellerType]
          required :reseller_type,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::ResellerRoyalty::ResellerType }

          # @!attribute starting_at
          #
          #   @return [Time]
          required :starting_at, Time

          # @!attribute applicable_product_ids
          #   Must provide at least one of applicable_product_ids or applicable_product_tags.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute applicable_product_tags
          #   Must provide at least one of applicable_product_ids or applicable_product_tags.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute aws_options
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty::AwsOptions, nil]
          optional :aws_options, -> { MetronomeSDK::V1::ContractCreateParams::ResellerRoyalty::AwsOptions }

          # @!attribute ending_before
          #
          #   @return [Time, nil]
          optional :ending_before, Time

          # @!attribute gcp_options
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty::GcpOptions, nil]
          optional :gcp_options, -> { MetronomeSDK::V1::ContractCreateParams::ResellerRoyalty::GcpOptions }

          # @!attribute reseller_contract_value
          #
          #   @return [Float, nil]
          optional :reseller_contract_value, Float

          # @!method initialize(fraction:, netsuite_reseller_id:, reseller_type:, starting_at:, applicable_product_ids: nil, applicable_product_tags: nil, aws_options: nil, ending_before: nil, gcp_options: nil, reseller_contract_value: nil)
          #   @param fraction [Float]
          #
          #   @param netsuite_reseller_id [String]
          #
          #   @param reseller_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty::ResellerType]
          #
          #   @param starting_at [Time]
          #
          #   @param applicable_product_ids [Array<String>] Must provide at least one of applicable_product_ids or applicable_product_tags.
          #
          #   @param applicable_product_tags [Array<String>] Must provide at least one of applicable_product_ids or applicable_product_tags.
          #
          #   @param aws_options [MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty::AwsOptions]
          #
          #   @param ending_before [Time]
          #
          #   @param gcp_options [MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty::GcpOptions]
          #
          #   @param reseller_contract_value [Float]

          # @see MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty#reseller_type
          module ResellerType
            extend MetronomeSDK::Internal::Type::Enum

            AWS = :AWS
            AWS_PRO_SERVICE = :AWS_PRO_SERVICE
            GCP = :GCP
            GCP_PRO_SERVICE = :GCP_PRO_SERVICE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty#aws_options
          class AwsOptions < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute aws_account_number
            #
            #   @return [String, nil]
            optional :aws_account_number, String

            # @!attribute aws_offer_id
            #
            #   @return [String, nil]
            optional :aws_offer_id, String

            # @!attribute aws_payer_reference_id
            #
            #   @return [String, nil]
            optional :aws_payer_reference_id, String

            # @!method initialize(aws_account_number: nil, aws_offer_id: nil, aws_payer_reference_id: nil)
            #   @param aws_account_number [String]
            #   @param aws_offer_id [String]
            #   @param aws_payer_reference_id [String]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::ResellerRoyalty#gcp_options
          class GcpOptions < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute gcp_account_id
            #
            #   @return [String, nil]
            optional :gcp_account_id, String

            # @!attribute gcp_offer_id
            #
            #   @return [String, nil]
            optional :gcp_offer_id, String

            # @!method initialize(gcp_account_id: nil, gcp_offer_id: nil)
            #   @param gcp_account_id [String]
            #   @param gcp_offer_id [String]
          end
        end

        class RevenueSystemConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute delivery_method
          #   How revenue recognition records should be delivered to the revenue system. Do
          #   not specify if using revenue_system_configuration_id.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration::DeliveryMethod, nil]
          optional :delivery_method,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::RevenueSystemConfiguration::DeliveryMethod }

          # @!attribute provider
          #   The system that is providing services for revenue recognition. Do not specify if
          #   using revenue_system_configuration_id.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration::Provider, nil]
          optional :provider,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::RevenueSystemConfiguration::Provider }

          # @!attribute revenue_system_configuration_id
          #   The Metronome ID of the revenue system configuration. Use when a customer has
          #   multiple configurations with the same provider and delivery method. Otherwise,
          #   specify the provider and delivery_method.
          #
          #   @return [String, nil]
          optional :revenue_system_configuration_id, String

          # @!method initialize(delivery_method: nil, provider: nil, revenue_system_configuration_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration} for
          #   more details.
          #
          #   The revenue system configuration associated with a contract. Provide either an
          #   ID or the provider and delivery method.
          #
          #   @param delivery_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration::DeliveryMethod] How revenue recognition records should be delivered to the revenue system. Do no
          #
          #   @param provider [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration::Provider] The system that is providing services for revenue recognition. Do not specify if
          #
          #   @param revenue_system_configuration_id [String] The Metronome ID of the revenue system configuration. Use when a customer has mu

          # How revenue recognition records should be delivered to the revenue system. Do
          # not specify if using revenue_system_configuration_id.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration#delivery_method
          module DeliveryMethod
            extend MetronomeSDK::Internal::Type::Enum

            DIRECT_TO_BILLING_PROVIDER = :direct_to_billing_provider

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The system that is providing services for revenue recognition. Do not specify if
          # using revenue_system_configuration_id.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::RevenueSystemConfiguration#provider
          module Provider
            extend MetronomeSDK::Internal::Type::Enum

            NETSUITE = :netsuite

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute schedule
          #   Must provide either schedule_items or recurring_schedule.
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule]
          required :schedule, -> { MetronomeSDK::V1::ContractCreateParams::ScheduledCharge::Schedule }

          # @!attribute custom_fields
          #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute name
          #   displayed on invoices
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute netsuite_sales_order_id
          #   This field's availability is dependent on your client's configuration.
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String

          # @!method initialize(product_id:, schedule:, custom_fields: nil, name: nil, netsuite_sales_order_id: nil)
          #   @param product_id [String]
          #
          #   @param schedule [MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule] Must provide either schedule_items or recurring_schedule.
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param name [String] displayed on invoices
          #
          #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.

          # @see MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge#schedule
          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute credit_type_id
            #   Defaults to USD (cents) if not passed.
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!attribute do_not_invoice
            #   This field is only applicable to commit invoice schedules. If true, this
            #   schedule will not generate an invoice.
            #
            #   @return [Boolean, nil]
            optional :do_not_invoice, MetronomeSDK::Internal::Type::Boolean

            # @!attribute quantity_to_fiat_conversion_rate
            #   Positive conversion rate from unused quantity units to the invoice currency.
            #   Must be greater than zero; zero-rate postpaid settlement is not supported.
            #   Required when adding quantity postpaid commits. Specify invoice amount or both
            #   unit_price and quantity; the invoice total must equal access quantity times this
            #   rate.
            #
            #   @return [Float, nil]
            optional :quantity_to_fiat_conversion_rate, Float

            # @!attribute recurring_schedule
            #   Enter the unit price and quantity for the charge or instead only send the
            #   amount. If amount is sent, the unit price is assumed to be the amount and
            #   quantity is inferred to be 1.
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule, nil]
            optional :recurring_schedule,
                     -> { MetronomeSDK::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule }

            # @!attribute schedule_items
            #   Either provide amount or provide both unit_price and quantity.
            #
            #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::ScheduleItem>, nil]
            optional :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::ScheduledCharge::Schedule::ScheduleItem] }

            # @!method initialize(credit_type_id: nil, do_not_invoice: nil, quantity_to_fiat_conversion_rate: nil, recurring_schedule: nil, schedule_items: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule} for
            #   more details.
            #
            #   Must provide either schedule_items or recurring_schedule.
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed.
            #
            #   @param do_not_invoice [Boolean] This field is only applicable to commit invoice schedules. If true, this schedul
            #
            #   @param quantity_to_fiat_conversion_rate [Float] Positive conversion rate from unused quantity units to the invoice currency. Mus
            #
            #   @param recurring_schedule [MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule] Enter the unit price and quantity for the charge or instead only send the amount
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::ScheduleItem>] Either provide amount or provide both unit_price and quantity.

            # @see MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule#recurring_schedule
            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount_distribution
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule::AmountDistribution]
              required :amount_distribution,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule::AmountDistribution }

              # @!attribute ending_before
              #   RFC 3339 timestamp (exclusive).
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule::Frequency]
              required :frequency,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule::Frequency }

              # @!attribute starting_at
              #   RFC 3339 timestamp (inclusive).
              #
              #   @return [Time]
              required :starting_at, Time

              # @!attribute amount
              #   Amount for the charge. Can be provided instead of unit_price and quantity. If
              #   amount is sent, the unit_price is assumed to be the amount and quantity is
              #   inferred to be 1.
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #   Quantity for the charge. Will be multiplied by unit_price to determine the
              #   amount and must be specified with unit_price. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute unit_price
              #   Unit price for the charge. Will be multiplied by quantity to determine the
              #   amount and must be specified with quantity. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(amount_distribution:, ending_before:, frequency:, starting_at:, amount: nil, quantity: nil, unit_price: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule}
              #   for more details.
              #
              #   Enter the unit price and quantity for the charge or instead only send the
              #   amount. If amount is sent, the unit price is assumed to be the amount and
              #   quantity is inferred to be 1.
              #
              #   @param amount_distribution [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule::AmountDistribution]
              #
              #   @param ending_before [Time] RFC 3339 timestamp (exclusive).
              #
              #   @param frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule::Frequency]
              #
              #   @param starting_at [Time] RFC 3339 timestamp (inclusive).
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun

              # @see MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule#amount_distribution
              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                DIVIDED = :DIVIDED
                DIVIDED_ROUNDED = :DIVIDED_ROUNDED
                EACH = :EACH

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::RecurringSchedule#frequency
              module Frequency
                extend MetronomeSDK::Internal::Type::Enum

                MONTHLY = :MONTHLY
                QUARTERLY = :QUARTERLY
                SEMI_ANNUAL = :SEMI_ANNUAL
                ANNUAL = :ANNUAL

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute timestamp
              #   timestamp of the scheduled event
              #
              #   @return [Time]
              required :timestamp, Time

              # @!attribute amount
              #   Amount for the charge. Can be provided instead of unit_price and quantity. If
              #   amount is sent, the unit_price is assumed to be the amount and quantity is
              #   inferred to be 1.
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #   Quantity for the charge. Will be multiplied by unit_price to determine the
              #   amount and must be specified with unit_price. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute unit_price
              #   Unit price for the charge. Will be multiplied by quantity to determine the
              #   amount and must be specified with quantity. If specified amount cannot be
              #   provided.
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(timestamp:, amount: nil, quantity: nil, unit_price: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::ScheduledCharge::Schedule::ScheduleItem}
              #   for more details.
              #
              #   @param timestamp [Time] timestamp of the scheduled event
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun
            end
          end
        end

        # Determines which scheduled and commit charges to consolidate onto the Contract's
        # usage invoice. The charge's `timestamp` must match the usage invoice's
        # `ending_before` date for consolidation to occur. This field cannot be modified
        # after a Contract has been created. If this field is omitted, charges will appear
        # on a separate invoice from usage charges.
        #
        # For recurring fixed fees, such as a monthly platform fee, use a
        # [subscription](/guides/pricing-packaging/subscription/provision-your-customer)
        # with `billing_cycle_config.invoice_placement` set to `ON_USAGE_INVOICE` instead
        # of recurring scheduled charges with this field set to `ALL`. Metronome
        # recalculates a subscription's usage invoice line items from the current contract
        # each time it invoices, so the charges stay on the correct usage invoice after
        # contract edits such as end date changes or transitions. Use this field for
        # one-time scheduled charges and commit purchases, which subscriptions can't
        # represent.
        module ScheduledChargesOnUsageInvoices
          extend MetronomeSDK::Internal::Type::Enum

          ALL = :ALL

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class SpendTracker < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute alias_
          #   Human-readable identifier, unique per contract.
          #
          #   @return [String]
          required :alias_, String, api_name: :alias

          # @!attribute applicable_spend_specifiers
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier>]
          required :applicable_spend_specifiers,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier] }

          # @!attribute credit_type_id
          #
          #   @return [String]
          required :credit_type_id, String

          # @!attribute reset_frequency
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ResetFrequency]
          required :reset_frequency,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::SpendTracker::ResetFrequency }

          # @!method initialize(alias_:, applicable_spend_specifiers:, credit_type_id:, reset_frequency:)
          #   @param alias_ [String] Human-readable identifier, unique per contract.
          #
          #   @param applicable_spend_specifiers [Array<MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier>]
          #
          #   @param credit_type_id [String]
          #
          #   @param reset_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ResetFrequency]

          class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute sources
            #
            #   @return [Array<Symbol, MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::Source>]
            required :sources,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[enum: MetronomeSDK::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::Source] }

            # @!attribute spend_type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType]
            required :spend_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType }

            # @!attribute discounted
            #   Filter by whether the spend was discounted. Defaults to ANY if omitted.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted, nil]
            optional :discounted,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted }

            # @!method initialize(sources:, spend_type:, discounted: nil)
            #   @param sources [Array<Symbol, MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::Source>]
            #
            #   @param spend_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType]
            #
            #   @param discounted [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted] Filter by whether the spend was discounted. Defaults to ANY if omitted.

            module Source
              extend MetronomeSDK::Internal::Type::Enum

              THRESHOLD_RECHARGE = :THRESHOLD_RECHARGE
              MANUAL = :MANUAL

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier#spend_type
            module SpendType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_PURCHASE = :COMMIT_PURCHASE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Filter by whether the spend was discounted. Defaults to ANY if omitted.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker::ApplicableSpendSpecifier#discounted
            module Discounted
              extend MetronomeSDK::Internal::Type::Enum

              ANY = :ANY
              DISCOUNTED_ONLY = :DISCOUNTED_ONLY
              UNDISCOUNTED_ONLY = :UNDISCOUNTED_ONLY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::SpendTracker#reset_frequency
          module ResetFrequency
            extend MetronomeSDK::Internal::Type::Enum

            BILLING_PERIOD = :BILLING_PERIOD

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Subscription < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute collection_schedule
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::CollectionSchedule]
          required :collection_schedule,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::Subscription::CollectionSchedule }

          # @!attribute proration
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration]
          required :proration, -> { MetronomeSDK::V1::ContractCreateParams::Subscription::Proration }

          # @!attribute subscription_rate
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SubscriptionRate]
          required :subscription_rate, -> { MetronomeSDK::V1::ContractCreateParams::Subscription::SubscriptionRate }

          # @!attribute billing_cycle_config
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::BillingCycleConfig, nil]
          optional :billing_cycle_config,
                   -> { MetronomeSDK::V1::ContractCreateParams::Subscription::BillingCycleConfig }

          # @!attribute custom_fields
          #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute ending_before
          #   Exclusive end time for the subscription. If not provided, subscription inherits
          #   contract end date.
          #
          #   @return [Time, nil]
          optional :ending_before, Time

          # @!attribute initial_quantity
          #   The initial quantity for the subscription. It must be non-negative value.
          #   Required if quantity_management_mode is QUANTITY_ONLY.
          #
          #   @return [Float, nil]
          optional :initial_quantity, Float

          # @!attribute name
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute payment_gate_config
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig, nil]
          optional :payment_gate_config,
                   -> { MetronomeSDK::V1::ContractCreateParams::Subscription::PaymentGateConfig }

          # @!attribute quantity_management_mode
          #   Determines how the subscription's quantity is controlled. Defaults to
          #   QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
          #   directly on the subscription. `initial_quantity` must be provided with this
          #   option. Compatible with recurring commits/credits that use POOLED allocation.
          #   **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
          #   user_123) to increment and decrement a subscription quantity, rather than
          #   directly providing the quantity. You must use a **SEAT_BASED** subscription to
          #   use a linked recurring credit with an allocation per seat. `seat_config` must be
          #   provided with this option.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::QuantityManagementMode, nil]
          optional :quantity_management_mode,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::Subscription::QuantityManagementMode }

          # @!attribute seat_config
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SeatConfig, nil]
          optional :seat_config, -> { MetronomeSDK::V1::ContractCreateParams::Subscription::SeatConfig }

          # @!attribute starting_at
          #   Inclusive start time for the subscription. If not provided, defaults to contract
          #   start date
          #
          #   @return [Time, nil]
          optional :starting_at, Time

          # @!attribute temporary_id
          #   A temporary ID used to reference the subscription in recurring commit/credit
          #   subscription configs created within the same payload.
          #
          #   @return [String, nil]
          optional :temporary_id, String

          # @!method initialize(collection_schedule:, proration:, subscription_rate:, billing_cycle_config: nil, custom_fields: nil, description: nil, ending_before: nil, initial_quantity: nil, name: nil, payment_gate_config: nil, quantity_management_mode: nil, seat_config: nil, starting_at: nil, temporary_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::Subscription} for more details.
          #
          #   @param collection_schedule [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::CollectionSchedule]
          #
          #   @param proration [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration]
          #
          #   @param subscription_rate [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SubscriptionRate]
          #
          #   @param billing_cycle_config [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::BillingCycleConfig]
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param description [String]
          #
          #   @param ending_before [Time] Exclusive end time for the subscription. If not provided, subscription inherits
          #
          #   @param initial_quantity [Float] The initial quantity for the subscription. It must be non-negative value. Requir
          #
          #   @param name [String]
          #
          #   @param payment_gate_config [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig]
          #
          #   @param quantity_management_mode [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::QuantityManagementMode] Determines how the subscription's quantity is controlled. Defaults to QUANTITY_O
          #
          #   @param seat_config [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SeatConfig]
          #
          #   @param starting_at [Time] Inclusive start time for the subscription. If not provided, defaults to contract
          #
          #   @param temporary_id [String] A temporary ID used to reference the subscription in recurring commit/credit sub

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription#collection_schedule
          module CollectionSchedule
            extend MetronomeSDK::Internal::Type::Enum

            ADVANCE = :ADVANCE
            ARREARS = :ARREARS

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription#proration
          class Proration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute invoice_behavior
            #   Indicates how mid-period quantity adjustments are invoiced.
            #   **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
            #   quantity increase will be billed immediately on the scheduled date.
            #   **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
            #   in-arrears at the end of the period.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration::InvoiceBehavior, nil]
            optional :invoice_behavior,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Subscription::Proration::InvoiceBehavior }

            # @!attribute is_prorated
            #   Indicates if the partial period will be prorated or charged a full amount.
            #
            #   @return [Boolean, nil]
            optional :is_prorated, MetronomeSDK::Internal::Type::Boolean

            # @!attribute rounding
            #
            #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration::Rounding, nil]
            optional :rounding, -> { MetronomeSDK::V1::ContractCreateParams::Subscription::Proration::Rounding }

            # @!method initialize(invoice_behavior: nil, is_prorated: nil, rounding: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration} for
            #   more details.
            #
            #   @param invoice_behavior [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration::InvoiceBehavior] Indicates how mid-period quantity adjustments are invoiced.
            #
            #   @param is_prorated [Boolean] Indicates if the partial period will be prorated or charged a full amount.
            #
            #   @param rounding [MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration::Rounding]

            # Indicates how mid-period quantity adjustments are invoiced.
            # **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
            # quantity increase will be billed immediately on the scheduled date.
            # **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
            # in-arrears at the end of the period.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration#invoice_behavior
            module InvoiceBehavior
              extend MetronomeSDK::Internal::Type::Enum

              BILL_IMMEDIATELY = :BILL_IMMEDIATELY
              BILL_ON_NEXT_COLLECTION_DATE = :BILL_ON_NEXT_COLLECTION_DATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration#rounding
            class Rounding < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute decimal_places
              #   Number of decimal places to round to. Applied directly to the stored monetary
              #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
              #   nearest 100 in the stored unit. For USD, this means rounding to the nearest
              #   dollar).
              #
              #   @return [Float]
              required :decimal_places, Float

              # @!attribute rounding_method
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration::Rounding::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V1::ContractCreateParams::Subscription::Proration::Rounding::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration::Rounding}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration::Rounding::RoundingMethod]

              # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription::Proration::Rounding#rounding_method
              module RoundingMethod
                extend MetronomeSDK::Internal::Type::Enum

                HALF_UP = :HALF_UP
                FLOOR = :FLOOR
                CEILING = :CEILING

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription#subscription_rate
          class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute billing_frequency
            #   Frequency to bill subscription with. Together with product_id, must match
            #   existing rate on the rate card.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SubscriptionRate::BillingFrequency]
            required :billing_frequency,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Subscription::SubscriptionRate::BillingFrequency }

            # @!attribute product_id
            #   Must be subscription type product
            #
            #   @return [String]
            required :product_id, String

            # @!method initialize(billing_frequency:, product_id:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SubscriptionRate}
            #   for more details.
            #
            #   @param billing_frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SubscriptionRate::BillingFrequency] Frequency to bill subscription with. Together with product_id, must match existi
            #
            #   @param product_id [String] Must be subscription type product

            # Frequency to bill subscription with. Together with product_id, must match
            # existing rate on the rate card.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SubscriptionRate#billing_frequency
            module BillingFrequency
              extend MetronomeSDK::Internal::Type::Enum

              MONTHLY = :MONTHLY
              QUARTERLY = :QUARTERLY
              SEMI_ANNUAL = :SEMI_ANNUAL
              ANNUAL = :ANNUAL
              WEEKLY = :WEEKLY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription#billing_cycle_config
          class BillingCycleConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute anchor_date
            #   The date to anchor the billing cycle to. If omitted, defaults to the contract's
            #   usage invoice billing cycle anchor date.
            #
            #   @return [Time, nil]
            optional :anchor_date, Time

            # @!attribute invoice_placement
            #   Controls whether this subscription consolidates onto usage invoices or gets its
            #   own scheduled invoice. Defaults to ON_USAGE_INVOICE if omitted.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::BillingCycleConfig::InvoicePlacement, nil]
            optional :invoice_placement,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Subscription::BillingCycleConfig::InvoicePlacement }

            # @!method initialize(anchor_date: nil, invoice_placement: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Subscription::BillingCycleConfig}
            #   for more details.
            #
            #   @param anchor_date [Time] The date to anchor the billing cycle to. If omitted, defaults to the contract's
            #
            #   @param invoice_placement [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::BillingCycleConfig::InvoicePlacement] Controls whether this subscription consolidates onto usage invoices or gets its

            # Controls whether this subscription consolidates onto usage invoices or gets its
            # own scheduled invoice. Defaults to ON_USAGE_INVOICE if omitted.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription::BillingCycleConfig#invoice_placement
            module InvoicePlacement
              extend MetronomeSDK::Internal::Type::Enum

              ON_SCHEDULED_INVOICE = :ON_SCHEDULED_INVOICE
              ON_USAGE_INVOICE = :ON_USAGE_INVOICE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription#payment_gate_config
          class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute payment_gate_type
            #   Gate access to the subscription based on successful collection of payment.
            #   Select STRIPE for Metronome to facilitate payment via Stripe.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig::PaymentGateType]
            required :payment_gate_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Subscription::PaymentGateConfig::PaymentGateType }

            # @!attribute tax_type
            #   Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            #   not wish Metronome to calculate tax on your behalf. Leaving this field blank
            #   will default to NONE.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig::TaxType, nil]
            optional :tax_type,
                     enum: -> { MetronomeSDK::V1::ContractCreateParams::Subscription::PaymentGateConfig::TaxType }

            # @!method initialize(payment_gate_type:, tax_type: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig}
            #   for more details.
            #
            #   @param payment_gate_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig::PaymentGateType] Gate access to the subscription based on successful collection of payment. Selec
            #
            #   @param tax_type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig::TaxType] Stripe tax is only supported for Stripe payment gateway. Select NONE if you do n

            # Gate access to the subscription based on successful collection of payment.
            # Select STRIPE for Metronome to facilitate payment via Stripe.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig#payment_gate_type
            module PaymentGateType
              extend MetronomeSDK::Internal::Type::Enum

              STRIPE = :STRIPE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            # not wish Metronome to calculate tax on your behalf. Leaving this field blank
            # will default to NONE.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription::PaymentGateConfig#tax_type
            module TaxType
              extend MetronomeSDK::Internal::Type::Enum

              NONE = :NONE
              STRIPE = :STRIPE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # Determines how the subscription's quantity is controlled. Defaults to
          # QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
          # directly on the subscription. `initial_quantity` must be provided with this
          # option. Compatible with recurring commits/credits that use POOLED allocation.
          # **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
          # user_123) to increment and decrement a subscription quantity, rather than
          # directly providing the quantity. You must use a **SEAT_BASED** subscription to
          # use a linked recurring credit with an allocation per seat. `seat_config` must be
          # provided with this option.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription#quantity_management_mode
          module QuantityManagementMode
            extend MetronomeSDK::Internal::Type::Enum

            SEAT_BASED = :SEAT_BASED
            QUANTITY_ONLY = :QUANTITY_ONLY

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Subscription#seat_config
          class SeatConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute initial_seat_ids
            #   The initial assigned seats on this subscription.
            #
            #   @return [Array<String>]
            required :initial_seat_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute seat_group_key
            #   The property name, sent on usage events, that identifies the seat ID associated
            #   with the usage event. For example, the property name might be seat_id or
            #   user_id. The property must be set as a group key on billable metrics and a
            #   presentation/pricing group key on contract products. This allows linked
            #   recurring credits with an allocation per seat to be consumed by only one seat's
            #   usage.
            #
            #   @return [String]
            required :seat_group_key, String

            # @!attribute initial_unassigned_seats
            #   The initial amount of unassigned seats on this subscription.
            #
            #   @return [Float, nil]
            optional :initial_unassigned_seats, Float

            # @!method initialize(initial_seat_ids:, seat_group_key:, initial_unassigned_seats: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Subscription::SeatConfig} for
            #   more details.
            #
            #   @param initial_seat_ids [Array<String>] The initial assigned seats on this subscription.
            #
            #   @param seat_group_key [String] The property name, sent on usage events, that identifies the seat ID associated
            #
            #   @param initial_unassigned_seats [Float] The initial amount of unassigned seats on this subscription.
          end
        end

        class Transition < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute from_contract_id
          #
          #   @return [String]
          required :from_contract_id, String

          # @!attribute type
          #   This field's available values may vary based on your client's configuration.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Transition::Type]
          required :type, enum: -> { MetronomeSDK::V1::ContractCreateParams::Transition::Type }

          # @!attribute future_invoice_behavior
          #
          #   @return [MetronomeSDK::Models::V1::ContractCreateParams::Transition::FutureInvoiceBehavior, nil]
          optional :future_invoice_behavior,
                   -> { MetronomeSDK::V1::ContractCreateParams::Transition::FutureInvoiceBehavior }

          # @!method initialize(from_contract_id:, type:, future_invoice_behavior: nil)
          #   @param from_contract_id [String]
          #
          #   @param type [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Transition::Type] This field's available values may vary based on your client's configuration.
          #
          #   @param future_invoice_behavior [MetronomeSDK::Models::V1::ContractCreateParams::Transition::FutureInvoiceBehavior]

          # This field's available values may vary based on your client's configuration.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::Transition#type
          module Type
            extend MetronomeSDK::Internal::Type::Enum

            RENEWAL = :RENEWAL

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::ContractCreateParams::Transition#future_invoice_behavior
          class FutureInvoiceBehavior < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute trueup
            #   Controls whether future trueup invoices are billed or removed. Default behavior
            #   is AS_IS if not specified.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Transition::FutureInvoiceBehavior::Trueup, nil]
            optional :trueup,
                     enum: -> {
                       MetronomeSDK::V1::ContractCreateParams::Transition::FutureInvoiceBehavior::Trueup
                     },
                     nil?: true

            # @!method initialize(trueup: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::ContractCreateParams::Transition::FutureInvoiceBehavior}
            #   for more details.
            #
            #   @param trueup [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::Transition::FutureInvoiceBehavior::Trueup, nil] Controls whether future trueup invoices are billed or removed. Default behavior

            # Controls whether future trueup invoices are billed or removed. Default behavior
            # is AS_IS if not specified.
            #
            # @see MetronomeSDK::Models::V1::ContractCreateParams::Transition::FutureInvoiceBehavior#trueup
            module Trueup
              extend MetronomeSDK::Internal::Type::Enum

              REMOVE = :REMOVE
              AS_IS = :AS_IS

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class UsageStatementSchedule < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute frequency
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule::Frequency]
          required :frequency,
                   enum: -> { MetronomeSDK::V1::ContractCreateParams::UsageStatementSchedule::Frequency }

          # @!attribute billing_anchor_date
          #   Required when using CUSTOM_DATE. This option lets you set a historical billing
          #   anchor date, aligning future billing cycles with a chosen cadence. For example,
          #   if a contract starts on 2024-09-15 and you set the anchor date to 2024-09-10
          #   with a MONTHLY frequency, the first usage statement will cover 09-15 to 10-10.
          #   Subsequent statements will follow the 10th of each month.
          #
          #   @return [Time, nil]
          optional :billing_anchor_date, Time

          # @!attribute day
          #   If not provided, defaults to the first day of the month.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule::Day, nil]
          optional :day, enum: -> { MetronomeSDK::V1::ContractCreateParams::UsageStatementSchedule::Day }

          # @!attribute invoice_generation_starting_at
          #   The date Metronome should start generating usage invoices. If unspecified,
          #   contract start date will be used. This is useful to set if you want to import
          #   historical invoices via our 'Create Historical Invoices' API rather than having
          #   Metronome automatically generate them.
          #
          #   @return [Time, nil]
          optional :invoice_generation_starting_at, Time

          # @!method initialize(frequency:, billing_anchor_date: nil, day: nil, invoice_generation_starting_at: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule} for
          #   more details.
          #
          #   @param frequency [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule::Frequency]
          #
          #   @param billing_anchor_date [Time] Required when using CUSTOM_DATE. This option lets you set a historical billing a
          #
          #   @param day [Symbol, MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule::Day] If not provided, defaults to the first day of the month.
          #
          #   @param invoice_generation_starting_at [Time] The date Metronome should start generating usage invoices. If unspecified, contr

          # @see MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule#frequency
          module Frequency
            extend MetronomeSDK::Internal::Type::Enum

            MONTHLY = :MONTHLY
            QUARTERLY = :QUARTERLY
            SEMI_ANNUAL = :SEMI_ANNUAL
            ANNUAL = :ANNUAL
            WEEKLY = :WEEKLY

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # If not provided, defaults to the first day of the month.
          #
          # @see MetronomeSDK::Models::V1::ContractCreateParams::UsageStatementSchedule#day
          module Day
            extend MetronomeSDK::Internal::Type::Enum

            FIRST_OF_MONTH = :FIRST_OF_MONTH
            CONTRACT_START = :CONTRACT_START
            CUSTOM_DATE = :CUSTOM_DATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
