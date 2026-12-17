# frozen_string_literal: true

module MetronomeSDK
  module Models
    class ContractV2 < MetronomeSDK::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute commits
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::Commit>]
      required :commits, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::Commit] }

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute created_by
      #
      #   @return [String]
      required :created_by, String

      # @!attribute customer_id
      #
      #   @return [String]
      required :customer_id, String

      # @!attribute overrides
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::Override>]
      required :overrides, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::Override] }

      # @!attribute scheduled_charges
      #
      #   @return [Array<MetronomeSDK::Models::ScheduledCharge>]
      required :scheduled_charges, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ScheduledCharge] }

      # @!attribute starting_at
      #
      #   @return [Time]
      required :starting_at, Time

      # @!attribute transitions
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::Transition>]
      required :transitions, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::Transition] }

      # @!attribute usage_filter
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::UsageFilter>]
      required :usage_filter,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::UsageFilter] }

      # @!attribute usage_statement_schedule
      #
      #   @return [MetronomeSDK::Models::ContractV2::UsageStatementSchedule]
      required :usage_statement_schedule, -> { MetronomeSDK::ContractV2::UsageStatementSchedule }

      # @!attribute archived_at
      #
      #   @return [Time, nil]
      optional :archived_at, Time

      # @!attribute billing_provider_configuration_schedule
      #   The schedule of billing provider configuration changes on the contract, ordered
      #   by effective_at ascending.
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule>, nil]
      optional :billing_provider_configuration_schedule,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule] }

      # @!attribute credits
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::Credit>, nil]
      optional :credits, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::Credit] }

      # @!attribute custom_fields
      #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

      # @!attribute customer_billing_provider_configuration
      #
      #   @return [MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration, nil]
      optional :customer_billing_provider_configuration,
               -> { MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration }

      # @!attribute discounts
      #   This field's availability is dependent on your client's configuration.
      #
      #   @return [Array<MetronomeSDK::Models::Discount>, nil]
      optional :discounts, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Discount] }

      # @!attribute ending_before
      #
      #   @return [Time, nil]
      optional :ending_before, Time

      # @!attribute has_more
      #   Indicates whether there are more items than the limit for this endpoint. Use the
      #   respective list endpoints to get the full lists.
      #
      #   @return [MetronomeSDK::Models::ContractV2::HasMore, nil]
      optional :has_more, -> { MetronomeSDK::ContractV2::HasMore }

      # @!attribute hierarchy_configuration
      #   Either a **parent** configuration with a list of children or a **child**
      #   configuration with a single parent.
      #
      #   @return [MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2, nil]
      optional :hierarchy_configuration, union: -> { MetronomeSDK::ContractV2::HierarchyConfiguration }

      # @!attribute multiplier_override_prioritization
      #   Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
      #   prices automatically. EXPLICIT prioritization requires specifying priorities for
      #   each multiplier; the one with the lowest priority value will be prioritized
      #   first.
      #
      #   @return [Symbol, MetronomeSDK::Models::ContractV2::MultiplierOverridePrioritization, nil]
      optional :multiplier_override_prioritization,
               enum: -> { MetronomeSDK::ContractV2::MultiplierOverridePrioritization }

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

      # @!attribute prepaid_balance_threshold_configuration
      #
      #   @return [MetronomeSDK::Models::PrepaidBalanceThresholdConfigurationV2, nil]
      optional :prepaid_balance_threshold_configuration,
               -> { MetronomeSDK::PrepaidBalanceThresholdConfigurationV2 }

      # @!attribute priority
      #   Priority of the contract.
      #
      #   @return [Float, nil]
      optional :priority, Float

      # @!attribute professional_services
      #   This field's availability is dependent on your client's configuration.
      #
      #   @return [Array<MetronomeSDK::Models::ProService>, nil]
      optional :professional_services, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ProService] }

      # @!attribute rate_card_id
      #
      #   @return [String, nil]
      optional :rate_card_id, String

      # @!attribute recurring_commits
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::RecurringCommit>, nil]
      optional :recurring_commits,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::RecurringCommit] }

      # @!attribute recurring_credits
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::RecurringCredit>, nil]
      optional :recurring_credits,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::RecurringCredit] }

      # @!attribute reseller_royalties
      #   This field's availability is dependent on your client's configuration.
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::ResellerRoyalty>, nil]
      optional :reseller_royalties,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::ResellerRoyalty] }

      # @!attribute revenue_system_configuration_schedule
      #   The schedule of revenue system configuration changes on the contract, ordered by
      #   effective_at ascending.
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule>, nil]
      optional :revenue_system_configuration_schedule,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule] }

      # @!attribute salesforce_opportunity_id
      #   This field's availability is dependent on your client's configuration.
      #
      #   @return [String, nil]
      optional :salesforce_opportunity_id, String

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
      #   @return [Symbol, MetronomeSDK::Models::ContractV2::ScheduledChargesOnUsageInvoices, nil]
      optional :scheduled_charges_on_usage_invoices,
               enum: -> { MetronomeSDK::ContractV2::ScheduledChargesOnUsageInvoices }

      # @!attribute spend_threshold_configuration
      #
      #   @return [MetronomeSDK::Models::SpendThresholdConfigurationV2, nil]
      optional :spend_threshold_configuration, -> { MetronomeSDK::SpendThresholdConfigurationV2 }

      # @!attribute spend_trackers
      #   Spend trackers attached to this contract.
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::SpendTracker>, nil]
      optional :spend_trackers,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::SpendTracker] }

      # @!attribute subscriptions
      #   List of subscriptions on the contract.
      #
      #   @return [Array<MetronomeSDK::Models::ContractV2::Subscription>, nil]
      optional :subscriptions,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::Subscription] }

      # @!attribute total_contract_value
      #
      #   @return [Float, nil]
      optional :total_contract_value, Float

      # @!attribute uniqueness_key
      #   Optional uniqueness key to prevent duplicate contract creations.
      #
      #   @return [String, nil]
      optional :uniqueness_key, String

      # @!method initialize(id:, commits:, created_at:, created_by:, customer_id:, overrides:, scheduled_charges:, starting_at:, transitions:, usage_filter:, usage_statement_schedule:, archived_at: nil, billing_provider_configuration_schedule: nil, credits: nil, custom_fields: nil, customer_billing_provider_configuration: nil, discounts: nil, ending_before: nil, has_more: nil, hierarchy_configuration: nil, multiplier_override_prioritization: nil, name: nil, net_payment_terms_days: nil, netsuite_sales_order_id: nil, prepaid_balance_threshold_configuration: nil, priority: nil, professional_services: nil, rate_card_id: nil, recurring_commits: nil, recurring_credits: nil, reseller_royalties: nil, revenue_system_configuration_schedule: nil, salesforce_opportunity_id: nil, scheduled_charges_on_usage_invoices: nil, spend_threshold_configuration: nil, spend_trackers: nil, subscriptions: nil, total_contract_value: nil, uniqueness_key: nil)
      #   Some parameter documentations has been truncated, see
      #   {MetronomeSDK::Models::ContractV2} for more details.
      #
      #   @param id [String]
      #
      #   @param commits [Array<MetronomeSDK::Models::ContractV2::Commit>]
      #
      #   @param created_at [Time]
      #
      #   @param created_by [String]
      #
      #   @param customer_id [String]
      #
      #   @param overrides [Array<MetronomeSDK::Models::ContractV2::Override>]
      #
      #   @param scheduled_charges [Array<MetronomeSDK::Models::ScheduledCharge>]
      #
      #   @param starting_at [Time]
      #
      #   @param transitions [Array<MetronomeSDK::Models::ContractV2::Transition>]
      #
      #   @param usage_filter [Array<MetronomeSDK::Models::ContractV2::UsageFilter>]
      #
      #   @param usage_statement_schedule [MetronomeSDK::Models::ContractV2::UsageStatementSchedule]
      #
      #   @param archived_at [Time]
      #
      #   @param billing_provider_configuration_schedule [Array<MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule>] The schedule of billing provider configuration changes on the contract, ordered
      #
      #   @param credits [Array<MetronomeSDK::Models::ContractV2::Credit>]
      #
      #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
      #
      #   @param customer_billing_provider_configuration [MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration]
      #
      #   @param discounts [Array<MetronomeSDK::Models::Discount>] This field's availability is dependent on your client's configuration.
      #
      #   @param ending_before [Time]
      #
      #   @param has_more [MetronomeSDK::Models::ContractV2::HasMore] Indicates whether there are more items than the limit for this endpoint. Use the
      #
      #   @param hierarchy_configuration [MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2] Either a **parent** configuration with a list of children or a **child** configu
      #
      #   @param multiplier_override_prioritization [Symbol, MetronomeSDK::Models::ContractV2::MultiplierOverridePrioritization] Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list price
      #
      #   @param name [String]
      #
      #   @param net_payment_terms_days [Float]
      #
      #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
      #
      #   @param prepaid_balance_threshold_configuration [MetronomeSDK::Models::PrepaidBalanceThresholdConfigurationV2]
      #
      #   @param priority [Float] Priority of the contract.
      #
      #   @param professional_services [Array<MetronomeSDK::Models::ProService>] This field's availability is dependent on your client's configuration.
      #
      #   @param rate_card_id [String]
      #
      #   @param recurring_commits [Array<MetronomeSDK::Models::ContractV2::RecurringCommit>]
      #
      #   @param recurring_credits [Array<MetronomeSDK::Models::ContractV2::RecurringCredit>]
      #
      #   @param reseller_royalties [Array<MetronomeSDK::Models::ContractV2::ResellerRoyalty>] This field's availability is dependent on your client's configuration.
      #
      #   @param revenue_system_configuration_schedule [Array<MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule>] The schedule of revenue system configuration changes on the contract, ordered by
      #
      #   @param salesforce_opportunity_id [String] This field's availability is dependent on your client's configuration.
      #
      #   @param scheduled_charges_on_usage_invoices [Symbol, MetronomeSDK::Models::ContractV2::ScheduledChargesOnUsageInvoices] Determines which scheduled and commit charges to consolidate onto the Contract's
      #
      #   @param spend_threshold_configuration [MetronomeSDK::Models::SpendThresholdConfigurationV2]
      #
      #   @param spend_trackers [Array<MetronomeSDK::Models::ContractV2::SpendTracker>] Spend trackers attached to this contract.
      #
      #   @param subscriptions [Array<MetronomeSDK::Models::ContractV2::Subscription>] List of subscriptions on the contract.
      #
      #   @param total_contract_value [Float]
      #
      #   @param uniqueness_key [String] Optional uniqueness key to prevent duplicate contract creations.

      class Commit < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #   Timestamp of when the commit was created.
        #
        #   - Recurring commits: latter of commit service period date and parent commit
        #     start date
        #   - Rollover commits: when the new contract started
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute product
        #
        #   @return [MetronomeSDK::Models::ContractV2::Commit::Product]
        required :product, -> { MetronomeSDK::ContractV2::Commit::Product }

        # @!attribute type
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Type]
        required :type, enum: -> { MetronomeSDK::ContractV2::Commit::Type }

        # @!attribute access_schedule
        #   The schedule that the customer will gain access to the credits purposed with
        #   this commit.
        #
        #   @return [MetronomeSDK::Models::ScheduleDuration, nil]
        optional :access_schedule, -> { MetronomeSDK::ScheduleDuration }

        # @!attribute applicable_contract_ids
        #
        #   @return [Array<String>, nil]
        optional :applicable_contract_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute applicable_product_ids
        #
        #   @return [Array<String>, nil]
        optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute applicable_product_tags
        #
        #   @return [Array<String>, nil]
        optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute archived_at
        #
        #   @return [Time, nil]
        optional :archived_at, Time

        # @!attribute balance
        #   The current balance of the credit or commit. This balance reflects the amount of
        #   credit or commit that the customer has access to use at this moment - thus,
        #   expired and upcoming credit or commit segments contribute 0 to the balance. The
        #   balance will match the sum of all ledger entries with the exception of the case
        #   where the sum of negative manual ledger entries exceeds the positive amount
        #   remaining on the credit or commit - in that case, the balance will be 0. All
        #   manual ledger entries associated with active credit or commit segments are
        #   included in the balance, including future-dated manual ledger entries.
        #
        #   @return [Float, nil]
        optional :balance, Float

        # @!attribute contract
        #
        #   @return [MetronomeSDK::Models::ContractV2::Commit::Contract, nil]
        optional :contract, -> { MetronomeSDK::ContractV2::Commit::Contract }

        # @!attribute cost_basis
        #   The ratio of the amount paid for the commit to the amount of credit granted.
        #
        #   @return [Float, nil]
        optional :cost_basis, Float

        # @!attribute created_by
        #   The actor who created this commit. Omitted for system-generated commits such as
        #   recurring commits, rollover commits, and threshold commits.
        #
        #   @return [String, nil]
        optional :created_by, String

        # @!attribute custom_fields
        #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

        # @!attribute description
        #
        #   @return [String, nil]
        optional :description, String

        # @!attribute hierarchy_configuration
        #   Optional configuration for commit hierarchy access control
        #
        #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
        optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

        # @!attribute invoice_contract
        #   The contract that this commit will be billed on.
        #
        #   @return [MetronomeSDK::Models::ContractV2::Commit::InvoiceContract, nil]
        optional :invoice_contract, -> { MetronomeSDK::ContractV2::Commit::InvoiceContract }

        # @!attribute invoice_schedule
        #   The schedule that the customer will be invoiced for this commit.
        #
        #   @return [MetronomeSDK::Models::SchedulePointInTime, nil]
        optional :invoice_schedule, -> { MetronomeSDK::SchedulePointInTime }

        # @!attribute ledger
        #   A list of ordered events that impact the balance of a commit. For example, an
        #   invoice deduction or a rollover.
        #
        #   @return [Array<MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry>, nil]
        optional :ledger,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[union: MetronomeSDK::ContractV2::Commit::Ledger] }

        # @!attribute name
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute netsuite_sales_order_id
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [String, nil]
        optional :netsuite_sales_order_id, String

        # @!attribute priority
        #   If multiple credits or commits are applicable, the one with the lower priority
        #   will apply first.
        #
        #   @return [Float, nil]
        optional :priority, Float

        # @!attribute rate_type
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::RateType, nil]
        optional :rate_type, enum: -> { MetronomeSDK::ContractV2::Commit::RateType }

        # @!attribute recurring_commit_id
        #   The ID of the recurring commit that created this commit
        #
        #   @return [String, nil]
        optional :recurring_commit_id, String

        # @!attribute rolled_over_from
        #
        #   @return [MetronomeSDK::Models::ContractV2::Commit::RolledOverFrom, nil]
        optional :rolled_over_from, -> { MetronomeSDK::ContractV2::Commit::RolledOverFrom }

        # @!attribute rollover_fraction
        #
        #   @return [Float, nil]
        optional :rollover_fraction, Float

        # @!attribute salesforce_opportunity_id
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [String, nil]
        optional :salesforce_opportunity_id, String

        # @!attribute specifiers
        #   List of filters that determine what kind of customer usage draws down a commit
        #   or credit. A customer's usage needs to meet the condition of at least one of the
        #   specifiers to contribute to a commit's or credit's drawdown.
        #
        #   @return [Array<MetronomeSDK::Models::CommitSpecifier>, nil]
        optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifier] }

        # @!attribute spend_tracker_attributes
        #   Optional attributes controlling how this commit interacts with spend trackers.
        #
        #   @return [MetronomeSDK::Models::ContractV2::Commit::SpendTrackerAttributes, nil]
        optional :spend_tracker_attributes, -> { MetronomeSDK::ContractV2::Commit::SpendTrackerAttributes }

        # @!attribute subscription_config
        #   Attach a subscription to the recurring commit/credit.
        #
        #   @return [MetronomeSDK::Models::RecurringCommitSubscriptionConfig, nil]
        optional :subscription_config, -> { MetronomeSDK::RecurringCommitSubscriptionConfig }

        # @!method initialize(id:, created_at:, product:, type:, access_schedule: nil, applicable_contract_ids: nil, applicable_product_ids: nil, applicable_product_tags: nil, archived_at: nil, balance: nil, contract: nil, cost_basis: nil, created_by: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, invoice_contract: nil, invoice_schedule: nil, ledger: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, rate_type: nil, recurring_commit_id: nil, rolled_over_from: nil, rollover_fraction: nil, salesforce_opportunity_id: nil, specifiers: nil, spend_tracker_attributes: nil, subscription_config: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::Commit} for more details.
        #
        #   @param id [String]
        #
        #   @param created_at [Time] Timestamp of when the commit was created.
        #
        #   @param product [MetronomeSDK::Models::ContractV2::Commit::Product]
        #
        #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Type]
        #
        #   @param access_schedule [MetronomeSDK::Models::ScheduleDuration] The schedule that the customer will gain access to the credits purposed with thi
        #
        #   @param applicable_contract_ids [Array<String>]
        #
        #   @param applicable_product_ids [Array<String>]
        #
        #   @param applicable_product_tags [Array<String>]
        #
        #   @param archived_at [Time]
        #
        #   @param balance [Float] The current balance of the credit or commit. This balance reflects the amount of
        #
        #   @param contract [MetronomeSDK::Models::ContractV2::Commit::Contract]
        #
        #   @param cost_basis [Float] The ratio of the amount paid for the commit to the amount of credit granted.
        #
        #   @param created_by [String] The actor who created this commit. Omitted for system-generated commits such as
        #
        #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @param description [String]
        #
        #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for commit hierarchy access control
        #
        #   @param invoice_contract [MetronomeSDK::Models::ContractV2::Commit::InvoiceContract] The contract that this commit will be billed on.
        #
        #   @param invoice_schedule [MetronomeSDK::Models::SchedulePointInTime] The schedule that the customer will be invoiced for this commit.
        #
        #   @param ledger [Array<MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry>] A list of ordered events that impact the balance of a commit. For example, an in
        #
        #   @param name [String]
        #
        #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
        #
        #   @param priority [Float] If multiple credits or commits are applicable, the one with the lower priority w
        #
        #   @param rate_type [Symbol, MetronomeSDK::Models::ContractV2::Commit::RateType]
        #
        #   @param recurring_commit_id [String] The ID of the recurring commit that created this commit
        #
        #   @param rolled_over_from [MetronomeSDK::Models::ContractV2::Commit::RolledOverFrom]
        #
        #   @param rollover_fraction [Float]
        #
        #   @param salesforce_opportunity_id [String] This field's availability is dependent on your client's configuration.
        #
        #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
        #
        #   @param spend_tracker_attributes [MetronomeSDK::Models::ContractV2::Commit::SpendTrackerAttributes] Optional attributes controlling how this commit interacts with spend trackers.
        #
        #   @param subscription_config [MetronomeSDK::Models::RecurringCommitSubscriptionConfig] Attach a subscription to the recurring commit/credit.

        # @see MetronomeSDK::Models::ContractV2::Commit#product
        class Product < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!method initialize(id:, name:)
          #   @param id [String]
          #   @param name [String]
        end

        # @see MetronomeSDK::Models::ContractV2::Commit#type
        module Type
          extend MetronomeSDK::Internal::Type::Enum

          PREPAID = :PREPAID
          POSTPAID = :POSTPAID

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::Commit#contract
        class Contract < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        # @see MetronomeSDK::Models::ContractV2::Commit#invoice_contract
        class InvoiceContract < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   The contract that this commit will be billed on.
          #
          #   @param id [String]
        end

        module Ledger
          extend MetronomeSDK::Internal::Type::Union

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry }

          class PrepaidCommitSegmentStartLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type }

            # @!method initialize(amount:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID_COMMIT_SEGMENT_START = :PREPAID_COMMIT_SEGMENT_START

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PrepaidCommitAutomatedInvoiceDeductionLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute invoice_id
            #
            #   @return [String]
            required :invoice_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type }

            # @!attribute contract_id
            #
            #   @return [String, nil]
            optional :contract_id, String

            # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
            #   @param amount [Float]
            #   @param invoice_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type]
            #   @param contract_id [String]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID_COMMIT_AUTOMATED_INVOICE_DEDUCTION = :PREPAID_COMMIT_AUTOMATED_INVOICE_DEDUCTION

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PrepaidCommitRolloverLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute new_contract_id
            #
            #   @return [String]
            required :new_contract_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type }

            # @!method initialize(amount:, new_contract_id:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param new_contract_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID_COMMIT_ROLLOVER = :PREPAID_COMMIT_ROLLOVER

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PrepaidCommitExpirationLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type }

            # @!method initialize(amount:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID_COMMIT_EXPIRATION = :PREPAID_COMMIT_EXPIRATION

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PrepaidCommitCanceledLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute invoice_id
            #
            #   @return [String]
            required :invoice_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type }

            # @!attribute contract_id
            #
            #   @return [String, nil]
            optional :contract_id, String

            # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
            #   @param amount [Float]
            #   @param invoice_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type]
            #   @param contract_id [String]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID_COMMIT_CANCELED = :PREPAID_COMMIT_CANCELED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PrepaidCommitCreditedLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute invoice_id
            #
            #   @return [String]
            required :invoice_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type }

            # @!attribute contract_id
            #
            #   @return [String, nil]
            optional :contract_id, String

            # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
            #   @param amount [Float]
            #   @param invoice_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type]
            #   @param contract_id [String]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID_COMMIT_CREDITED = :PREPAID_COMMIT_CREDITED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PrepaidCommitSeatBasedAdjustmentLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type }

            # @!method initialize(amount:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID_COMMIT_SEAT_BASED_ADJUSTMENT = :PREPAID_COMMIT_SEAT_BASED_ADJUSTMENT

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PostpaidCommitInitialBalanceLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type }

            # @!method initialize(amount:, timestamp:, type:)
            #   @param amount [Float]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              POSTPAID_COMMIT_INITIAL_BALANCE = :POSTPAID_COMMIT_INITIAL_BALANCE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PostpaidCommitAutomatedInvoiceDeductionLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute invoice_id
            #
            #   @return [String]
            required :invoice_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type }

            # @!attribute contract_id
            #
            #   @return [String, nil]
            optional :contract_id, String

            # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
            #   @param amount [Float]
            #   @param invoice_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type]
            #   @param contract_id [String]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              POSTPAID_COMMIT_AUTOMATED_INVOICE_DEDUCTION = :POSTPAID_COMMIT_AUTOMATED_INVOICE_DEDUCTION

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PostpaidCommitRolloverLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute new_contract_id
            #
            #   @return [String]
            required :new_contract_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type }

            # @!method initialize(amount:, new_contract_id:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param new_contract_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              POSTPAID_COMMIT_ROLLOVER = :POSTPAID_COMMIT_ROLLOVER

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PostpaidCommitTrueupLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute invoice_id
            #
            #   @return [String]
            required :invoice_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type }

            # @!attribute contract_id
            #
            #   @return [String, nil]
            optional :contract_id, String

            # @!method initialize(amount:, invoice_id:, timestamp:, type:, contract_id: nil)
            #   @param amount [Float]
            #   @param invoice_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type]
            #   @param contract_id [String]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              POSTPAID_COMMIT_TRUEUP = :POSTPAID_COMMIT_TRUEUP

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PrepaidCommitManualLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute reason
            #
            #   @return [String]
            required :reason, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type }

            # @!method initialize(amount:, reason:, timestamp:, type:)
            #   @param amount [Float]
            #   @param reason [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID_COMMIT_MANUAL = :PREPAID_COMMIT_MANUAL

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PostpaidCommitManualLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute reason
            #
            #   @return [String]
            required :reason, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type }

            # @!method initialize(amount:, reason:, timestamp:, type:)
            #   @param amount [Float]
            #   @param reason [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              POSTPAID_COMMIT_MANUAL = :POSTPAID_COMMIT_MANUAL

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PostpaidCommitExpirationLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type }

            # @!method initialize(amount:, timestamp:, type:)
            #   @param amount [Float]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              POSTPAID_COMMIT_EXPIRATION = :POSTPAID_COMMIT_EXPIRATION

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry, MetronomeSDK::Models::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry)]
        end

        # @see MetronomeSDK::Models::ContractV2::Commit#rate_type
        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          COMMIT_RATE = :COMMIT_RATE
          LIST_RATE = :LIST_RATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::Commit#rolled_over_from
        class RolledOverFrom < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute commit_id
          #
          #   @return [String]
          required :commit_id, String

          # @!attribute contract_id
          #
          #   @return [String]
          required :contract_id, String

          # @!method initialize(commit_id:, contract_id:)
          #   @param commit_id [String]
          #   @param contract_id [String]
        end

        # @see MetronomeSDK::Models::ContractV2::Commit#spend_tracker_attributes
        class SpendTrackerAttributes < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute counts_as_discounted
          #   If true, this commit is included in spend trackers with discounted set to
          #   DISCOUNTED_ONLY
          #
          #   @return [Boolean]
          required :counts_as_discounted, MetronomeSDK::Internal::Type::Boolean

          # @!method initialize(counts_as_discounted:)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::Commit::SpendTrackerAttributes} for more
          #   details.
          #
          #   Optional attributes controlling how this commit interacts with spend trackers.
          #
          #   @param counts_as_discounted [Boolean] If true, this commit is included in spend trackers with discounted set to DISCOU
        end
      end

      class Override < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute starting_at
        #
        #   @return [Time]
        required :starting_at, Time

        # @!attribute applicable_product_tags
        #
        #   @return [Array<String>, nil]
        optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute ending_before
        #
        #   @return [Time, nil]
        optional :ending_before, Time

        # @!attribute entitled
        #
        #   @return [Boolean, nil]
        optional :entitled, MetronomeSDK::Internal::Type::Boolean

        # @!attribute is_commit_specific
        #
        #   @return [Boolean, nil]
        optional :is_commit_specific, MetronomeSDK::Internal::Type::Boolean

        # @!attribute multiplier
        #
        #   @return [Float, nil]
        optional :multiplier, Float

        # @!attribute override_specifiers
        #
        #   @return [Array<MetronomeSDK::Models::ContractV2::Override::OverrideSpecifier>, nil]
        optional :override_specifiers,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::Override::OverrideSpecifier] }

        # @!attribute override_tiers
        #
        #   @return [Array<MetronomeSDK::Models::OverrideTier>, nil]
        optional :override_tiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::OverrideTier] }

        # @!attribute overwrite_rate
        #
        #   @return [MetronomeSDK::Models::ContractV2::Override::OverwriteRate, nil]
        optional :overwrite_rate, -> { MetronomeSDK::ContractV2::Override::OverwriteRate }

        # @!attribute priority
        #
        #   @return [Float, nil]
        optional :priority, Float

        # @!attribute product
        #
        #   @return [MetronomeSDK::Models::ContractV2::Override::Product, nil]
        optional :product, -> { MetronomeSDK::ContractV2::Override::Product }

        # @!attribute target
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Override::Target, nil]
        optional :target, enum: -> { MetronomeSDK::ContractV2::Override::Target }

        # @!attribute type
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Override::Type, nil]
        optional :type, enum: -> { MetronomeSDK::ContractV2::Override::Type }

        # @!method initialize(id:, created_at:, starting_at:, applicable_product_tags: nil, ending_before: nil, entitled: nil, is_commit_specific: nil, multiplier: nil, override_specifiers: nil, override_tiers: nil, overwrite_rate: nil, priority: nil, product: nil, target: nil, type: nil)
        #   @param id [String]
        #   @param created_at [Time]
        #   @param starting_at [Time]
        #   @param applicable_product_tags [Array<String>]
        #   @param ending_before [Time]
        #   @param entitled [Boolean]
        #   @param is_commit_specific [Boolean]
        #   @param multiplier [Float]
        #   @param override_specifiers [Array<MetronomeSDK::Models::ContractV2::Override::OverrideSpecifier>]
        #   @param override_tiers [Array<MetronomeSDK::Models::OverrideTier>]
        #   @param overwrite_rate [MetronomeSDK::Models::ContractV2::Override::OverwriteRate]
        #   @param priority [Float]
        #   @param product [MetronomeSDK::Models::ContractV2::Override::Product]
        #   @param target [Symbol, MetronomeSDK::Models::ContractV2::Override::Target]
        #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Override::Type]

        class OverrideSpecifier < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute any_commit_or_credit_ids
          #
          #   @return [Array<String>, nil]
          optional :any_commit_or_credit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute billing_frequency
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::Override::OverrideSpecifier::BillingFrequency, nil]
          optional :billing_frequency,
                   enum: -> { MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency }

          # @!attribute commit_ids
          #
          #   @return [Array<String>, nil]
          optional :commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute presentation_group_values
          #
          #   @return [Hash{Symbol=>String, nil}, nil]
          optional :presentation_group_values, MetronomeSDK::Internal::Type::HashOf[String, nil?: true]

          # @!attribute pricing_group_values
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :pricing_group_values, MetronomeSDK::Internal::Type::HashOf[String]

          # @!attribute product_id
          #
          #   @return [String, nil]
          optional :product_id, String

          # @!attribute product_tags
          #
          #   @return [Array<String>, nil]
          optional :product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute recurring_commit_ids
          #
          #   @return [Array<String>, nil]
          optional :recurring_commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!method initialize(any_commit_or_credit_ids: nil, billing_frequency: nil, commit_ids: nil, presentation_group_values: nil, pricing_group_values: nil, product_id: nil, product_tags: nil, recurring_commit_ids: nil)
          #   @param any_commit_or_credit_ids [Array<String>]
          #   @param billing_frequency [Symbol, MetronomeSDK::Models::ContractV2::Override::OverrideSpecifier::BillingFrequency]
          #   @param commit_ids [Array<String>]
          #   @param presentation_group_values [Hash{Symbol=>String, nil}]
          #   @param pricing_group_values [Hash{Symbol=>String}]
          #   @param product_id [String]
          #   @param product_tags [Array<String>]
          #   @param recurring_commit_ids [Array<String>]

          # @see MetronomeSDK::Models::ContractV2::Override::OverrideSpecifier#billing_frequency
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

        # @see MetronomeSDK::Models::ContractV2::Override#overwrite_rate
        class OverwriteRate < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute rate_type
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::Override::OverwriteRate::RateType]
          required :rate_type, enum: -> { MetronomeSDK::ContractV2::Override::OverwriteRate::RateType }

          # @!attribute credit_type
          #
          #   @return [MetronomeSDK::Models::CreditTypeData, nil]
          optional :credit_type, -> { MetronomeSDK::CreditTypeData }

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

          # @!method initialize(rate_type:, credit_type: nil, custom_rate: nil, is_prorated: nil, price: nil, quantity: nil, tiers: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::Override::OverwriteRate} for more details.
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::ContractV2::Override::OverwriteRate::RateType]
          #
          #   @param credit_type [MetronomeSDK::Models::CreditTypeData]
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

          # @see MetronomeSDK::Models::ContractV2::Override::OverwriteRate#rate_type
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

        # @see MetronomeSDK::Models::ContractV2::Override#product
        class Product < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!method initialize(id:, name:)
          #   @param id [String]
          #   @param name [String]
        end

        # @see MetronomeSDK::Models::ContractV2::Override#target
        module Target
          extend MetronomeSDK::Internal::Type::Enum

          COMMIT_RATE = :COMMIT_RATE
          LIST_RATE = :LIST_RATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::Override#type
        module Type
          extend MetronomeSDK::Internal::Type::Enum

          OVERWRITE = :OVERWRITE
          MULTIPLIER = :MULTIPLIER
          TIERED = :TIERED

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class Transition < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute from_contract_id
        #
        #   @return [String]
        required :from_contract_id, String

        # @!attribute to_contract_id
        #
        #   @return [String]
        required :to_contract_id, String

        # @!attribute type
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Transition::Type]
        required :type, enum: -> { MetronomeSDK::ContractV2::Transition::Type }

        # @!method initialize(from_contract_id:, to_contract_id:, type:)
        #   @param from_contract_id [String]
        #   @param to_contract_id [String]
        #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Transition::Type]

        # @see MetronomeSDK::Models::ContractV2::Transition#type
        module Type
          extend MetronomeSDK::Internal::Type::Enum

          RENEWAL = :RENEWAL

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UsageFilter < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute group_key
        #
        #   @return [String]
        required :group_key, String

        # @!attribute group_values
        #
        #   @return [Array<String>]
        required :group_values, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute starting_at
        #   This will match contract starting_at value if usage filter is active from the
        #   beginning of the contract.
        #
        #   @return [Time]
        required :starting_at, Time

        # @!attribute ending_before
        #   This will match contract ending_before value if usage filter is active until the
        #   end of the contract. It will be undefined if the contract is open-ended.
        #
        #   @return [Time, nil]
        optional :ending_before, Time

        # @!method initialize(group_key:, group_values:, starting_at:, ending_before: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::UsageFilter} for more details.
        #
        #   @param group_key [String]
        #
        #   @param group_values [Array<String>]
        #
        #   @param starting_at [Time] This will match contract starting_at value if usage filter is active from the be
        #
        #   @param ending_before [Time] This will match contract ending_before value if usage filter is active until the
      end

      # @see MetronomeSDK::Models::ContractV2#usage_statement_schedule
      class UsageStatementSchedule < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute billing_anchor_date
        #   Contract usage statements follow a selected cadence based on this date.
        #
        #   @return [Time]
        required :billing_anchor_date, Time

        # @!attribute frequency
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::UsageStatementSchedule::Frequency]
        required :frequency, enum: -> { MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency }

        # @!method initialize(billing_anchor_date:, frequency:)
        #   @param billing_anchor_date [Time] Contract usage statements follow a selected cadence based on this date.
        #
        #   @param frequency [Symbol, MetronomeSDK::Models::ContractV2::UsageStatementSchedule::Frequency]

        # @see MetronomeSDK::Models::ContractV2::UsageStatementSchedule#frequency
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
      end

      class BillingProviderConfigurationSchedule < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute billing_provider_configuration
        #
        #   @return [MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration, nil]
        required :billing_provider_configuration,
                 -> {
                   MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration
                 },
                 nil?: true

        # @!attribute effective_at
        #   The date this billing provider configuration became or becomes active.
        #
        #   @return [Time]
        required :effective_at, Time

        # @!attribute effective_until
        #   The date this billing provider configuration is superseded by the next entry.
        #   Null for the last entry in the schedule.
        #
        #   @return [Time, nil]
        optional :effective_until, Time

        # @!method initialize(billing_provider_configuration:, effective_at:, effective_until: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule} for
        #   more details.
        #
        #   @param billing_provider_configuration [MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration, nil]
        #
        #   @param effective_at [Time] The date this billing provider configuration became or becomes active.
        #
        #   @param effective_until [Time] The date this billing provider configuration is superseded by the next entry. Nu

        # @see MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule#billing_provider_configuration
        class BillingProviderConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #   ID of this configuration; can be provided as the
          #   billing_provider_configuration_id when creating a contract.
          #
          #   @return [String]
          required :id, String

          # @!attribute archived_at
          #
          #   @return [Time, nil]
          required :archived_at, Time, nil?: true

          # @!attribute billing_provider
          #   The billing provider set for this configuration.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider]
          required :billing_provider,
                   enum: -> { MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider }

          # @!attribute configuration
          #   Configuration for the billing provider. The structure of this object is specific
          #   to the billing provider.
          #
          #   @return [Hash{Symbol=>Object}]
          required :configuration, MetronomeSDK::Internal::Type::HashOf[MetronomeSDK::Internal::Type::Unknown]

          # @!attribute customer_id
          #
          #   @return [String]
          required :customer_id, String

          # @!attribute delivery_method
          #   The method to use for delivering invoices to this customer.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod]
          required :delivery_method,
                   enum: -> { MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod }

          # @!attribute delivery_method_configuration
          #   Configuration for the delivery method. The structure of this object is specific
          #   to the delivery method.
          #
          #   @return [Hash{Symbol=>Object}]
          required :delivery_method_configuration,
                   MetronomeSDK::Internal::Type::HashOf[MetronomeSDK::Internal::Type::Unknown]

          # @!attribute delivery_method_id
          #   ID of the delivery method to use for this customer.
          #
          #   @return [String]
          required :delivery_method_id, String

          # @!attribute unbillable_invoices_configuration
          #   Rules that stop matching invoices from being sent to the billing provider.
          #   Supported for Stripe, NetSuite, AWS Marketplace, Azure, and GCP billing provider
          #   configurations. When omitted, every invoice is sent to the billing provider.
          #   Stripe invoices can be force-sent after a rule suppresses them.
          #
          #   @return [Array<MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration>, nil]
          optional :unbillable_invoices_configuration,
                   -> do
                     MetronomeSDK::Internal::Type::ArrayOf[
                       MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration
                     ]
                   end

          # @!method initialize(id:, archived_at:, billing_provider:, configuration:, customer_id:, delivery_method:, delivery_method_configuration:, delivery_method_id:, unbillable_invoices_configuration: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration}
          #   for more details.
          #
          #   @param id [String] ID of this configuration; can be provided as the billing*provider_configuration*
          #
          #   @param archived_at [Time, nil]
          #
          #   @param billing_provider [Symbol, MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider] The billing provider set for this configuration.
          #
          #   @param configuration [Hash{Symbol=>Object}] Configuration for the billing provider. The structure of this object is specific
          #
          #   @param customer_id [String]
          #
          #   @param delivery_method [Symbol, MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod] The method to use for delivering invoices to this customer.
          #
          #   @param delivery_method_configuration [Hash{Symbol=>Object}] Configuration for the delivery method. The structure of this object is specific
          #
          #   @param delivery_method_id [String] ID of the delivery method to use for this customer.
          #
          #   @param unbillable_invoices_configuration [Array<MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration>] Rules that stop matching invoices from being sent to the billing provider. Suppo

          # The billing provider set for this configuration.
          #
          # @see MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration#billing_provider
          module BillingProvider
            extend MetronomeSDK::Internal::Type::Enum

            AWS_MARKETPLACE = :aws_marketplace
            STRIPE = :stripe
            NETSUITE = :netsuite
            CUSTOM = :custom
            AZURE_MARKETPLACE = :azure_marketplace
            QUICKBOOKS_ONLINE = :quickbooks_online
            WORKDAY = :workday
            GCP_MARKETPLACE = :gcp_marketplace
            METRONOME = :metronome

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The method to use for delivering invoices to this customer.
          #
          # @see MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration#delivery_method
          module DeliveryMethod
            extend MetronomeSDK::Internal::Type::Enum

            DIRECT_TO_BILLING_PROVIDER = :direct_to_billing_provider
            AWS_SQS = :aws_sqs
            AWS_SNS = :aws_sns

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class UnbillableInvoicesConfiguration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute invoice_type
            #   The type of invoice this rule applies to.
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType]
            required :invoice_type,
                     enum: -> { MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType }

            # @!attribute fiat_credit_type_id
            #   Restricts the rule to invoices in this fiat currency. Omit for a catch-all rule
            #   that applies to every currency of the `invoice_type`. Required when `max_amount`
            #   is set.
            #
            #   @return [String, nil]
            optional :fiat_credit_type_id, String

            # @!attribute max_amount
            #   A positive decimal, in the units of `fiat_credit_type_id`. Only invoices whose
            #   total is at or below this amount are suppressed; a higher total is still sent to
            #   the billing provider. When omitted, every matching invoice is suppressed
            #   regardless of amount.
            #
            #   @return [Float, nil]
            optional :max_amount, Float

            # @!method initialize(invoice_type:, fiat_credit_type_id: nil, max_amount: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration}
            #   for more details.
            #
            #   An individual rule that, when evaluated to true, indicates that any invoices for
            #   this billing provider will not be sent to its associated destination for the
            #   associated contract. Rules only apply to the specified `invoice_type` (or all
            #   invoices if omitted) and `fiat_credit_type_id` (or all invoices if omitted).
            #   Rule precedence is evaluated from more specific to less specific. This method
            #   will fail with a 400 if multiple rules with the same specificity are included.
            #
            #   @param invoice_type [Symbol, MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType] The type of invoice this rule applies to.
            #
            #   @param fiat_credit_type_id [String] Restricts the rule to invoices in this fiat currency. Omit for a catch-all rule
            #
            #   @param max_amount [Float] A positive decimal, in the units of `fiat_credit_type_id`. Only invoices whose t

            # The type of invoice this rule applies to.
            #
            # @see MetronomeSDK::Models::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration#invoice_type
            module InvoiceType
              extend MetronomeSDK::Internal::Type::Enum

              USAGE = :USAGE
              SCHEDULED = :SCHEDULED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end

      class Credit < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute product
        #
        #   @return [MetronomeSDK::Models::ContractV2::Credit::Product]
        required :product, -> { MetronomeSDK::ContractV2::Credit::Product }

        # @!attribute type
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Type]
        required :type, enum: -> { MetronomeSDK::ContractV2::Credit::Type }

        # @!attribute access_schedule
        #   The schedule that the customer will gain access to the credits.
        #
        #   @return [MetronomeSDK::Models::ScheduleDuration, nil]
        optional :access_schedule, -> { MetronomeSDK::ScheduleDuration }

        # @!attribute applicable_contract_ids
        #
        #   @return [Array<String>, nil]
        optional :applicable_contract_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute applicable_product_ids
        #
        #   @return [Array<String>, nil]
        optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute applicable_product_tags
        #
        #   @return [Array<String>, nil]
        optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute archived_at
        #
        #   @return [Time, nil]
        optional :archived_at, Time

        # @!attribute balance
        #   The current balance of the credit or commit. This balance reflects the amount of
        #   credit or commit that the customer has access to use at this moment - thus,
        #   expired and upcoming credit or commit segments contribute 0 to the balance. The
        #   balance will match the sum of all ledger entries with the exception of the case
        #   where the sum of negative manual ledger entries exceeds the positive amount
        #   remaining on the credit or commit - in that case, the balance will be 0. All
        #   manual ledger entries associated with active credit or commit segments are
        #   included in the balance, including future-dated manual ledger entries.
        #
        #   @return [Float, nil]
        optional :balance, Float

        # @!attribute contract
        #
        #   @return [MetronomeSDK::Models::ContractV2::Credit::Contract, nil]
        optional :contract, -> { MetronomeSDK::ContractV2::Credit::Contract }

        # @!attribute created_at
        #   Timestamp of when the credit was created.
        #
        #   - Recurring credits: latter of credit service period date and parent credit
        #     start date
        #
        #   @return [Time, nil]
        optional :created_at, Time

        # @!attribute created_by
        #   The actor who created this credit. Omitted for system-generated credits such as
        #   recurring credits.
        #
        #   @return [String, nil]
        optional :created_by, String

        # @!attribute custom_fields
        #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

        # @!attribute description
        #
        #   @return [String, nil]
        optional :description, String

        # @!attribute hierarchy_configuration
        #   Optional configuration for credit hierarchy access control
        #
        #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
        optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

        # @!attribute ledger
        #   A list of ordered events that impact the balance of a credit. For example, an
        #   invoice deduction or an expiration.
        #
        #   @return [Array<MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditManualLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry>, nil]
        optional :ledger,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[union: MetronomeSDK::ContractV2::Credit::Ledger] }

        # @!attribute name
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute netsuite_sales_order_id
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [String, nil]
        optional :netsuite_sales_order_id, String

        # @!attribute priority
        #   If multiple credits or commits are applicable, the one with the lower priority
        #   will apply first.
        #
        #   @return [Float, nil]
        optional :priority, Float

        # @!attribute recurring_credit_id
        #   The ID of the recurring credit that created this credit
        #
        #   @return [String, nil]
        optional :recurring_credit_id, String

        # @!attribute rolled_over_from
        #
        #   @return [MetronomeSDK::Models::ContractV2::Credit::RolledOverFrom, nil]
        optional :rolled_over_from, -> { MetronomeSDK::ContractV2::Credit::RolledOverFrom }

        # @!attribute salesforce_opportunity_id
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [String, nil]
        optional :salesforce_opportunity_id, String

        # @!attribute specifiers
        #   List of filters that determine what kind of customer usage draws down a commit
        #   or credit. A customer's usage needs to meet the condition of at least one of the
        #   specifiers to contribute to a commit's or credit's drawdown.
        #
        #   @return [Array<MetronomeSDK::Models::CommitSpecifier>, nil]
        optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifier] }

        # @!attribute subscription_config
        #   Attach a subscription to the recurring commit/credit.
        #
        #   @return [MetronomeSDK::Models::RecurringCommitSubscriptionConfig, nil]
        optional :subscription_config, -> { MetronomeSDK::RecurringCommitSubscriptionConfig }

        # @!method initialize(id:, product:, type:, access_schedule: nil, applicable_contract_ids: nil, applicable_product_ids: nil, applicable_product_tags: nil, archived_at: nil, balance: nil, contract: nil, created_at: nil, created_by: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, ledger: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, recurring_credit_id: nil, rolled_over_from: nil, salesforce_opportunity_id: nil, specifiers: nil, subscription_config: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::Credit} for more details.
        #
        #   @param id [String]
        #
        #   @param product [MetronomeSDK::Models::ContractV2::Credit::Product]
        #
        #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Type]
        #
        #   @param access_schedule [MetronomeSDK::Models::ScheduleDuration] The schedule that the customer will gain access to the credits.
        #
        #   @param applicable_contract_ids [Array<String>]
        #
        #   @param applicable_product_ids [Array<String>]
        #
        #   @param applicable_product_tags [Array<String>]
        #
        #   @param archived_at [Time]
        #
        #   @param balance [Float] The current balance of the credit or commit. This balance reflects the amount of
        #
        #   @param contract [MetronomeSDK::Models::ContractV2::Credit::Contract]
        #
        #   @param created_at [Time] Timestamp of when the credit was created.
        #
        #   @param created_by [String] The actor who created this credit. Omitted for system-generated credits such as
        #
        #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @param description [String]
        #
        #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for credit hierarchy access control
        #
        #   @param ledger [Array<MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditManualLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry>] A list of ordered events that impact the balance of a credit. For example, an in
        #
        #   @param name [String]
        #
        #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
        #
        #   @param priority [Float] If multiple credits or commits are applicable, the one with the lower priority w
        #
        #   @param recurring_credit_id [String] The ID of the recurring credit that created this credit
        #
        #   @param rolled_over_from [MetronomeSDK::Models::ContractV2::Credit::RolledOverFrom]
        #
        #   @param salesforce_opportunity_id [String] This field's availability is dependent on your client's configuration.
        #
        #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
        #
        #   @param subscription_config [MetronomeSDK::Models::RecurringCommitSubscriptionConfig] Attach a subscription to the recurring commit/credit.

        # @see MetronomeSDK::Models::ContractV2::Credit#product
        class Product < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!method initialize(id:, name:)
          #   @param id [String]
          #   @param name [String]
        end

        # @see MetronomeSDK::Models::ContractV2::Credit#type
        module Type
          extend MetronomeSDK::Internal::Type::Enum

          CREDIT = :CREDIT

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::Credit#contract
        class Contract < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        module Ledger
          extend MetronomeSDK::Internal::Type::Union

          variant -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry }

          variant -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry }

          class CreditSegmentStartLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type]
            required :type, enum: -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type }

            # @!method initialize(amount:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              CREDIT_SEGMENT_START = :CREDIT_SEGMENT_START

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class CreditAutomatedInvoiceDeductionLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute invoice_id
            #
            #   @return [String]
            required :invoice_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type }

            # @!attribute contract_id
            #
            #   @return [String, nil]
            optional :contract_id, String

            # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
            #   @param amount [Float]
            #   @param invoice_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type]
            #   @param contract_id [String]

            # @see MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              CREDIT_AUTOMATED_INVOICE_DEDUCTION = :CREDIT_AUTOMATED_INVOICE_DEDUCTION

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class CreditExpirationLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type]
            required :type, enum: -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type }

            # @!method initialize(amount:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              CREDIT_EXPIRATION = :CREDIT_EXPIRATION

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class CreditCanceledLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute invoice_id
            #
            #   @return [String]
            required :invoice_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type]
            required :type, enum: -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type }

            # @!attribute contract_id
            #
            #   @return [String, nil]
            optional :contract_id, String

            # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
            #   @param amount [Float]
            #   @param invoice_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type]
            #   @param contract_id [String]

            # @see MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              CREDIT_CANCELED = :CREDIT_CANCELED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class CreditCreditedLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute invoice_id
            #
            #   @return [String]
            required :invoice_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type]
            required :type, enum: -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type }

            # @!attribute contract_id
            #
            #   @return [String, nil]
            optional :contract_id, String

            # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
            #   @param amount [Float]
            #   @param invoice_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type]
            #   @param contract_id [String]

            # @see MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              CREDIT_CREDITED = :CREDIT_CREDITED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class CreditManualLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute reason
            #
            #   @return [String]
            required :reason, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type]
            required :type, enum: -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type }

            # @!method initialize(amount:, reason:, timestamp:, type:)
            #   @param amount [Float]
            #   @param reason [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditManualLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              CREDIT_MANUAL = :CREDIT_MANUAL

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class CreditSeatBasedAdjustmentLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type]
            required :type,
                     enum: -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type }

            # @!method initialize(amount:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              CREDIT_SEAT_BASED_ADJUSTMENT = :CREDIT_SEAT_BASED_ADJUSTMENT

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class CreditRolloverLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute amount
            #
            #   @return [Float]
            required :amount, Float

            # @!attribute new_contract_id
            #
            #   @return [String]
            required :new_contract_id, String

            # @!attribute segment_id
            #
            #   @return [String]
            required :segment_id, String

            # @!attribute timestamp
            #
            #   @return [Time]
            required :timestamp, Time

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type]
            required :type, enum: -> { MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type }

            # @!method initialize(amount:, new_contract_id:, segment_id:, timestamp:, type:)
            #   @param amount [Float]
            #   @param new_contract_id [String]
            #   @param segment_id [String]
            #   @param timestamp [Time]
            #   @param type [Symbol, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type]

            # @see MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              CREDIT_ROLLOVER = :CREDIT_ROLLOVER

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditManualLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry)]
        end

        # @see MetronomeSDK::Models::ContractV2::Credit#rolled_over_from
        class RolledOverFrom < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute contract_id
          #
          #   @return [String]
          required :contract_id, String

          # @!attribute credit_id
          #
          #   @return [String]
          required :credit_id, String

          # @!method initialize(contract_id:, credit_id:)
          #   @param contract_id [String]
          #   @param credit_id [String]
        end
      end

      # @see MetronomeSDK::Models::ContractV2#customer_billing_provider_configuration
      class CustomerBillingProviderConfiguration < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute id
        #   ID of this configuration; can be provided as the
        #   billing_provider_configuration_id when creating a contract.
        #
        #   @return [String]
        required :id, String

        # @!attribute archived_at
        #
        #   @return [Time, nil]
        required :archived_at, Time, nil?: true

        # @!attribute billing_provider
        #   The billing provider set for this configuration.
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::BillingProvider]
        required :billing_provider,
                 enum: -> { MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider }

        # @!attribute configuration
        #   Configuration for the billing provider. The structure of this object is specific
        #   to the billing provider.
        #
        #   @return [Hash{Symbol=>Object}]
        required :configuration, MetronomeSDK::Internal::Type::HashOf[MetronomeSDK::Internal::Type::Unknown]

        # @!attribute customer_id
        #
        #   @return [String]
        required :customer_id, String

        # @!attribute delivery_method
        #   The method to use for delivering invoices to this customer.
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod]
        required :delivery_method,
                 enum: -> { MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod }

        # @!attribute delivery_method_configuration
        #   Configuration for the delivery method. The structure of this object is specific
        #   to the delivery method.
        #
        #   @return [Hash{Symbol=>Object}]
        required :delivery_method_configuration,
                 MetronomeSDK::Internal::Type::HashOf[MetronomeSDK::Internal::Type::Unknown]

        # @!attribute delivery_method_id
        #   ID of the delivery method to use for this customer.
        #
        #   @return [String]
        required :delivery_method_id, String

        # @!attribute unbillable_invoices_configuration
        #   Rules that stop matching invoices from being sent to the billing provider.
        #   Supported for Stripe, NetSuite, AWS Marketplace, Azure, and GCP billing provider
        #   configurations. When omitted, every invoice is sent to the billing provider.
        #   Stripe invoices can be force-sent after a rule suppresses them.
        #
        #   @return [Array<MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration>, nil]
        optional :unbillable_invoices_configuration,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration] }

        # @!method initialize(id:, archived_at:, billing_provider:, configuration:, customer_id:, delivery_method:, delivery_method_configuration:, delivery_method_id:, unbillable_invoices_configuration: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration} for
        #   more details.
        #
        #   @param id [String] ID of this configuration; can be provided as the billing*provider_configuration*
        #
        #   @param archived_at [Time, nil]
        #
        #   @param billing_provider [Symbol, MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::BillingProvider] The billing provider set for this configuration.
        #
        #   @param configuration [Hash{Symbol=>Object}] Configuration for the billing provider. The structure of this object is specific
        #
        #   @param customer_id [String]
        #
        #   @param delivery_method [Symbol, MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod] The method to use for delivering invoices to this customer.
        #
        #   @param delivery_method_configuration [Hash{Symbol=>Object}] Configuration for the delivery method. The structure of this object is specific
        #
        #   @param delivery_method_id [String] ID of the delivery method to use for this customer.
        #
        #   @param unbillable_invoices_configuration [Array<MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration>] Rules that stop matching invoices from being sent to the billing provider. Suppo

        # The billing provider set for this configuration.
        #
        # @see MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration#billing_provider
        module BillingProvider
          extend MetronomeSDK::Internal::Type::Enum

          AWS_MARKETPLACE = :aws_marketplace
          STRIPE = :stripe
          NETSUITE = :netsuite
          CUSTOM = :custom
          AZURE_MARKETPLACE = :azure_marketplace
          QUICKBOOKS_ONLINE = :quickbooks_online
          WORKDAY = :workday
          GCP_MARKETPLACE = :gcp_marketplace
          METRONOME = :metronome

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The method to use for delivering invoices to this customer.
        #
        # @see MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration#delivery_method
        module DeliveryMethod
          extend MetronomeSDK::Internal::Type::Enum

          DIRECT_TO_BILLING_PROVIDER = :direct_to_billing_provider
          AWS_SQS = :aws_sqs
          AWS_SNS = :aws_sns

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class UnbillableInvoicesConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute invoice_type
          #   The type of invoice this rule applies to.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType]
          required :invoice_type,
                   enum: -> { MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType }

          # @!attribute fiat_credit_type_id
          #   Restricts the rule to invoices in this fiat currency. Omit for a catch-all rule
          #   that applies to every currency of the `invoice_type`. Required when `max_amount`
          #   is set.
          #
          #   @return [String, nil]
          optional :fiat_credit_type_id, String

          # @!attribute max_amount
          #   A positive decimal, in the units of `fiat_credit_type_id`. Only invoices whose
          #   total is at or below this amount are suppressed; a higher total is still sent to
          #   the billing provider. When omitted, every matching invoice is suppressed
          #   regardless of amount.
          #
          #   @return [Float, nil]
          optional :max_amount, Float

          # @!method initialize(invoice_type:, fiat_credit_type_id: nil, max_amount: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration}
          #   for more details.
          #
          #   An individual rule that, when evaluated to true, indicates that any invoices for
          #   this billing provider will not be sent to its associated destination for the
          #   associated contract. Rules only apply to the specified `invoice_type` (or all
          #   invoices if omitted) and `fiat_credit_type_id` (or all invoices if omitted).
          #   Rule precedence is evaluated from more specific to less specific. This method
          #   will fail with a 400 if multiple rules with the same specificity are included.
          #
          #   @param invoice_type [Symbol, MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType] The type of invoice this rule applies to.
          #
          #   @param fiat_credit_type_id [String] Restricts the rule to invoices in this fiat currency. Omit for a catch-all rule
          #
          #   @param max_amount [Float] A positive decimal, in the units of `fiat_credit_type_id`. Only invoices whose t

          # The type of invoice this rule applies to.
          #
          # @see MetronomeSDK::Models::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration#invoice_type
          module InvoiceType
            extend MetronomeSDK::Internal::Type::Enum

            USAGE = :USAGE
            SCHEDULED = :SCHEDULED

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end

      # @see MetronomeSDK::Models::ContractV2#has_more
      class HasMore < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute commits
        #   Whether there are more commits on this contract than the limit for this
        #   endpoint. Use the /contracts/customerCommits/list endpoint to get the full list
        #   of commits.
        #
        #   @return [Boolean]
        required :commits, MetronomeSDK::Internal::Type::Boolean

        # @!attribute credits
        #   Whether there are more credits on this contract than the limit for this
        #   endpoint. Use the /contracts/customerCredits/list endpoint to get the full list
        #   of credits.
        #
        #   @return [Boolean]
        required :credits, MetronomeSDK::Internal::Type::Boolean

        # @!method initialize(commits:, credits:)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::HasMore} for more details.
        #
        #   Indicates whether there are more items than the limit for this endpoint. Use the
        #   respective list endpoints to get the full lists.
        #
        #   @param commits [Boolean] Whether there are more commits on this contract than the limit for this endpoint
        #
        #   @param credits [Boolean] Whether there are more credits on this contract than the limit for this endpoint
      end

      # Either a **parent** configuration with a list of children or a **child**
      # configuration with a single parent.
      #
      # @see MetronomeSDK::Models::ContractV2#hierarchy_configuration
      module HierarchyConfiguration
        extend MetronomeSDK::Internal::Type::Union

        variant -> { MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration }

        variant -> { MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2 }

        class ParentHierarchyConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute children
          #   List of contracts that belong to this parent.
          #
          #   @return [Array<MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::Child>]
          required :children,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::Child] }

          # @!attribute parent_behavior
          #
          #   @return [MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior, nil]
          optional :parent_behavior,
                   -> { MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior }

          # @!method initialize(children:, parent_behavior: nil)
          #   @param children [Array<MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::Child>] List of contracts that belong to this parent.
          #
          #   @param parent_behavior [MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior]

          class Child < MetronomeSDK::Internal::Type::BaseModel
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

          # @see MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration#parent_behavior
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
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType, nil]
            optional :invoice_consolidation_type,
                     enum: -> { MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType }

            # @!method initialize(invoice_consolidation_type: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior}
            #   for more details.
            #
            #   @param invoice_consolidation_type [Symbol, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType] Indicates the desired behavior of consolidated invoices generated by the parent

            # Indicates the desired behavior of consolidated invoices generated by the parent
            # in a customer hierarchy
            #
            # **CONCATENATE**: Statements on the invoices of child customers will be appended
            # to the consolidated invoice
            #
            # **NONE**: Do not generate consolidated invoices
            #
            # @see MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior#invoice_consolidation_type
            module InvoiceConsolidationType
              extend MetronomeSDK::Internal::Type::Enum

              CONCATENATE = :CONCATENATE
              NONE = :NONE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class ChildHierarchyConfigurationV2 < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute parent
          #   The single parent contract/customer for this child.
          #
          #   @return [MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Parent]
          required :parent,
                   -> { MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Parent }

          # @!attribute payer
          #   Indicates which customer should pay for the child's invoice charges **SELF**:
          #   The child pays for its own invoice charges **PARENT**: The parent pays for the
          #   child's invoice charges
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer, nil]
          optional :payer,
                   enum: -> { MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer }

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
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior, nil]
          optional :usage_statement_behavior,
                   enum: -> { MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior }

          # @!method initialize(parent:, payer: nil, usage_statement_behavior: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2}
          #   for more details.
          #
          #   @param parent [MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Parent] The single parent contract/customer for this child.
          #
          #   @param payer [Symbol, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer] Indicates which customer should pay for the child's invoice charges **SELF**: Th
          #
          #   @param usage_statement_behavior [Symbol, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior] Indicates the behavior of the child's invoice statements on the parent's invoice

          # @see MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2#parent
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
            #   The single parent contract/customer for this child.
            #
            #   @param contract_id [String]
            #   @param customer_id [String]
          end

          # Indicates which customer should pay for the child's invoice charges **SELF**:
          # The child pays for its own invoice charges **PARENT**: The parent pays for the
          # child's invoice charges
          #
          # @see MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2#payer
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
          # @see MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2#usage_statement_behavior
          module UsageStatementBehavior
            extend MetronomeSDK::Internal::Type::Enum

            CONSOLIDATE = :CONSOLIDATE
            SEPARATE = :SEPARATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration, MetronomeSDK::Models::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2)]
      end

      # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
      # prices automatically. EXPLICIT prioritization requires specifying priorities for
      # each multiplier; the one with the lowest priority value will be prioritized
      # first.
      #
      # @see MetronomeSDK::Models::ContractV2#multiplier_override_prioritization
      module MultiplierOverridePrioritization
        extend MetronomeSDK::Internal::Type::Enum

        LOWEST_MULTIPLIER = :LOWEST_MULTIPLIER
        EXPLICIT = :EXPLICIT

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class RecurringCommit < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute access_amount
        #   The amount of commit to grant.
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCommit::AccessAmount]
        required :access_amount, -> { MetronomeSDK::ContractV2::RecurringCommit::AccessAmount }

        # @!attribute anchor_date
        #   The date this recurring commit's billing periods are anchored to.
        #
        #   @return [Time]
        required :anchor_date, Time

        # @!attribute commit_duration
        #   The amount of time the created commits will be valid for
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCommit::CommitDuration]
        required :commit_duration, -> { MetronomeSDK::ContractV2::RecurringCommit::CommitDuration }

        # @!attribute priority
        #   Will be passed down to the individual commits
        #
        #   @return [Float]
        required :priority, Float

        # @!attribute product
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCommit::Product]
        required :product, -> { MetronomeSDK::ContractV2::RecurringCommit::Product }

        # @!attribute rate_type
        #   Whether the created commits will use the commit rate or list rate
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::RateType]
        required :rate_type, enum: -> { MetronomeSDK::ContractV2::RecurringCommit::RateType }

        # @!attribute starting_at
        #   Determines the start time for the first commit
        #
        #   @return [Time]
        required :starting_at, Time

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

        # @!attribute contract
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCommit::Contract, nil]
        optional :contract, -> { MetronomeSDK::ContractV2::RecurringCommit::Contract }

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
        #   Determines when the contract will stop creating recurring commits. Optional
        #
        #   @return [Time, nil]
        optional :ending_before, Time

        # @!attribute hierarchy_configuration
        #   Optional configuration for recurring credit hierarchy access control
        #
        #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
        optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

        # @!attribute invoice_amount
        #   The amount the customer should be billed for the commit. Not required.
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCommit::InvoiceAmount, nil]
        optional :invoice_amount, -> { MetronomeSDK::ContractV2::RecurringCommit::InvoiceAmount }

        # @!attribute name
        #   Displayed on invoices. Will be passed through to the individual commits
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
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::Proration, nil]
        optional :proration, enum: -> { MetronomeSDK::ContractV2::RecurringCommit::Proration }

        # @!attribute proration_rounding
        #   Rounding configuration for prorated recurring commit amounts.
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding, nil]
        optional :proration_rounding,
                 -> { MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding },
                 nil?: true

        # @!attribute recurrence_frequency
        #   The frequency at which the recurring commits will be created. If not provided: -
        #   The commits will be created on the usage invoice frequency. If provided: - The
        #   period defined in the duration will correspond to this frequency. - Commits will
        #   be created aligned with the recurring commit's starting_at rather than the usage
        #   invoice dates. - Daily recurring commits have a limit of one per contract, and
        #   are unable to be created with seat-based subscriptions
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::RecurrenceFrequency, nil]
        optional :recurrence_frequency,
                 enum: -> { MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency }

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
        #   specifiers to contribute to a commit's or credit's drawdown.
        #
        #   @return [Array<MetronomeSDK::Models::CommitSpecifier>, nil]
        optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifier] }

        # @!attribute subscription_config
        #   Attach a subscription to the recurring commit/credit.
        #
        #   @return [MetronomeSDK::Models::RecurringCommitSubscriptionConfig, nil]
        optional :subscription_config, -> { MetronomeSDK::RecurringCommitSubscriptionConfig }

        # @!method initialize(id:, access_amount:, anchor_date:, commit_duration:, priority:, product:, rate_type:, starting_at:, applicable_product_ids: nil, applicable_product_tags: nil, contract: nil, custom_fields: nil, description: nil, ending_before: nil, hierarchy_configuration: nil, invoice_amount: nil, name: nil, netsuite_sales_order_id: nil, proration: nil, proration_rounding: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::RecurringCommit} for more details.
        #
        #   @param id [String]
        #
        #   @param access_amount [MetronomeSDK::Models::ContractV2::RecurringCommit::AccessAmount] The amount of commit to grant.
        #
        #   @param anchor_date [Time] The date this recurring commit's billing periods are anchored to.
        #
        #   @param commit_duration [MetronomeSDK::Models::ContractV2::RecurringCommit::CommitDuration] The amount of time the created commits will be valid for
        #
        #   @param priority [Float] Will be passed down to the individual commits
        #
        #   @param product [MetronomeSDK::Models::ContractV2::RecurringCommit::Product]
        #
        #   @param rate_type [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::RateType] Whether the created commits will use the commit rate or list rate
        #
        #   @param starting_at [Time] Determines the start time for the first commit
        #
        #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
        #
        #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
        #
        #   @param contract [MetronomeSDK::Models::ContractV2::RecurringCommit::Contract]
        #
        #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @param description [String] Will be passed down to the individual commits
        #
        #   @param ending_before [Time] Determines when the contract will stop creating recurring commits. Optional
        #
        #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring credit hierarchy access control
        #
        #   @param invoice_amount [MetronomeSDK::Models::ContractV2::RecurringCommit::InvoiceAmount] The amount the customer should be billed for the commit. Not required.
        #
        #   @param name [String] Displayed on invoices. Will be passed through to the individual commits
        #
        #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
        #
        #   @param proration [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::Proration] Determines whether the first and last commit will be prorated. If not provided,
        #
        #   @param proration_rounding [MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding, nil] Rounding configuration for prorated recurring commit amounts.
        #
        #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
        #
        #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
        #
        #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
        #
        #   @param subscription_config [MetronomeSDK::Models::RecurringCommitSubscriptionConfig] Attach a subscription to the recurring commit/credit.

        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#access_amount
        class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute credit_type_id
          #   This ID identifies the credit type for the access amount. Quantity-based
          #   recurring commits and credits return the null credit type UUID.
          #
          #   @return [String]
          required :credit_type_id, String

          # @!attribute unit_price
          #
          #   @return [Float]
          required :unit_price, Float

          # @!attribute access_type
          #   Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          #   dollar cost of usage. `QUANTITY` deducts the number of units used.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::AccessAmount::AccessType, nil]
          optional :access_type, enum: -> { MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType }

          # @!attribute quantity
          #
          #   @return [Float, nil]
          optional :quantity, Float

          # @!method initialize(credit_type_id:, unit_price:, access_type: nil, quantity: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::RecurringCommit::AccessAmount} for more
          #   details.
          #
          #   The amount of commit to grant.
          #
          #   @param credit_type_id [String] This ID identifies the credit type for the access amount. Quantity-based recurri
          #
          #   @param unit_price [Float]
          #
          #   @param access_type [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
          #
          #   @param quantity [Float]

          # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          # dollar cost of usage. `QUANTITY` deducts the number of units used.
          #
          # @see MetronomeSDK::Models::ContractV2::RecurringCommit::AccessAmount#access_type
          module AccessType
            extend MetronomeSDK::Internal::Type::Enum

            SPEND = :SPEND
            QUANTITY = :QUANTITY

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#commit_duration
        class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute value
          #
          #   @return [Float]
          required :value, Float

          # @!attribute unit
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::CommitDuration::Unit, nil]
          optional :unit, enum: -> { MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::Unit }

          # @!method initialize(value:, unit: nil)
          #   The amount of time the created commits will be valid for
          #
          #   @param value [Float]
          #   @param unit [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::CommitDuration::Unit]

          # @see MetronomeSDK::Models::ContractV2::RecurringCommit::CommitDuration#unit
          module Unit
            extend MetronomeSDK::Internal::Type::Enum

            PERIODS = :PERIODS

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#product
        class Product < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!method initialize(id:, name:)
          #   @param id [String]
          #   @param name [String]
        end

        # Whether the created commits will use the commit rate or list rate
        #
        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#rate_type
        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          COMMIT_RATE = :COMMIT_RATE
          LIST_RATE = :LIST_RATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#contract
        class Contract < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#invoice_amount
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
        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#proration
        module Proration
          extend MetronomeSDK::Internal::Type::Enum

          NONE = :NONE
          FIRST = :FIRST
          LAST = :LAST
          FIRST_AND_LAST = :FIRST_AND_LAST

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#proration_rounding
        class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access
          #
          #   @return [MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Access, nil]
          optional :access, -> { MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access }

          # @!attribute invoice
          #
          #   @return [MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Invoice, nil]
          optional :invoice, -> { MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice }

          # @!method initialize(access: nil, invoice: nil)
          #   Rounding configuration for prorated recurring commit amounts.
          #
          #   @param access [MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Access]
          #   @param invoice [MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Invoice]

          # @see MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding#access
          class Access < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute decimal_places
            #   Number of decimal places to round to. Applied directly to the stored monetary
            #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
            #   nearest 100 in the stored unit).
            #
            #   @return [Float]
            required :decimal_places, Float

            # @!attribute rounding_method
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod]
            required :rounding_method,
                     enum: -> { MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod }

            # @!method initialize(decimal_places:, rounding_method:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Access}
            #   for more details.
            #
            #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
            #
            #   @param rounding_method [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod]

            # @see MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Access#rounding_method
            module RoundingMethod
              extend MetronomeSDK::Internal::Type::Enum

              HALF_UP = :HALF_UP
              FLOOR = :FLOOR
              CEILING = :CEILING

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding#invoice
          class Invoice < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute decimal_places
            #   Number of decimal places to round to. Applied directly to the stored monetary
            #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
            #   nearest 100 in the stored unit).
            #
            #   @return [Float]
            required :decimal_places, Float

            # @!attribute rounding_method
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod]
            required :rounding_method,
                     enum: -> { MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod }

            # @!method initialize(decimal_places:, rounding_method:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Invoice}
            #   for more details.
            #
            #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
            #
            #   @param rounding_method [Symbol, MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod]

            # @see MetronomeSDK::Models::ContractV2::RecurringCommit::ProrationRounding::Invoice#rounding_method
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

        # The frequency at which the recurring commits will be created. If not provided: -
        # The commits will be created on the usage invoice frequency. If provided: - The
        # period defined in the duration will correspond to this frequency. - Commits will
        # be created aligned with the recurring commit's starting_at rather than the usage
        # invoice dates. - Daily recurring commits have a limit of one per contract, and
        # are unable to be created with seat-based subscriptions
        #
        # @see MetronomeSDK::Models::ContractV2::RecurringCommit#recurrence_frequency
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
      end

      class RecurringCredit < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute access_amount
        #   The amount of commit to grant.
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCredit::AccessAmount]
        required :access_amount, -> { MetronomeSDK::ContractV2::RecurringCredit::AccessAmount }

        # @!attribute anchor_date
        #   The date this recurring commit's billing periods are anchored to.
        #
        #   @return [Time]
        required :anchor_date, Time

        # @!attribute commit_duration
        #   The amount of time the created commits will be valid for
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCredit::CommitDuration]
        required :commit_duration, -> { MetronomeSDK::ContractV2::RecurringCredit::CommitDuration }

        # @!attribute priority
        #   Will be passed down to the individual commits
        #
        #   @return [Float]
        required :priority, Float

        # @!attribute product
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCredit::Product]
        required :product, -> { MetronomeSDK::ContractV2::RecurringCredit::Product }

        # @!attribute rate_type
        #   Whether the created commits will use the commit rate or list rate
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::RateType]
        required :rate_type, enum: -> { MetronomeSDK::ContractV2::RecurringCredit::RateType }

        # @!attribute starting_at
        #   Determines the start time for the first commit
        #
        #   @return [Time]
        required :starting_at, Time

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

        # @!attribute contract
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCredit::Contract, nil]
        optional :contract, -> { MetronomeSDK::ContractV2::RecurringCredit::Contract }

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
        #   Determines when the contract will stop creating recurring commits. Optional
        #
        #   @return [Time, nil]
        optional :ending_before, Time

        # @!attribute hierarchy_configuration
        #   Optional configuration for recurring credit hierarchy access control
        #
        #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
        optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

        # @!attribute name
        #   Displayed on invoices. Will be passed through to the individual commits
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
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::Proration, nil]
        optional :proration, enum: -> { MetronomeSDK::ContractV2::RecurringCredit::Proration }

        # @!attribute proration_rounding
        #   Rounding configuration for prorated recurring credit amounts.
        #
        #   @return [MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding, nil]
        optional :proration_rounding,
                 -> { MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding },
                 nil?: true

        # @!attribute recurrence_frequency
        #   The frequency at which the recurring commits will be created. If not provided: -
        #   The commits will be created on the usage invoice frequency. If provided: - The
        #   period defined in the duration will correspond to this frequency. - Commits will
        #   be created aligned with the recurring commit's starting_at rather than the usage
        #   invoice dates. - Daily recurring commits have a limit of one per contract, and
        #   are unable to be created with seat-based subscriptions
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::RecurrenceFrequency, nil]
        optional :recurrence_frequency,
                 enum: -> { MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency }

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
        #   specifiers to contribute to a commit's or credit's drawdown.
        #
        #   @return [Array<MetronomeSDK::Models::CommitSpecifier>, nil]
        optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifier] }

        # @!attribute subscription_config
        #   Attach a subscription to the recurring commit/credit.
        #
        #   @return [MetronomeSDK::Models::RecurringCommitSubscriptionConfig, nil]
        optional :subscription_config, -> { MetronomeSDK::RecurringCommitSubscriptionConfig }

        # @!method initialize(id:, access_amount:, anchor_date:, commit_duration:, priority:, product:, rate_type:, starting_at:, applicable_product_ids: nil, applicable_product_tags: nil, contract: nil, custom_fields: nil, description: nil, ending_before: nil, hierarchy_configuration: nil, name: nil, netsuite_sales_order_id: nil, proration: nil, proration_rounding: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::RecurringCredit} for more details.
        #
        #   @param id [String]
        #
        #   @param access_amount [MetronomeSDK::Models::ContractV2::RecurringCredit::AccessAmount] The amount of commit to grant.
        #
        #   @param anchor_date [Time] The date this recurring commit's billing periods are anchored to.
        #
        #   @param commit_duration [MetronomeSDK::Models::ContractV2::RecurringCredit::CommitDuration] The amount of time the created commits will be valid for
        #
        #   @param priority [Float] Will be passed down to the individual commits
        #
        #   @param product [MetronomeSDK::Models::ContractV2::RecurringCredit::Product]
        #
        #   @param rate_type [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::RateType] Whether the created commits will use the commit rate or list rate
        #
        #   @param starting_at [Time] Determines the start time for the first commit
        #
        #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
        #
        #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
        #
        #   @param contract [MetronomeSDK::Models::ContractV2::RecurringCredit::Contract]
        #
        #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @param description [String] Will be passed down to the individual commits
        #
        #   @param ending_before [Time] Determines when the contract will stop creating recurring commits. Optional
        #
        #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring credit hierarchy access control
        #
        #   @param name [String] Displayed on invoices. Will be passed through to the individual commits
        #
        #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
        #
        #   @param proration [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::Proration] Determines whether the first and last commit will be prorated. If not provided,
        #
        #   @param proration_rounding [MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding, nil] Rounding configuration for prorated recurring credit amounts.
        #
        #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
        #
        #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
        #
        #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
        #
        #   @param subscription_config [MetronomeSDK::Models::RecurringCommitSubscriptionConfig] Attach a subscription to the recurring commit/credit.

        # @see MetronomeSDK::Models::ContractV2::RecurringCredit#access_amount
        class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute credit_type_id
          #   This ID identifies the credit type for the access amount. Quantity-based
          #   recurring commits and credits return the null credit type UUID.
          #
          #   @return [String]
          required :credit_type_id, String

          # @!attribute unit_price
          #
          #   @return [Float]
          required :unit_price, Float

          # @!attribute access_type
          #   Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          #   dollar cost of usage. `QUANTITY` deducts the number of units used.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::AccessAmount::AccessType, nil]
          optional :access_type, enum: -> { MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType }

          # @!attribute quantity
          #
          #   @return [Float, nil]
          optional :quantity, Float

          # @!method initialize(credit_type_id:, unit_price:, access_type: nil, quantity: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::RecurringCredit::AccessAmount} for more
          #   details.
          #
          #   The amount of commit to grant.
          #
          #   @param credit_type_id [String] This ID identifies the credit type for the access amount. Quantity-based recurri
          #
          #   @param unit_price [Float]
          #
          #   @param access_type [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
          #
          #   @param quantity [Float]

          # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          # dollar cost of usage. `QUANTITY` deducts the number of units used.
          #
          # @see MetronomeSDK::Models::ContractV2::RecurringCredit::AccessAmount#access_type
          module AccessType
            extend MetronomeSDK::Internal::Type::Enum

            SPEND = :SPEND
            QUANTITY = :QUANTITY

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCredit#commit_duration
        class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute value
          #
          #   @return [Float]
          required :value, Float

          # @!attribute unit
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::CommitDuration::Unit, nil]
          optional :unit, enum: -> { MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::Unit }

          # @!method initialize(value:, unit: nil)
          #   The amount of time the created commits will be valid for
          #
          #   @param value [Float]
          #   @param unit [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::CommitDuration::Unit]

          # @see MetronomeSDK::Models::ContractV2::RecurringCredit::CommitDuration#unit
          module Unit
            extend MetronomeSDK::Internal::Type::Enum

            PERIODS = :PERIODS

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCredit#product
        class Product < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!method initialize(id:, name:)
          #   @param id [String]
          #   @param name [String]
        end

        # Whether the created commits will use the commit rate or list rate
        #
        # @see MetronomeSDK::Models::ContractV2::RecurringCredit#rate_type
        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          COMMIT_RATE = :COMMIT_RATE
          LIST_RATE = :LIST_RATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCredit#contract
        class Contract < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        # Determines whether the first and last commit will be prorated. If not provided,
        # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
        #
        # @see MetronomeSDK::Models::ContractV2::RecurringCredit#proration
        module Proration
          extend MetronomeSDK::Internal::Type::Enum

          NONE = :NONE
          FIRST = :FIRST
          LAST = :LAST
          FIRST_AND_LAST = :FIRST_AND_LAST

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::RecurringCredit#proration_rounding
        class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access
          #
          #   @return [MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding::Access, nil]
          optional :access, -> { MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access }

          # @!method initialize(access: nil)
          #   Rounding configuration for prorated recurring credit amounts.
          #
          #   @param access [MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding::Access]

          # @see MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding#access
          class Access < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute decimal_places
            #   Number of decimal places to round to. Applied directly to the stored monetary
            #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
            #   nearest 100 in the stored unit).
            #
            #   @return [Float]
            required :decimal_places, Float

            # @!attribute rounding_method
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod]
            required :rounding_method,
                     enum: -> { MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod }

            # @!method initialize(decimal_places:, rounding_method:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding::Access}
            #   for more details.
            #
            #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
            #
            #   @param rounding_method [Symbol, MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod]

            # @see MetronomeSDK::Models::ContractV2::RecurringCredit::ProrationRounding::Access#rounding_method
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

        # The frequency at which the recurring commits will be created. If not provided: -
        # The commits will be created on the usage invoice frequency. If provided: - The
        # period defined in the duration will correspond to this frequency. - Commits will
        # be created aligned with the recurring commit's starting_at rather than the usage
        # invoice dates. - Daily recurring commits have a limit of one per contract, and
        # are unable to be created with seat-based subscriptions
        #
        # @see MetronomeSDK::Models::ContractV2::RecurringCredit#recurrence_frequency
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
      end

      class ResellerRoyalty < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute reseller_type
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::ResellerRoyalty::ResellerType]
        required :reseller_type, enum: -> { MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType }

        # @!attribute segments
        #
        #   @return [Array<MetronomeSDK::Models::ContractV2::ResellerRoyalty::Segment>]
        required :segments,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::ResellerRoyalty::Segment] }

        # @!method initialize(reseller_type:, segments:)
        #   @param reseller_type [Symbol, MetronomeSDK::Models::ContractV2::ResellerRoyalty::ResellerType]
        #   @param segments [Array<MetronomeSDK::Models::ContractV2::ResellerRoyalty::Segment>]

        # @see MetronomeSDK::Models::ContractV2::ResellerRoyalty#reseller_type
        module ResellerType
          extend MetronomeSDK::Internal::Type::Enum

          AWS = :AWS
          AWS_PRO_SERVICE = :AWS_PRO_SERVICE
          GCP = :GCP
          GCP_PRO_SERVICE = :GCP_PRO_SERVICE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class Segment < MetronomeSDK::Internal::Type::BaseModel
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
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::ResellerRoyalty::Segment::ResellerType]
          required :reseller_type, enum: -> { MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType }

          # @!attribute starting_at
          #
          #   @return [Time]
          required :starting_at, Time

          # @!attribute applicable_product_ids
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute applicable_product_tags
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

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

          # @!attribute ending_before
          #
          #   @return [Time, nil]
          optional :ending_before, Time

          # @!attribute gcp_account_id
          #
          #   @return [String, nil]
          optional :gcp_account_id, String

          # @!attribute gcp_offer_id
          #
          #   @return [String, nil]
          optional :gcp_offer_id, String

          # @!attribute reseller_contract_value
          #
          #   @return [Float, nil]
          optional :reseller_contract_value, Float

          # @!method initialize(fraction:, netsuite_reseller_id:, reseller_type:, starting_at:, applicable_product_ids: nil, applicable_product_tags: nil, aws_account_number: nil, aws_offer_id: nil, aws_payer_reference_id: nil, ending_before: nil, gcp_account_id: nil, gcp_offer_id: nil, reseller_contract_value: nil)
          #   @param fraction [Float]
          #   @param netsuite_reseller_id [String]
          #   @param reseller_type [Symbol, MetronomeSDK::Models::ContractV2::ResellerRoyalty::Segment::ResellerType]
          #   @param starting_at [Time]
          #   @param applicable_product_ids [Array<String>]
          #   @param applicable_product_tags [Array<String>]
          #   @param aws_account_number [String]
          #   @param aws_offer_id [String]
          #   @param aws_payer_reference_id [String]
          #   @param ending_before [Time]
          #   @param gcp_account_id [String]
          #   @param gcp_offer_id [String]
          #   @param reseller_contract_value [Float]

          # @see MetronomeSDK::Models::ContractV2::ResellerRoyalty::Segment#reseller_type
          module ResellerType
            extend MetronomeSDK::Internal::Type::Enum

            AWS = :AWS
            AWS_PRO_SERVICE = :AWS_PRO_SERVICE
            GCP = :GCP
            GCP_PRO_SERVICE = :GCP_PRO_SERVICE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end

      class RevenueSystemConfigurationSchedule < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute effective_at
        #   The date this revenue system configuration became or becomes active.
        #
        #   @return [Time]
        required :effective_at, Time

        # @!attribute revenue_system_configuration
        #
        #   @return [MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration, nil]
        required :revenue_system_configuration,
                 -> {
                   MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration
                 },
                 nil?: true

        # @!attribute effective_until
        #   The date this revenue system configuration is superseded by the next entry. Null
        #   for the last entry in the schedule.
        #
        #   @return [Time, nil]
        optional :effective_until, Time

        # @!method initialize(effective_at:, revenue_system_configuration:, effective_until: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule} for more
        #   details.
        #
        #   @param effective_at [Time] The date this revenue system configuration became or becomes active.
        #
        #   @param revenue_system_configuration [MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration, nil]
        #
        #   @param effective_until [Time] The date this revenue system configuration is superseded by the next entry. Null

        # @see MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule#revenue_system_configuration
        class RevenueSystemConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #   ID of the revenue system configuration.
          #
          #   @return [String]
          required :id, String

          # @!attribute configuration
          #   Configuration for the revenue system. The structure of this object is specific
          #   to the provider.
          #
          #   @return [Hash{Symbol=>Object}]
          required :configuration, MetronomeSDK::Internal::Type::HashOf[MetronomeSDK::Internal::Type::Unknown]

          # @!attribute customer_id
          #
          #   @return [String]
          required :customer_id, String

          # @!attribute delivery_method_id
          #   ID of the delivery method used for this customer configuration.
          #
          #   @return [String]
          required :delivery_method_id, String

          # @!attribute provider
          #   The revenue system provider (e.g. netsuite).
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider]
          required :provider,
                   enum: -> { MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider }

          # @!attribute archived_at
          #
          #   @return [Time, nil]
          optional :archived_at, Time, nil?: true

          # @!attribute delivery_method
          #   The method to use for delivering data to the revenue system.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod, nil]
          optional :delivery_method,
                   enum: -> { MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod }

          # @!attribute delivery_method_configuration
          #   Configuration for the delivery method. The structure of this object is specific
          #   to the delivery method.
          #
          #   @return [Hash{Symbol=>Object}, nil]
          optional :delivery_method_configuration,
                   MetronomeSDK::Internal::Type::HashOf[MetronomeSDK::Internal::Type::Unknown]

          # @!method initialize(id:, configuration:, customer_id:, delivery_method_id:, provider:, archived_at: nil, delivery_method: nil, delivery_method_configuration: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration}
          #   for more details.
          #
          #   @param id [String] ID of the revenue system configuration.
          #
          #   @param configuration [Hash{Symbol=>Object}] Configuration for the revenue system. The structure of this object is specific t
          #
          #   @param customer_id [String]
          #
          #   @param delivery_method_id [String] ID of the delivery method used for this customer configuration.
          #
          #   @param provider [Symbol, MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider] The revenue system provider (e.g. netsuite).
          #
          #   @param archived_at [Time, nil]
          #
          #   @param delivery_method [Symbol, MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod] The method to use for delivering data to the revenue system.
          #
          #   @param delivery_method_configuration [Hash{Symbol=>Object}] Configuration for the delivery method. The structure of this object is specific

          # The revenue system provider (e.g. netsuite).
          #
          # @see MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration#provider
          module Provider
            extend MetronomeSDK::Internal::Type::Enum

            NETSUITE = :netsuite

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The method to use for delivering data to the revenue system.
          #
          # @see MetronomeSDK::Models::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration#delivery_method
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
      #
      # @see MetronomeSDK::Models::ContractV2#scheduled_charges_on_usage_invoices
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
        #   @return [Array<MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier>]
        required :applicable_spend_specifiers,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier] }

        # @!attribute credit_type_id
        #
        #   @return [String]
        required :credit_type_id, String

        # @!attribute reset_frequency
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::SpendTracker::ResetFrequency]
        required :reset_frequency, enum: -> { MetronomeSDK::ContractV2::SpendTracker::ResetFrequency }

        # @!attribute accumulated_spend
        #
        #   @return [MetronomeSDK::Models::ContractV2::SpendTracker::AccumulatedSpend, nil]
        optional :accumulated_spend, -> { MetronomeSDK::ContractV2::SpendTracker::AccumulatedSpend }

        # @!method initialize(alias_:, applicable_spend_specifiers:, credit_type_id:, reset_frequency:, accumulated_spend: nil)
        #   @param alias_ [String] Human-readable identifier, unique per contract.
        #
        #   @param applicable_spend_specifiers [Array<MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier>]
        #
        #   @param credit_type_id [String]
        #
        #   @param reset_frequency [Symbol, MetronomeSDK::Models::ContractV2::SpendTracker::ResetFrequency]
        #
        #   @param accumulated_spend [MetronomeSDK::Models::ContractV2::SpendTracker::AccumulatedSpend]

        class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute sources
          #
          #   @return [Array<Symbol, MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source>]
          required :sources,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[enum: MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source] }

          # @!attribute spend_type
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType]
          required :spend_type,
                   enum: -> { MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType }

          # @!attribute discounted
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted, nil]
          optional :discounted,
                   enum: -> { MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted }

          # @!method initialize(sources:, spend_type:, discounted: nil)
          #   @param sources [Array<Symbol, MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source>]
          #   @param spend_type [Symbol, MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType]
          #   @param discounted [Symbol, MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted]

          module Source
            extend MetronomeSDK::Internal::Type::Enum

            THRESHOLD_RECHARGE = :THRESHOLD_RECHARGE
            MANUAL = :MANUAL

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier#spend_type
          module SpendType
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_PURCHASE = :COMMIT_PURCHASE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::ContractV2::SpendTracker::ApplicableSpendSpecifier#discounted
          module Discounted
            extend MetronomeSDK::Internal::Type::Enum

            ANY = :ANY
            DISCOUNTED_ONLY = :DISCOUNTED_ONLY
            UNDISCOUNTED_ONLY = :UNDISCOUNTED_ONLY

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::SpendTracker#reset_frequency
        module ResetFrequency
          extend MetronomeSDK::Internal::Type::Enum

          BILLING_PERIOD = :BILLING_PERIOD

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::SpendTracker#accumulated_spend
        class AccumulatedSpend < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute amount
          #
          #   @return [Float]
          required :amount, Float

          # @!attribute period_ending_before
          #
          #   @return [Time]
          required :period_ending_before, Time

          # @!attribute period_starting_at
          #
          #   @return [Time]
          required :period_starting_at, Time

          # @!method initialize(amount:, period_ending_before:, period_starting_at:)
          #   @param amount [Float]
          #   @param period_ending_before [Time]
          #   @param period_starting_at [Time]
        end
      end

      class Subscription < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute billing_periods
        #   Previous, current, and next billing periods for the subscription.
        #
        #   @return [MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods]
        required :billing_periods, -> { MetronomeSDK::ContractV2::Subscription::BillingPeriods }

        # @!attribute collection_schedule
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::CollectionSchedule]
        required :collection_schedule, enum: -> { MetronomeSDK::ContractV2::Subscription::CollectionSchedule }

        # @!attribute created_at
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute proration
        #
        #   @return [MetronomeSDK::Models::ContractV2::Subscription::Proration]
        required :proration, -> { MetronomeSDK::ContractV2::Subscription::Proration }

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
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::QuantityManagementMode]
        required :quantity_management_mode,
                 enum: -> { MetronomeSDK::ContractV2::Subscription::QuantityManagementMode }

        # @!attribute quantity_schedule
        #   List of quantity schedule items for the subscription. Only includes the current
        #   quantity and future quantity changes.
        #
        #   @return [Array<MetronomeSDK::Models::ContractV2::Subscription::QuantitySchedule>]
        required :quantity_schedule,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractV2::Subscription::QuantitySchedule] }

        # @!attribute starting_at
        #
        #   @return [Time]
        required :starting_at, Time

        # @!attribute subscription_rate
        #
        #   @return [MetronomeSDK::Models::ContractV2::Subscription::SubscriptionRate]
        required :subscription_rate, -> { MetronomeSDK::ContractV2::Subscription::SubscriptionRate }

        # @!attribute id
        #
        #   @return [String, nil]
        optional :id, String

        # @!attribute billing_cycle_config
        #
        #   @return [MetronomeSDK::Models::ContractV2::Subscription::BillingCycleConfig, nil]
        optional :billing_cycle_config, -> { MetronomeSDK::ContractV2::Subscription::BillingCycleConfig }

        # @!attribute custom_credit_type_id
        #   If provided, the subscription's price will be in terms of this custom pricing
        #   unit instead of the fiat currency.
        #
        #   @return [String, nil]
        optional :custom_credit_type_id, String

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
        #
        #   @return [Time, nil]
        optional :ending_before, Time

        # @!attribute fiat_credit_type_id
        #
        #   @return [String, nil]
        optional :fiat_credit_type_id, String

        # @!attribute name
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute paid_quantity
        #
        #   @return [Float, nil]
        optional :paid_quantity, Float

        # @!attribute payment_gate_config
        #
        #   @return [MetronomeSDK::Models::ContractV2::Subscription::PaymentGateConfig, nil]
        optional :payment_gate_config, -> { MetronomeSDK::ContractV2::Subscription::PaymentGateConfig }

        # @!attribute product_custom_fields
        #   Custom fields from the subscription product referenced by
        #   `subscription_rate.product`. These are distinct from the subscription instance's
        #   `custom_fields`.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :product_custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

        # @!attribute seat_config
        #
        #   @return [MetronomeSDK::Models::ContractV2::Subscription::SeatConfig, nil]
        optional :seat_config, -> { MetronomeSDK::ContractV2::Subscription::SeatConfig }

        # @!attribute status
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::Status, nil]
        optional :status, enum: -> { MetronomeSDK::ContractV2::Subscription::Status }

        # @!method initialize(billing_periods:, collection_schedule:, created_at:, proration:, quantity_management_mode:, quantity_schedule:, starting_at:, subscription_rate:, id: nil, billing_cycle_config: nil, custom_credit_type_id: nil, custom_fields: nil, description: nil, ending_before: nil, fiat_credit_type_id: nil, name: nil, paid_quantity: nil, payment_gate_config: nil, product_custom_fields: nil, seat_config: nil, status: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::ContractV2::Subscription} for more details.
        #
        #   @param billing_periods [MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods] Previous, current, and next billing periods for the subscription.
        #
        #   @param collection_schedule [Symbol, MetronomeSDK::Models::ContractV2::Subscription::CollectionSchedule]
        #
        #   @param created_at [Time]
        #
        #   @param proration [MetronomeSDK::Models::ContractV2::Subscription::Proration]
        #
        #   @param quantity_management_mode [Symbol, MetronomeSDK::Models::ContractV2::Subscription::QuantityManagementMode] Determines how the subscription's quantity is controlled. Defaults to QUANTITY_O
        #
        #   @param quantity_schedule [Array<MetronomeSDK::Models::ContractV2::Subscription::QuantitySchedule>] List of quantity schedule items for the subscription. Only includes the current
        #
        #   @param starting_at [Time]
        #
        #   @param subscription_rate [MetronomeSDK::Models::ContractV2::Subscription::SubscriptionRate]
        #
        #   @param id [String]
        #
        #   @param billing_cycle_config [MetronomeSDK::Models::ContractV2::Subscription::BillingCycleConfig]
        #
        #   @param custom_credit_type_id [String] If provided, the subscription's price will be in terms of this custom pricing un
        #
        #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @param description [String]
        #
        #   @param ending_before [Time]
        #
        #   @param fiat_credit_type_id [String]
        #
        #   @param name [String]
        #
        #   @param paid_quantity [Float]
        #
        #   @param payment_gate_config [MetronomeSDK::Models::ContractV2::Subscription::PaymentGateConfig]
        #
        #   @param product_custom_fields [Hash{Symbol=>String}] Custom fields from the subscription product referenced by `subscription_rate.pro
        #
        #   @param seat_config [MetronomeSDK::Models::ContractV2::Subscription::SeatConfig]
        #
        #   @param status [Symbol, MetronomeSDK::Models::ContractV2::Subscription::Status]

        # @see MetronomeSDK::Models::ContractV2::Subscription#billing_periods
        class BillingPeriods < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute current
          #
          #   @return [MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods::Current, nil]
          optional :current, -> { MetronomeSDK::ContractV2::Subscription::BillingPeriods::Current }

          # @!attribute next_
          #
          #   @return [MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods::Next, nil]
          optional :next_,
                   -> {
                     MetronomeSDK::ContractV2::Subscription::BillingPeriods::Next
                   },
                   api_name: :next

          # @!attribute previous
          #
          #   @return [MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods::Previous, nil]
          optional :previous, -> { MetronomeSDK::ContractV2::Subscription::BillingPeriods::Previous }

          # @!method initialize(current: nil, next_: nil, previous: nil)
          #   Previous, current, and next billing periods for the subscription.
          #
          #   @param current [MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods::Current]
          #   @param next_ [MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods::Next]
          #   @param previous [MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods::Previous]

          # @see MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods#current
          class Current < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute ending_before
            #
            #   @return [Time]
            required :ending_before, Time

            # @!attribute starting_at
            #
            #   @return [Time]
            required :starting_at, Time

            # @!method initialize(ending_before:, starting_at:)
            #   @param ending_before [Time]
            #   @param starting_at [Time]
          end

          # @see MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods#next_
          class Next < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute ending_before
            #
            #   @return [Time]
            required :ending_before, Time

            # @!attribute starting_at
            #
            #   @return [Time]
            required :starting_at, Time

            # @!method initialize(ending_before:, starting_at:)
            #   @param ending_before [Time]
            #   @param starting_at [Time]
          end

          # @see MetronomeSDK::Models::ContractV2::Subscription::BillingPeriods#previous
          class Previous < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute ending_before
            #
            #   @return [Time]
            required :ending_before, Time

            # @!attribute starting_at
            #
            #   @return [Time]
            required :starting_at, Time

            # @!method initialize(ending_before:, starting_at:)
            #   @param ending_before [Time]
            #   @param starting_at [Time]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::Subscription#collection_schedule
        module CollectionSchedule
          extend MetronomeSDK::Internal::Type::Enum

          ADVANCE = :ADVANCE
          ARREARS = :ARREARS

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractV2::Subscription#proration
        class Proration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute invoice_behavior
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::Proration::InvoiceBehavior]
          required :invoice_behavior,
                   enum: -> { MetronomeSDK::ContractV2::Subscription::Proration::InvoiceBehavior }

          # @!attribute is_prorated
          #
          #   @return [Boolean]
          required :is_prorated, MetronomeSDK::Internal::Type::Boolean

          # @!attribute rounding
          #
          #   @return [MetronomeSDK::Models::ContractV2::Subscription::Proration::Rounding, nil]
          optional :rounding, -> { MetronomeSDK::ContractV2::Subscription::Proration::Rounding }

          # @!method initialize(invoice_behavior:, is_prorated:, rounding: nil)
          #   @param invoice_behavior [Symbol, MetronomeSDK::Models::ContractV2::Subscription::Proration::InvoiceBehavior]
          #   @param is_prorated [Boolean]
          #   @param rounding [MetronomeSDK::Models::ContractV2::Subscription::Proration::Rounding]

          # @see MetronomeSDK::Models::ContractV2::Subscription::Proration#invoice_behavior
          module InvoiceBehavior
            extend MetronomeSDK::Internal::Type::Enum

            BILL_IMMEDIATELY = :BILL_IMMEDIATELY
            BILL_ON_NEXT_COLLECTION_DATE = :BILL_ON_NEXT_COLLECTION_DATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::ContractV2::Subscription::Proration#rounding
          class Rounding < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute decimal_places
            #   Number of decimal places to round to. Applied directly to the stored monetary
            #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
            #   nearest 100 in the stored unit).
            #
            #   @return [Float]
            required :decimal_places, Float

            # @!attribute rounding_method
            #
            #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::Proration::Rounding::RoundingMethod]
            required :rounding_method,
                     enum: -> { MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod }

            # @!method initialize(decimal_places:, rounding_method:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractV2::Subscription::Proration::Rounding} for more
            #   details.
            #
            #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
            #
            #   @param rounding_method [Symbol, MetronomeSDK::Models::ContractV2::Subscription::Proration::Rounding::RoundingMethod]

            # @see MetronomeSDK::Models::ContractV2::Subscription::Proration::Rounding#rounding_method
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
        # @see MetronomeSDK::Models::ContractV2::Subscription#quantity_management_mode
        module QuantityManagementMode
          extend MetronomeSDK::Internal::Type::Enum

          SEAT_BASED = :SEAT_BASED
          QUANTITY_ONLY = :QUANTITY_ONLY

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class QuantitySchedule < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute quantity
          #
          #   @return [Float]
          required :quantity, Float

          # @!attribute starting_at
          #
          #   @return [Time]
          required :starting_at, Time

          # @!attribute ending_before
          #
          #   @return [Time, nil]
          optional :ending_before, Time

          # @!method initialize(quantity:, starting_at:, ending_before: nil)
          #   @param quantity [Float]
          #   @param starting_at [Time]
          #   @param ending_before [Time]
        end

        # @see MetronomeSDK::Models::ContractV2::Subscription#subscription_rate
        class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute billing_frequency
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::SubscriptionRate::BillingFrequency]
          required :billing_frequency,
                   enum: -> { MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency }

          # @!attribute product
          #
          #   @return [MetronomeSDK::Models::ContractV2::Subscription::SubscriptionRate::Product]
          required :product, -> { MetronomeSDK::ContractV2::Subscription::SubscriptionRate::Product }

          # @!method initialize(billing_frequency:, product:)
          #   @param billing_frequency [Symbol, MetronomeSDK::Models::ContractV2::Subscription::SubscriptionRate::BillingFrequency]
          #   @param product [MetronomeSDK::Models::ContractV2::Subscription::SubscriptionRate::Product]

          # @see MetronomeSDK::Models::ContractV2::Subscription::SubscriptionRate#billing_frequency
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

          # @see MetronomeSDK::Models::ContractV2::Subscription::SubscriptionRate#product
          class Product < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute name
            #
            #   @return [String]
            required :name, String

            # @!method initialize(id:, name:)
            #   @param id [String]
            #   @param name [String]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::Subscription#billing_cycle_config
        class BillingCycleConfig < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute anchor_date
          #   The date this subscription's billing cycle is anchored to.
          #
          #   @return [Time]
          required :anchor_date, Time

          # @!attribute invoice_placement
          #   Controls whether this subscription consolidates onto usage invoices or gets its
          #   own scheduled invoice.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement]
          required :invoice_placement,
                   enum: -> { MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement }

          # @!method initialize(anchor_date:, invoice_placement:)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::Subscription::BillingCycleConfig} for more
          #   details.
          #
          #   @param anchor_date [Time] The date this subscription's billing cycle is anchored to.
          #
          #   @param invoice_placement [Symbol, MetronomeSDK::Models::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement] Controls whether this subscription consolidates onto usage invoices or gets its

          # Controls whether this subscription consolidates onto usage invoices or gets its
          # own scheduled invoice.
          #
          # @see MetronomeSDK::Models::ContractV2::Subscription::BillingCycleConfig#invoice_placement
          module InvoicePlacement
            extend MetronomeSDK::Internal::Type::Enum

            ON_SCHEDULED_INVOICE = :ON_SCHEDULED_INVOICE
            ON_USAGE_INVOICE = :ON_USAGE_INVOICE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::Subscription#payment_gate_config
        class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute payment_gate_type
          #   Successful Stripe payment gates access to the subscription.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::PaymentGateConfig::PaymentGateType]
          required :payment_gate_type,
                   enum: -> { MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::PaymentGateType }

          # @!attribute tax_type
          #   Determines whether Stripe calculates tax for the payment-gated subscription.
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractV2::Subscription::PaymentGateConfig::TaxType, nil]
          optional :tax_type, enum: -> { MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType }

          # @!method initialize(payment_gate_type:, tax_type: nil)
          #   @param payment_gate_type [Symbol, MetronomeSDK::Models::ContractV2::Subscription::PaymentGateConfig::PaymentGateType] Successful Stripe payment gates access to the subscription.
          #
          #   @param tax_type [Symbol, MetronomeSDK::Models::ContractV2::Subscription::PaymentGateConfig::TaxType] Determines whether Stripe calculates tax for the payment-gated subscription.

          # Successful Stripe payment gates access to the subscription.
          #
          # @see MetronomeSDK::Models::ContractV2::Subscription::PaymentGateConfig#payment_gate_type
          module PaymentGateType
            extend MetronomeSDK::Internal::Type::Enum

            STRIPE = :STRIPE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Determines whether Stripe calculates tax for the payment-gated subscription.
          #
          # @see MetronomeSDK::Models::ContractV2::Subscription::PaymentGateConfig#tax_type
          module TaxType
            extend MetronomeSDK::Internal::Type::Enum

            NONE = :NONE
            STRIPE = :STRIPE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractV2::Subscription#seat_config
        class SeatConfig < MetronomeSDK::Internal::Type::BaseModel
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

          # @!method initialize(seat_group_key:)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractV2::Subscription::SeatConfig} for more details.
          #
          #   @param seat_group_key [String] The property name, sent on usage events, that identifies the seat ID associated
        end

        # @see MetronomeSDK::Models::ContractV2::Subscription#status
        module Status
          extend MetronomeSDK::Internal::Type::Enum

          NOT_STARTED = :NOT_STARTED
          INCOMPLETE = :INCOMPLETE
          ACTIVE = :ACTIVE
          UNPAID = :UNPAID
          ENDED = :ENDED

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
