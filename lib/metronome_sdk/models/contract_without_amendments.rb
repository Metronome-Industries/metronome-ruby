# frozen_string_literal: true

module MetronomeSDK
  module Models
    class ContractWithoutAmendments < MetronomeSDK::Internal::Type::BaseModel
      # @!attribute commits
      #
      #   @return [Array<MetronomeSDK::Models::Commit>]
      required :commits, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Commit] }

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute created_by
      #
      #   @return [String]
      required :created_by, String

      # @!attribute overrides
      #
      #   @return [Array<MetronomeSDK::Models::Override>]
      required :overrides, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Override] }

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
      #   @return [Array<MetronomeSDK::Models::ContractWithoutAmendments::Transition>]
      required :transitions,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractWithoutAmendments::Transition] }

      # @!attribute usage_statement_schedule
      #
      #   @return [MetronomeSDK::Models::ContractWithoutAmendments::UsageStatementSchedule]
      required :usage_statement_schedule, -> { MetronomeSDK::ContractWithoutAmendments::UsageStatementSchedule }

      # @!attribute credits
      #
      #   @return [Array<MetronomeSDK::Models::Credit>, nil]
      optional :credits, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Credit] }

      # @!attribute discounts
      #   This field's availability is dependent on your client's
      #
      #   @return [Array<MetronomeSDK::Models::Discount>, nil]
      optional :discounts, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Discount] }

      # @!attribute ending_before
      #
      #   @return [Time, nil]
      optional :ending_before, Time

      # @!attribute hierarchy_configuration
      #   Either a **parent** configuration with a list of children or a **child**
      #   configuration with a single parent.
      #
      #   @return [MetronomeSDK::Models::HierarchyConfiguration::ParentHierarchyConfiguration, MetronomeSDK::Models::HierarchyConfiguration::ChildHierarchyConfiguration, nil]
      optional :hierarchy_configuration, union: -> { MetronomeSDK::HierarchyConfiguration }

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
      #   @return [MetronomeSDK::Models::PrepaidBalanceThresholdConfiguration, nil]
      optional :prepaid_balance_threshold_configuration,
               -> { MetronomeSDK::PrepaidBalanceThresholdConfiguration }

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
      #   @return [Array<MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit>, nil]
      optional :recurring_commits,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractWithoutAmendments::RecurringCommit] }

      # @!attribute recurring_credits
      #
      #   @return [Array<MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit>, nil]
      optional :recurring_credits,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractWithoutAmendments::RecurringCredit] }

      # @!attribute reseller_royalties
      #   This field's availability is dependent on your client's configuration.
      #
      #   @return [Array<MetronomeSDK::Models::ContractWithoutAmendments::ResellerRoyalty>, nil]
      optional :reseller_royalties,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractWithoutAmendments::ResellerRoyalty] }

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
      #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::ScheduledChargesOnUsageInvoices, nil]
      optional :scheduled_charges_on_usage_invoices,
               enum: -> { MetronomeSDK::ContractWithoutAmendments::ScheduledChargesOnUsageInvoices }

      # @!attribute spend_threshold_configuration
      #
      #   @return [MetronomeSDK::Models::SpendThresholdConfiguration, nil]
      optional :spend_threshold_configuration, -> { MetronomeSDK::SpendThresholdConfiguration }

      # @!attribute spend_trackers
      #   Spend trackers attached to this contract.
      #
      #   @return [Array<MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker>, nil]
      optional :spend_trackers,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractWithoutAmendments::SpendTracker] }

      # @!attribute total_contract_value
      #   This field's availability is dependent on your client's configuration.
      #
      #   @return [Float, nil]
      optional :total_contract_value, Float

      # @!attribute usage_filter
      #
      #   @return [MetronomeSDK::Models::ContractWithoutAmendments::UsageFilter, nil]
      optional :usage_filter, -> { MetronomeSDK::ContractWithoutAmendments::UsageFilter }

      # @!method initialize(commits:, created_at:, created_by:, overrides:, scheduled_charges:, starting_at:, transitions:, usage_statement_schedule:, credits: nil, discounts: nil, ending_before: nil, hierarchy_configuration: nil, name: nil, net_payment_terms_days: nil, netsuite_sales_order_id: nil, prepaid_balance_threshold_configuration: nil, professional_services: nil, rate_card_id: nil, recurring_commits: nil, recurring_credits: nil, reseller_royalties: nil, salesforce_opportunity_id: nil, scheduled_charges_on_usage_invoices: nil, spend_threshold_configuration: nil, spend_trackers: nil, total_contract_value: nil, usage_filter: nil)
      #   Some parameter documentations has been truncated, see
      #   {MetronomeSDK::Models::ContractWithoutAmendments} for more details.
      #
      #   @param commits [Array<MetronomeSDK::Models::Commit>]
      #
      #   @param created_at [Time]
      #
      #   @param created_by [String]
      #
      #   @param overrides [Array<MetronomeSDK::Models::Override>]
      #
      #   @param scheduled_charges [Array<MetronomeSDK::Models::ScheduledCharge>]
      #
      #   @param starting_at [Time]
      #
      #   @param transitions [Array<MetronomeSDK::Models::ContractWithoutAmendments::Transition>]
      #
      #   @param usage_statement_schedule [MetronomeSDK::Models::ContractWithoutAmendments::UsageStatementSchedule]
      #
      #   @param credits [Array<MetronomeSDK::Models::Credit>]
      #
      #   @param discounts [Array<MetronomeSDK::Models::Discount>] This field's availability is dependent on your client's
      #
      #   @param ending_before [Time]
      #
      #   @param hierarchy_configuration [MetronomeSDK::Models::HierarchyConfiguration::ParentHierarchyConfiguration, MetronomeSDK::Models::HierarchyConfiguration::ChildHierarchyConfiguration] Either a **parent** configuration with a list of children or a **child** configu
      #
      #   @param name [String]
      #
      #   @param net_payment_terms_days [Float]
      #
      #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
      #
      #   @param prepaid_balance_threshold_configuration [MetronomeSDK::Models::PrepaidBalanceThresholdConfiguration]
      #
      #   @param professional_services [Array<MetronomeSDK::Models::ProService>] This field's availability is dependent on your client's configuration.
      #
      #   @param rate_card_id [String]
      #
      #   @param recurring_commits [Array<MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit>]
      #
      #   @param recurring_credits [Array<MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit>]
      #
      #   @param reseller_royalties [Array<MetronomeSDK::Models::ContractWithoutAmendments::ResellerRoyalty>] This field's availability is dependent on your client's configuration.
      #
      #   @param salesforce_opportunity_id [String] This field's availability is dependent on your client's configuration.
      #
      #   @param scheduled_charges_on_usage_invoices [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::ScheduledChargesOnUsageInvoices] Determines which scheduled and commit charges to consolidate onto the Contract's
      #
      #   @param spend_threshold_configuration [MetronomeSDK::Models::SpendThresholdConfiguration]
      #
      #   @param spend_trackers [Array<MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker>] Spend trackers attached to this contract.
      #
      #   @param total_contract_value [Float] This field's availability is dependent on your client's configuration.
      #
      #   @param usage_filter [MetronomeSDK::Models::ContractWithoutAmendments::UsageFilter]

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
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::Transition::Type]
        required :type, enum: -> { MetronomeSDK::ContractWithoutAmendments::Transition::Type }

        # @!method initialize(from_contract_id:, to_contract_id:, type:)
        #   @param from_contract_id [String]
        #   @param to_contract_id [String]
        #   @param type [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::Transition::Type]

        # @see MetronomeSDK::Models::ContractWithoutAmendments::Transition#type
        module Type
          extend MetronomeSDK::Internal::Type::Enum

          RENEWAL = :RENEWAL

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see MetronomeSDK::Models::ContractWithoutAmendments#usage_statement_schedule
      class UsageStatementSchedule < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute billing_anchor_date
        #   Contract usage statements follow a selected cadence based on this date.
        #
        #   @return [Time]
        required :billing_anchor_date, Time

        # @!attribute frequency
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::UsageStatementSchedule::Frequency]
        required :frequency,
                 enum: -> { MetronomeSDK::ContractWithoutAmendments::UsageStatementSchedule::Frequency }

        # @!method initialize(billing_anchor_date:, frequency:)
        #   @param billing_anchor_date [Time] Contract usage statements follow a selected cadence based on this date.
        #
        #   @param frequency [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::UsageStatementSchedule::Frequency]

        # @see MetronomeSDK::Models::ContractWithoutAmendments::UsageStatementSchedule#frequency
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

      class RecurringCommit < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute access_amount
        #   The amount of commit to grant.
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::AccessAmount]
        required :access_amount, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::AccessAmount }

        # @!attribute anchor_date
        #   The date this recurring commit's billing periods are anchored to.
        #
        #   @return [Time]
        required :anchor_date, Time

        # @!attribute commit_duration
        #   The amount of time the created commits will be valid for
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::CommitDuration]
        required :commit_duration, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::CommitDuration }

        # @!attribute priority
        #   Will be passed down to the individual commits
        #
        #   @return [Float]
        required :priority, Float

        # @!attribute product
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::Product]
        required :product, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::Product }

        # @!attribute rate_type
        #   Whether the created commits will use the commit rate or list rate
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::RateType]
        required :rate_type, enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::RateType }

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
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::Contract, nil]
        optional :contract, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::Contract }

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
        #   Optional configuration for recurring commit/credit hierarchy access control
        #
        #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
        optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

        # @!attribute invoice_amount
        #   The amount the customer should be billed for the commit. Not required.
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::InvoiceAmount, nil]
        optional :invoice_amount, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::InvoiceAmount }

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
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::Proration, nil]
        optional :proration, enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::Proration }

        # @!attribute proration_rounding
        #   Rounding configuration for prorated recurring commit amounts.
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding, nil]
        optional :proration_rounding,
                 -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::ProrationRounding },
                 nil?: true

        # @!attribute recurrence_frequency
        #   The frequency at which the recurring commits will be created. If not provided: -
        #   The commits will be created on the usage invoice frequency. If provided: - The
        #   period defined in the duration will correspond to this frequency. - Commits will
        #   be created aligned with the recurring commit's starting_at rather than the usage
        #   invoice dates. - Daily recurring commits have a limit of one per contract, and
        #   are unable to be created with seat-based subscriptions
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::RecurrenceFrequency, nil]
        optional :recurrence_frequency,
                 enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::RecurrenceFrequency }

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
        #   {MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit} for more
        #   details.
        #
        #   @param id [String]
        #
        #   @param access_amount [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::AccessAmount] The amount of commit to grant.
        #
        #   @param anchor_date [Time] The date this recurring commit's billing periods are anchored to.
        #
        #   @param commit_duration [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::CommitDuration] The amount of time the created commits will be valid for
        #
        #   @param priority [Float] Will be passed down to the individual commits
        #
        #   @param product [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::Product]
        #
        #   @param rate_type [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::RateType] Whether the created commits will use the commit rate or list rate
        #
        #   @param starting_at [Time] Determines the start time for the first commit
        #
        #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
        #
        #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
        #
        #   @param contract [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::Contract]
        #
        #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @param description [String] Will be passed down to the individual commits
        #
        #   @param ending_before [Time] Determines when the contract will stop creating recurring commits. Optional
        #
        #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring commit/credit hierarchy access control
        #
        #   @param invoice_amount [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::InvoiceAmount] The amount the customer should be billed for the commit. Not required.
        #
        #   @param name [String] Displayed on invoices. Will be passed through to the individual commits
        #
        #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
        #
        #   @param proration [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::Proration] Determines whether the first and last commit will be prorated. If not provided,
        #
        #   @param proration_rounding [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding, nil] Rounding configuration for prorated recurring commit amounts.
        #
        #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
        #
        #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
        #
        #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
        #
        #   @param subscription_config [MetronomeSDK::Models::RecurringCommitSubscriptionConfig] Attach a subscription to the recurring commit/credit.

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#access_amount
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
          #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::AccessAmount::AccessType, nil]
          optional :access_type,
                   enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::AccessAmount::AccessType }

          # @!attribute quantity
          #
          #   @return [Float, nil]
          optional :quantity, Float

          # @!method initialize(credit_type_id:, unit_price:, access_type: nil, quantity: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::AccessAmount}
          #   for more details.
          #
          #   The amount of commit to grant.
          #
          #   @param credit_type_id [String] This ID identifies the credit type for the access amount. Quantity-based recurri
          #
          #   @param unit_price [Float]
          #
          #   @param access_type [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
          #
          #   @param quantity [Float]

          # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          # dollar cost of usage. `QUANTITY` deducts the number of units used.
          #
          # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::AccessAmount#access_type
          module AccessType
            extend MetronomeSDK::Internal::Type::Enum

            SPEND = :SPEND
            QUANTITY = :QUANTITY

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#commit_duration
        class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute value
          #
          #   @return [Float]
          required :value, Float

          # @!attribute unit
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::CommitDuration::Unit, nil]
          optional :unit,
                   enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::CommitDuration::Unit }

          # @!method initialize(value:, unit: nil)
          #   The amount of time the created commits will be valid for
          #
          #   @param value [Float]
          #   @param unit [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::CommitDuration::Unit]

          # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::CommitDuration#unit
          module Unit
            extend MetronomeSDK::Internal::Type::Enum

            PERIODS = :PERIODS

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#product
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
        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#rate_type
        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          COMMIT_RATE = :COMMIT_RATE
          LIST_RATE = :LIST_RATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#contract
        class Contract < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#invoice_amount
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
        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#proration
        module Proration
          extend MetronomeSDK::Internal::Type::Enum

          NONE = :NONE
          FIRST = :FIRST
          LAST = :LAST
          FIRST_AND_LAST = :FIRST_AND_LAST

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#proration_rounding
        class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access
          #
          #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Access, nil]
          optional :access,
                   -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Access }

          # @!attribute invoice
          #
          #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Invoice, nil]
          optional :invoice,
                   -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Invoice }

          # @!method initialize(access: nil, invoice: nil)
          #   Rounding configuration for prorated recurring commit amounts.
          #
          #   @param access [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Access]
          #   @param invoice [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Invoice]

          # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding#access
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
            #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Access::RoundingMethod]
            required :rounding_method,
                     enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Access::RoundingMethod }

            # @!method initialize(decimal_places:, rounding_method:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Access}
            #   for more details.
            #
            #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
            #
            #   @param rounding_method [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Access::RoundingMethod]

            # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Access#rounding_method
            module RoundingMethod
              extend MetronomeSDK::Internal::Type::Enum

              HALF_UP = :HALF_UP
              FLOOR = :FLOOR
              CEILING = :CEILING

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding#invoice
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
            #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Invoice::RoundingMethod]
            required :rounding_method,
                     enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Invoice::RoundingMethod }

            # @!method initialize(decimal_places:, rounding_method:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Invoice}
            #   for more details.
            #
            #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
            #
            #   @param rounding_method [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Invoice::RoundingMethod]

            # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit::ProrationRounding::Invoice#rounding_method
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
        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCommit#recurrence_frequency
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
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::AccessAmount]
        required :access_amount, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::AccessAmount }

        # @!attribute anchor_date
        #   The date this recurring commit's billing periods are anchored to.
        #
        #   @return [Time]
        required :anchor_date, Time

        # @!attribute commit_duration
        #   The amount of time the created commits will be valid for
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::CommitDuration]
        required :commit_duration, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::CommitDuration }

        # @!attribute priority
        #   Will be passed down to the individual commits
        #
        #   @return [Float]
        required :priority, Float

        # @!attribute product
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::Product]
        required :product, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::Product }

        # @!attribute rate_type
        #   Whether the created commits will use the commit rate or list rate
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::RateType]
        required :rate_type, enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::RateType }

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
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::Contract, nil]
        optional :contract, -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::Contract }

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
        #   Optional configuration for recurring commit/credit hierarchy access control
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
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::Proration, nil]
        optional :proration, enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::Proration }

        # @!attribute proration_rounding
        #   Rounding configuration for prorated recurring credit amounts.
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding, nil]
        optional :proration_rounding,
                 -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::ProrationRounding },
                 nil?: true

        # @!attribute recurrence_frequency
        #   The frequency at which the recurring commits will be created. If not provided: -
        #   The commits will be created on the usage invoice frequency. If provided: - The
        #   period defined in the duration will correspond to this frequency. - Commits will
        #   be created aligned with the recurring commit's starting_at rather than the usage
        #   invoice dates. - Daily recurring commits have a limit of one per contract, and
        #   are unable to be created with seat-based subscriptions
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::RecurrenceFrequency, nil]
        optional :recurrence_frequency,
                 enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::RecurrenceFrequency }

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
        #   {MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit} for more
        #   details.
        #
        #   @param id [String]
        #
        #   @param access_amount [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::AccessAmount] The amount of commit to grant.
        #
        #   @param anchor_date [Time] The date this recurring commit's billing periods are anchored to.
        #
        #   @param commit_duration [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::CommitDuration] The amount of time the created commits will be valid for
        #
        #   @param priority [Float] Will be passed down to the individual commits
        #
        #   @param product [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::Product]
        #
        #   @param rate_type [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::RateType] Whether the created commits will use the commit rate or list rate
        #
        #   @param starting_at [Time] Determines the start time for the first commit
        #
        #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
        #
        #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
        #
        #   @param contract [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::Contract]
        #
        #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        #
        #   @param description [String] Will be passed down to the individual commits
        #
        #   @param ending_before [Time] Determines when the contract will stop creating recurring commits. Optional
        #
        #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring commit/credit hierarchy access control
        #
        #   @param name [String] Displayed on invoices. Will be passed through to the individual commits
        #
        #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
        #
        #   @param proration [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::Proration] Determines whether the first and last commit will be prorated. If not provided,
        #
        #   @param proration_rounding [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding, nil] Rounding configuration for prorated recurring credit amounts.
        #
        #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
        #
        #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
        #
        #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
        #
        #   @param subscription_config [MetronomeSDK::Models::RecurringCommitSubscriptionConfig] Attach a subscription to the recurring commit/credit.

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit#access_amount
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
          #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::AccessAmount::AccessType, nil]
          optional :access_type,
                   enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::AccessAmount::AccessType }

          # @!attribute quantity
          #
          #   @return [Float, nil]
          optional :quantity, Float

          # @!method initialize(credit_type_id:, unit_price:, access_type: nil, quantity: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::AccessAmount}
          #   for more details.
          #
          #   The amount of commit to grant.
          #
          #   @param credit_type_id [String] This ID identifies the credit type for the access amount. Quantity-based recurri
          #
          #   @param unit_price [Float]
          #
          #   @param access_type [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
          #
          #   @param quantity [Float]

          # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          # dollar cost of usage. `QUANTITY` deducts the number of units used.
          #
          # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::AccessAmount#access_type
          module AccessType
            extend MetronomeSDK::Internal::Type::Enum

            SPEND = :SPEND
            QUANTITY = :QUANTITY

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit#commit_duration
        class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute value
          #
          #   @return [Float]
          required :value, Float

          # @!attribute unit
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::CommitDuration::Unit, nil]
          optional :unit,
                   enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::CommitDuration::Unit }

          # @!method initialize(value:, unit: nil)
          #   The amount of time the created commits will be valid for
          #
          #   @param value [Float]
          #   @param unit [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::CommitDuration::Unit]

          # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::CommitDuration#unit
          module Unit
            extend MetronomeSDK::Internal::Type::Enum

            PERIODS = :PERIODS

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit#product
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
        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit#rate_type
        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          COMMIT_RATE = :COMMIT_RATE
          LIST_RATE = :LIST_RATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit#contract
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
        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit#proration
        module Proration
          extend MetronomeSDK::Internal::Type::Enum

          NONE = :NONE
          FIRST = :FIRST
          LAST = :LAST
          FIRST_AND_LAST = :FIRST_AND_LAST

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit#proration_rounding
        class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access
          #
          #   @return [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding::Access, nil]
          optional :access,
                   -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::ProrationRounding::Access }

          # @!method initialize(access: nil)
          #   Rounding configuration for prorated recurring credit amounts.
          #
          #   @param access [MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding::Access]

          # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding#access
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
            #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding::Access::RoundingMethod]
            required :rounding_method,
                     enum: -> { MetronomeSDK::ContractWithoutAmendments::RecurringCredit::ProrationRounding::Access::RoundingMethod }

            # @!method initialize(decimal_places:, rounding_method:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding::Access}
            #   for more details.
            #
            #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
            #
            #   @param rounding_method [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding::Access::RoundingMethod]

            # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit::ProrationRounding::Access#rounding_method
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
        # @see MetronomeSDK::Models::ContractWithoutAmendments::RecurringCredit#recurrence_frequency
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
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::ResellerRoyalty::ResellerType]
        required :reseller_type,
                 enum: -> { MetronomeSDK::ContractWithoutAmendments::ResellerRoyalty::ResellerType }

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
        #   @param reseller_type [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::ResellerRoyalty::ResellerType]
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

        # @see MetronomeSDK::Models::ContractWithoutAmendments::ResellerRoyalty#reseller_type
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
      # @see MetronomeSDK::Models::ContractWithoutAmendments#scheduled_charges_on_usage_invoices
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
        #   @return [Array<MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier>]
        required :applicable_spend_specifiers,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier] }

        # @!attribute credit_type_id
        #
        #   @return [String]
        required :credit_type_id, String

        # @!attribute reset_frequency
        #
        #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ResetFrequency]
        required :reset_frequency,
                 enum: -> { MetronomeSDK::ContractWithoutAmendments::SpendTracker::ResetFrequency }

        # @!attribute accumulated_spend
        #
        #   @return [MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::AccumulatedSpend, nil]
        optional :accumulated_spend,
                 -> { MetronomeSDK::ContractWithoutAmendments::SpendTracker::AccumulatedSpend }

        # @!method initialize(alias_:, applicable_spend_specifiers:, credit_type_id:, reset_frequency:, accumulated_spend: nil)
        #   @param alias_ [String] Human-readable identifier, unique per contract.
        #
        #   @param applicable_spend_specifiers [Array<MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier>]
        #
        #   @param credit_type_id [String]
        #
        #   @param reset_frequency [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ResetFrequency]
        #
        #   @param accumulated_spend [MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::AccumulatedSpend]

        class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute sources
          #
          #   @return [Array<Symbol, MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::Source>]
          required :sources,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[enum: MetronomeSDK::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::Source] }

          # @!attribute spend_type
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::SpendType]
          required :spend_type,
                   enum: -> { MetronomeSDK::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::SpendType }

          # @!attribute discounted
          #
          #   @return [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::Discounted, nil]
          optional :discounted,
                   enum: -> { MetronomeSDK::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::Discounted }

          # @!method initialize(sources:, spend_type:, discounted: nil)
          #   @param sources [Array<Symbol, MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::Source>]
          #   @param spend_type [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::SpendType]
          #   @param discounted [Symbol, MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier::Discounted]

          module Source
            extend MetronomeSDK::Internal::Type::Enum

            THRESHOLD_RECHARGE = :THRESHOLD_RECHARGE
            MANUAL = :MANUAL

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier#spend_type
          module SpendType
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_PURCHASE = :COMMIT_PURCHASE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker::ApplicableSpendSpecifier#discounted
          module Discounted
            extend MetronomeSDK::Internal::Type::Enum

            ANY = :ANY
            DISCOUNTED_ONLY = :DISCOUNTED_ONLY
            UNDISCOUNTED_ONLY = :UNDISCOUNTED_ONLY

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker#reset_frequency
        module ResetFrequency
          extend MetronomeSDK::Internal::Type::Enum

          BILLING_PERIOD = :BILLING_PERIOD

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::ContractWithoutAmendments::SpendTracker#accumulated_spend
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

      # @see MetronomeSDK::Models::ContractWithoutAmendments#usage_filter
      class UsageFilter < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute current
        #
        #   @return [MetronomeSDK::Models::BaseUsageFilter, nil]
        required :current, -> { MetronomeSDK::BaseUsageFilter }, nil?: true

        # @!attribute initial
        #
        #   @return [MetronomeSDK::Models::BaseUsageFilter]
        required :initial, -> { MetronomeSDK::BaseUsageFilter }

        # @!attribute updates
        #
        #   @return [Array<MetronomeSDK::Models::ContractWithoutAmendments::UsageFilter::Update>]
        required :updates,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::ContractWithoutAmendments::UsageFilter::Update] }

        # @!method initialize(current:, initial:, updates:)
        #   @param current [MetronomeSDK::Models::BaseUsageFilter, nil]
        #   @param initial [MetronomeSDK::Models::BaseUsageFilter]
        #   @param updates [Array<MetronomeSDK::Models::ContractWithoutAmendments::UsageFilter::Update>]

        class Update < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute group_key
          #
          #   @return [String]
          required :group_key, String

          # @!attribute group_values
          #
          #   @return [Array<String>]
          required :group_values, MetronomeSDK::Internal::Type::ArrayOf[String]

          # @!attribute starting_at
          #
          #   @return [Time]
          required :starting_at, Time

          # @!method initialize(group_key:, group_values:, starting_at:)
          #   @param group_key [String]
          #   @param group_values [Array<String>]
          #   @param starting_at [Time]
        end
      end
    end
  end
end
