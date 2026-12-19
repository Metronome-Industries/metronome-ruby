# typed: strong

module MetronomeSDK
  module Models
    class ContractV2 < MetronomeSDK::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(MetronomeSDK::ContractV2, MetronomeSDK::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      sig { returns(T::Array[MetronomeSDK::ContractV2::Commit]) }
      attr_accessor :commits

      sig { returns(Time) }
      attr_accessor :created_at

      sig { returns(String) }
      attr_accessor :created_by

      sig { returns(String) }
      attr_accessor :customer_id

      sig { returns(T::Array[MetronomeSDK::ContractV2::Override]) }
      attr_accessor :overrides

      sig { returns(T::Array[MetronomeSDK::ScheduledCharge]) }
      attr_accessor :scheduled_charges

      sig { returns(Time) }
      attr_accessor :starting_at

      sig { returns(T::Array[MetronomeSDK::ContractV2::Transition]) }
      attr_accessor :transitions

      sig { returns(T::Array[MetronomeSDK::ContractV2::UsageFilter]) }
      attr_accessor :usage_filter

      sig { returns(MetronomeSDK::ContractV2::UsageStatementSchedule) }
      attr_reader :usage_statement_schedule

      sig do
        params(
          usage_statement_schedule:
            MetronomeSDK::ContractV2::UsageStatementSchedule::OrHash
        ).void
      end
      attr_writer :usage_statement_schedule

      sig { returns(T.nilable(Time)) }
      attr_reader :archived_at

      sig { params(archived_at: Time).void }
      attr_writer :archived_at

      # The schedule of billing provider configuration changes on the contract, ordered
      # by effective_at ascending.
      sig do
        returns(
          T.nilable(
            T::Array[
              MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule
            ]
          )
        )
      end
      attr_reader :billing_provider_configuration_schedule

      sig do
        params(
          billing_provider_configuration_schedule:
            T::Array[
              MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::OrHash
            ]
        ).void
      end
      attr_writer :billing_provider_configuration_schedule

      sig { returns(T.nilable(T::Array[MetronomeSDK::ContractV2::Credit])) }
      attr_reader :credits

      sig do
        params(credits: T::Array[MetronomeSDK::ContractV2::Credit::OrHash]).void
      end
      attr_writer :credits

      # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :custom_fields

      sig { params(custom_fields: T::Hash[Symbol, String]).void }
      attr_writer :custom_fields

      sig do
        returns(
          T.nilable(
            MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration
          )
        )
      end
      attr_reader :customer_billing_provider_configuration

      sig do
        params(
          customer_billing_provider_configuration:
            MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::OrHash
        ).void
      end
      attr_writer :customer_billing_provider_configuration

      # This field's availability is dependent on your client's configuration.
      sig { returns(T.nilable(T::Array[MetronomeSDK::Discount])) }
      attr_reader :discounts

      sig { params(discounts: T::Array[MetronomeSDK::Discount::OrHash]).void }
      attr_writer :discounts

      sig { returns(T.nilable(Time)) }
      attr_reader :ending_before

      sig { params(ending_before: Time).void }
      attr_writer :ending_before

      # Indicates whether there are more items than the limit for this endpoint. Use the
      # respective list endpoints to get the full lists.
      sig { returns(T.nilable(MetronomeSDK::ContractV2::HasMore)) }
      attr_reader :has_more

      sig { params(has_more: MetronomeSDK::ContractV2::HasMore::OrHash).void }
      attr_writer :has_more

      # Either a **parent** configuration with a list of children or a **child**
      # configuration with a single parent.
      sig do
        returns(
          T.nilable(MetronomeSDK::ContractV2::HierarchyConfiguration::Variants)
        )
      end
      attr_reader :hierarchy_configuration

      sig do
        params(
          hierarchy_configuration:
            T.any(
              MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::OrHash,
              MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::OrHash
            )
        ).void
      end
      attr_writer :hierarchy_configuration

      # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
      # prices automatically. EXPLICIT prioritization requires specifying priorities for
      # each multiplier; the one with the lowest priority value will be prioritized
      # first.
      sig do
        returns(
          T.nilable(
            MetronomeSDK::ContractV2::MultiplierOverridePrioritization::TaggedSymbol
          )
        )
      end
      attr_reader :multiplier_override_prioritization

      sig do
        params(
          multiplier_override_prioritization:
            MetronomeSDK::ContractV2::MultiplierOverridePrioritization::OrSymbol
        ).void
      end
      attr_writer :multiplier_override_prioritization

      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      sig { returns(T.nilable(Float)) }
      attr_reader :net_payment_terms_days

      sig { params(net_payment_terms_days: Float).void }
      attr_writer :net_payment_terms_days

      # This field's availability is dependent on your client's configuration.
      sig { returns(T.nilable(String)) }
      attr_reader :netsuite_sales_order_id

      sig { params(netsuite_sales_order_id: String).void }
      attr_writer :netsuite_sales_order_id

      sig do
        returns(T.nilable(MetronomeSDK::PrepaidBalanceThresholdConfigurationV2))
      end
      attr_reader :prepaid_balance_threshold_configuration

      sig do
        params(
          prepaid_balance_threshold_configuration:
            MetronomeSDK::PrepaidBalanceThresholdConfigurationV2::OrHash
        ).void
      end
      attr_writer :prepaid_balance_threshold_configuration

      # Priority of the contract.
      sig { returns(T.nilable(Float)) }
      attr_reader :priority

      sig { params(priority: Float).void }
      attr_writer :priority

      # This field's availability is dependent on your client's configuration.
      sig { returns(T.nilable(T::Array[MetronomeSDK::ProService])) }
      attr_reader :professional_services

      sig do
        params(
          professional_services: T::Array[MetronomeSDK::ProService::OrHash]
        ).void
      end
      attr_writer :professional_services

      sig { returns(T.nilable(String)) }
      attr_reader :rate_card_id

      sig { params(rate_card_id: String).void }
      attr_writer :rate_card_id

      sig do
        returns(T.nilable(T::Array[MetronomeSDK::ContractV2::RecurringCommit]))
      end
      attr_reader :recurring_commits

      sig do
        params(
          recurring_commits:
            T::Array[MetronomeSDK::ContractV2::RecurringCommit::OrHash]
        ).void
      end
      attr_writer :recurring_commits

      sig do
        returns(T.nilable(T::Array[MetronomeSDK::ContractV2::RecurringCredit]))
      end
      attr_reader :recurring_credits

      sig do
        params(
          recurring_credits:
            T::Array[MetronomeSDK::ContractV2::RecurringCredit::OrHash]
        ).void
      end
      attr_writer :recurring_credits

      # This field's availability is dependent on your client's configuration.
      sig do
        returns(T.nilable(T::Array[MetronomeSDK::ContractV2::ResellerRoyalty]))
      end
      attr_reader :reseller_royalties

      sig do
        params(
          reseller_royalties:
            T::Array[MetronomeSDK::ContractV2::ResellerRoyalty::OrHash]
        ).void
      end
      attr_writer :reseller_royalties

      # The schedule of revenue system configuration changes on the contract, ordered by
      # effective_at ascending.
      sig do
        returns(
          T.nilable(
            T::Array[
              MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule
            ]
          )
        )
      end
      attr_reader :revenue_system_configuration_schedule

      sig do
        params(
          revenue_system_configuration_schedule:
            T::Array[
              MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::OrHash
            ]
        ).void
      end
      attr_writer :revenue_system_configuration_schedule

      # This field's availability is dependent on your client's configuration.
      sig { returns(T.nilable(String)) }
      attr_reader :salesforce_opportunity_id

      sig { params(salesforce_opportunity_id: String).void }
      attr_writer :salesforce_opportunity_id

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
      sig do
        returns(
          T.nilable(
            MetronomeSDK::ContractV2::ScheduledChargesOnUsageInvoices::TaggedSymbol
          )
        )
      end
      attr_reader :scheduled_charges_on_usage_invoices

      sig do
        params(
          scheduled_charges_on_usage_invoices:
            MetronomeSDK::ContractV2::ScheduledChargesOnUsageInvoices::OrSymbol
        ).void
      end
      attr_writer :scheduled_charges_on_usage_invoices

      sig { returns(T.nilable(MetronomeSDK::SpendThresholdConfigurationV2)) }
      attr_reader :spend_threshold_configuration

      sig do
        params(
          spend_threshold_configuration:
            MetronomeSDK::SpendThresholdConfigurationV2::OrHash
        ).void
      end
      attr_writer :spend_threshold_configuration

      # Spend trackers attached to this contract.
      sig do
        returns(T.nilable(T::Array[MetronomeSDK::ContractV2::SpendTracker]))
      end
      attr_reader :spend_trackers

      sig do
        params(
          spend_trackers:
            T::Array[MetronomeSDK::ContractV2::SpendTracker::OrHash]
        ).void
      end
      attr_writer :spend_trackers

      # List of subscriptions on the contract.
      sig do
        returns(T.nilable(T::Array[MetronomeSDK::ContractV2::Subscription]))
      end
      attr_reader :subscriptions

      sig do
        params(
          subscriptions:
            T::Array[MetronomeSDK::ContractV2::Subscription::OrHash]
        ).void
      end
      attr_writer :subscriptions

      sig { returns(T.nilable(Float)) }
      attr_reader :total_contract_value

      sig { params(total_contract_value: Float).void }
      attr_writer :total_contract_value

      # Optional uniqueness key to prevent duplicate contract creations.
      sig { returns(T.nilable(String)) }
      attr_reader :uniqueness_key

      sig { params(uniqueness_key: String).void }
      attr_writer :uniqueness_key

      sig do
        params(
          id: String,
          commits: T::Array[MetronomeSDK::ContractV2::Commit::OrHash],
          created_at: Time,
          created_by: String,
          customer_id: String,
          overrides: T::Array[MetronomeSDK::ContractV2::Override::OrHash],
          scheduled_charges: T::Array[MetronomeSDK::ScheduledCharge::OrHash],
          starting_at: Time,
          transitions: T::Array[MetronomeSDK::ContractV2::Transition::OrHash],
          usage_filter: T::Array[MetronomeSDK::ContractV2::UsageFilter::OrHash],
          usage_statement_schedule:
            MetronomeSDK::ContractV2::UsageStatementSchedule::OrHash,
          archived_at: Time,
          billing_provider_configuration_schedule:
            T::Array[
              MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::OrHash
            ],
          credits: T::Array[MetronomeSDK::ContractV2::Credit::OrHash],
          custom_fields: T::Hash[Symbol, String],
          customer_billing_provider_configuration:
            MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::OrHash,
          discounts: T::Array[MetronomeSDK::Discount::OrHash],
          ending_before: Time,
          has_more: MetronomeSDK::ContractV2::HasMore::OrHash,
          hierarchy_configuration:
            T.any(
              MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::OrHash,
              MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::OrHash
            ),
          multiplier_override_prioritization:
            MetronomeSDK::ContractV2::MultiplierOverridePrioritization::OrSymbol,
          name: String,
          net_payment_terms_days: Float,
          netsuite_sales_order_id: String,
          prepaid_balance_threshold_configuration:
            MetronomeSDK::PrepaidBalanceThresholdConfigurationV2::OrHash,
          priority: Float,
          professional_services: T::Array[MetronomeSDK::ProService::OrHash],
          rate_card_id: String,
          recurring_commits:
            T::Array[MetronomeSDK::ContractV2::RecurringCommit::OrHash],
          recurring_credits:
            T::Array[MetronomeSDK::ContractV2::RecurringCredit::OrHash],
          reseller_royalties:
            T::Array[MetronomeSDK::ContractV2::ResellerRoyalty::OrHash],
          revenue_system_configuration_schedule:
            T::Array[
              MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::OrHash
            ],
          salesforce_opportunity_id: String,
          scheduled_charges_on_usage_invoices:
            MetronomeSDK::ContractV2::ScheduledChargesOnUsageInvoices::OrSymbol,
          spend_threshold_configuration:
            MetronomeSDK::SpendThresholdConfigurationV2::OrHash,
          spend_trackers:
            T::Array[MetronomeSDK::ContractV2::SpendTracker::OrHash],
          subscriptions:
            T::Array[MetronomeSDK::ContractV2::Subscription::OrHash],
          total_contract_value: Float,
          uniqueness_key: String
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        commits:,
        created_at:,
        created_by:,
        customer_id:,
        overrides:,
        scheduled_charges:,
        starting_at:,
        transitions:,
        usage_filter:,
        usage_statement_schedule:,
        archived_at: nil,
        # The schedule of billing provider configuration changes on the contract, ordered
        # by effective_at ascending.
        billing_provider_configuration_schedule: nil,
        credits: nil,
        # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        custom_fields: nil,
        customer_billing_provider_configuration: nil,
        # This field's availability is dependent on your client's configuration.
        discounts: nil,
        ending_before: nil,
        # Indicates whether there are more items than the limit for this endpoint. Use the
        # respective list endpoints to get the full lists.
        has_more: nil,
        # Either a **parent** configuration with a list of children or a **child**
        # configuration with a single parent.
        hierarchy_configuration: nil,
        # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
        # prices automatically. EXPLICIT prioritization requires specifying priorities for
        # each multiplier; the one with the lowest priority value will be prioritized
        # first.
        multiplier_override_prioritization: nil,
        name: nil,
        net_payment_terms_days: nil,
        # This field's availability is dependent on your client's configuration.
        netsuite_sales_order_id: nil,
        prepaid_balance_threshold_configuration: nil,
        # Priority of the contract.
        priority: nil,
        # This field's availability is dependent on your client's configuration.
        professional_services: nil,
        rate_card_id: nil,
        recurring_commits: nil,
        recurring_credits: nil,
        # This field's availability is dependent on your client's configuration.
        reseller_royalties: nil,
        # The schedule of revenue system configuration changes on the contract, ordered by
        # effective_at ascending.
        revenue_system_configuration_schedule: nil,
        # This field's availability is dependent on your client's configuration.
        salesforce_opportunity_id: nil,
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
        scheduled_charges_on_usage_invoices: nil,
        spend_threshold_configuration: nil,
        # Spend trackers attached to this contract.
        spend_trackers: nil,
        # List of subscriptions on the contract.
        subscriptions: nil,
        total_contract_value: nil,
        # Optional uniqueness key to prevent duplicate contract creations.
        uniqueness_key: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            commits: T::Array[MetronomeSDK::ContractV2::Commit],
            created_at: Time,
            created_by: String,
            customer_id: String,
            overrides: T::Array[MetronomeSDK::ContractV2::Override],
            scheduled_charges: T::Array[MetronomeSDK::ScheduledCharge],
            starting_at: Time,
            transitions: T::Array[MetronomeSDK::ContractV2::Transition],
            usage_filter: T::Array[MetronomeSDK::ContractV2::UsageFilter],
            usage_statement_schedule:
              MetronomeSDK::ContractV2::UsageStatementSchedule,
            archived_at: Time,
            billing_provider_configuration_schedule:
              T::Array[
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule
              ],
            credits: T::Array[MetronomeSDK::ContractV2::Credit],
            custom_fields: T::Hash[Symbol, String],
            customer_billing_provider_configuration:
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration,
            discounts: T::Array[MetronomeSDK::Discount],
            ending_before: Time,
            has_more: MetronomeSDK::ContractV2::HasMore,
            hierarchy_configuration:
              MetronomeSDK::ContractV2::HierarchyConfiguration::Variants,
            multiplier_override_prioritization:
              MetronomeSDK::ContractV2::MultiplierOverridePrioritization::TaggedSymbol,
            name: String,
            net_payment_terms_days: Float,
            netsuite_sales_order_id: String,
            prepaid_balance_threshold_configuration:
              MetronomeSDK::PrepaidBalanceThresholdConfigurationV2,
            priority: Float,
            professional_services: T::Array[MetronomeSDK::ProService],
            rate_card_id: String,
            recurring_commits:
              T::Array[MetronomeSDK::ContractV2::RecurringCommit],
            recurring_credits:
              T::Array[MetronomeSDK::ContractV2::RecurringCredit],
            reseller_royalties:
              T::Array[MetronomeSDK::ContractV2::ResellerRoyalty],
            revenue_system_configuration_schedule:
              T::Array[
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule
              ],
            salesforce_opportunity_id: String,
            scheduled_charges_on_usage_invoices:
              MetronomeSDK::ContractV2::ScheduledChargesOnUsageInvoices::TaggedSymbol,
            spend_threshold_configuration:
              MetronomeSDK::SpendThresholdConfigurationV2,
            spend_trackers: T::Array[MetronomeSDK::ContractV2::SpendTracker],
            subscriptions: T::Array[MetronomeSDK::ContractV2::Subscription],
            total_contract_value: Float,
            uniqueness_key: String
          }
        )
      end
      def to_hash
      end

      class Commit < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::Commit,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # Timestamp of when the commit was created.
        #
        # - Recurring commits: latter of commit service period date and parent commit
        #   start date
        # - Rollover commits: when the new contract started
        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(MetronomeSDK::ContractV2::Commit::Product) }
        attr_reader :product

        sig do
          params(
            product: MetronomeSDK::ContractV2::Commit::Product::OrHash
          ).void
        end
        attr_writer :product

        sig { returns(MetronomeSDK::ContractV2::Commit::Type::TaggedSymbol) }
        attr_accessor :type

        # The schedule that the customer will gain access to the credits purposed with
        # this commit.
        sig { returns(T.nilable(MetronomeSDK::ScheduleDuration)) }
        attr_reader :access_schedule

        sig do
          params(access_schedule: MetronomeSDK::ScheduleDuration::OrHash).void
        end
        attr_writer :access_schedule

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_contract_ids

        sig { params(applicable_contract_ids: T::Array[String]).void }
        attr_writer :applicable_contract_ids

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_ids

        sig { params(applicable_product_ids: T::Array[String]).void }
        attr_writer :applicable_product_ids

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_tags

        sig { params(applicable_product_tags: T::Array[String]).void }
        attr_writer :applicable_product_tags

        sig { returns(T.nilable(Time)) }
        attr_reader :archived_at

        sig { params(archived_at: Time).void }
        attr_writer :archived_at

        # The current balance of the credit or commit. This balance reflects the amount of
        # credit or commit that the customer has access to use at this moment - thus,
        # expired and upcoming credit or commit segments contribute 0 to the balance. The
        # balance will match the sum of all ledger entries with the exception of the case
        # where the sum of negative manual ledger entries exceeds the positive amount
        # remaining on the credit or commit - in that case, the balance will be 0. All
        # manual ledger entries associated with active credit or commit segments are
        # included in the balance, including future-dated manual ledger entries.
        sig { returns(T.nilable(Float)) }
        attr_reader :balance

        sig { params(balance: Float).void }
        attr_writer :balance

        sig { returns(T.nilable(MetronomeSDK::ContractV2::Commit::Contract)) }
        attr_reader :contract

        sig do
          params(
            contract: MetronomeSDK::ContractV2::Commit::Contract::OrHash
          ).void
        end
        attr_writer :contract

        # The ratio of the amount paid for the commit to the amount of credit granted.
        sig { returns(T.nilable(Float)) }
        attr_reader :cost_basis

        sig { params(cost_basis: Float).void }
        attr_writer :cost_basis

        # The actor who created this commit. Omitted for system-generated commits such as
        # recurring commits, rollover commits, and threshold commits.
        sig { returns(T.nilable(String)) }
        attr_reader :created_by

        sig { params(created_by: String).void }
        attr_writer :created_by

        # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :custom_fields

        sig { params(custom_fields: T::Hash[Symbol, String]).void }
        attr_writer :custom_fields

        sig { returns(T.nilable(String)) }
        attr_reader :description

        sig { params(description: String).void }
        attr_writer :description

        # Optional configuration for commit hierarchy access control
        sig { returns(T.nilable(MetronomeSDK::CommitHierarchyConfiguration)) }
        attr_reader :hierarchy_configuration

        sig do
          params(
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash
          ).void
        end
        attr_writer :hierarchy_configuration

        # The contract that this commit will be billed on.
        sig do
          returns(T.nilable(MetronomeSDK::ContractV2::Commit::InvoiceContract))
        end
        attr_reader :invoice_contract

        sig do
          params(
            invoice_contract:
              MetronomeSDK::ContractV2::Commit::InvoiceContract::OrHash
          ).void
        end
        attr_writer :invoice_contract

        # The schedule that the customer will be invoiced for this commit.
        sig { returns(T.nilable(MetronomeSDK::SchedulePointInTime)) }
        attr_reader :invoice_schedule

        sig do
          params(
            invoice_schedule: MetronomeSDK::SchedulePointInTime::OrHash
          ).void
        end
        attr_writer :invoice_schedule

        # A list of ordered events that impact the balance of a commit. For example, an
        # invoice deduction or a rollover.
        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::ContractV2::Commit::Ledger::Variants]
            )
          )
        end
        attr_reader :ledger

        sig do
          params(
            ledger:
              T::Array[
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::OrHash
                )
              ]
          ).void
        end
        attr_writer :ledger

        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # This field's availability is dependent on your client's configuration.
        sig { returns(T.nilable(String)) }
        attr_reader :netsuite_sales_order_id

        sig { params(netsuite_sales_order_id: String).void }
        attr_writer :netsuite_sales_order_id

        # If multiple credits or commits are applicable, the one with the lower priority
        # will apply first.
        sig { returns(T.nilable(Float)) }
        attr_reader :priority

        sig { params(priority: Float).void }
        attr_writer :priority

        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::Commit::RateType::TaggedSymbol)
          )
        end
        attr_reader :rate_type

        sig do
          params(
            rate_type: MetronomeSDK::ContractV2::Commit::RateType::OrSymbol
          ).void
        end
        attr_writer :rate_type

        # The ID of the recurring commit that created this commit
        sig { returns(T.nilable(String)) }
        attr_reader :recurring_commit_id

        sig { params(recurring_commit_id: String).void }
        attr_writer :recurring_commit_id

        sig do
          returns(T.nilable(MetronomeSDK::ContractV2::Commit::RolledOverFrom))
        end
        attr_reader :rolled_over_from

        sig do
          params(
            rolled_over_from:
              MetronomeSDK::ContractV2::Commit::RolledOverFrom::OrHash
          ).void
        end
        attr_writer :rolled_over_from

        sig { returns(T.nilable(Float)) }
        attr_reader :rollover_fraction

        sig { params(rollover_fraction: Float).void }
        attr_writer :rollover_fraction

        # This field's availability is dependent on your client's configuration.
        sig { returns(T.nilable(String)) }
        attr_reader :salesforce_opportunity_id

        sig { params(salesforce_opportunity_id: String).void }
        attr_writer :salesforce_opportunity_id

        # List of filters that determine what kind of customer usage draws down a commit
        # or credit. A customer's usage needs to meet the condition of at least one of the
        # specifiers to contribute to a commit's or credit's drawdown.
        sig { returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifier])) }
        attr_reader :specifiers

        sig do
          params(
            specifiers: T::Array[MetronomeSDK::CommitSpecifier::OrHash]
          ).void
        end
        attr_writer :specifiers

        # Optional attributes controlling how this commit interacts with spend trackers.
        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::Commit::SpendTrackerAttributes)
          )
        end
        attr_reader :spend_tracker_attributes

        sig do
          params(
            spend_tracker_attributes:
              MetronomeSDK::ContractV2::Commit::SpendTrackerAttributes::OrHash
          ).void
        end
        attr_writer :spend_tracker_attributes

        # Attach a subscription to the recurring commit/credit.
        sig do
          returns(T.nilable(MetronomeSDK::RecurringCommitSubscriptionConfig))
        end
        attr_reader :subscription_config

        sig do
          params(
            subscription_config:
              MetronomeSDK::RecurringCommitSubscriptionConfig::OrHash
          ).void
        end
        attr_writer :subscription_config

        sig do
          params(
            id: String,
            created_at: Time,
            product: MetronomeSDK::ContractV2::Commit::Product::OrHash,
            type: MetronomeSDK::ContractV2::Commit::Type::OrSymbol,
            access_schedule: MetronomeSDK::ScheduleDuration::OrHash,
            applicable_contract_ids: T::Array[String],
            applicable_product_ids: T::Array[String],
            applicable_product_tags: T::Array[String],
            archived_at: Time,
            balance: Float,
            contract: MetronomeSDK::ContractV2::Commit::Contract::OrHash,
            cost_basis: Float,
            created_by: String,
            custom_fields: T::Hash[Symbol, String],
            description: String,
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash,
            invoice_contract:
              MetronomeSDK::ContractV2::Commit::InvoiceContract::OrHash,
            invoice_schedule: MetronomeSDK::SchedulePointInTime::OrHash,
            ledger:
              T::Array[
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::OrHash
                )
              ],
            name: String,
            netsuite_sales_order_id: String,
            priority: Float,
            rate_type: MetronomeSDK::ContractV2::Commit::RateType::OrSymbol,
            recurring_commit_id: String,
            rolled_over_from:
              MetronomeSDK::ContractV2::Commit::RolledOverFrom::OrHash,
            rollover_fraction: Float,
            salesforce_opportunity_id: String,
            specifiers: T::Array[MetronomeSDK::CommitSpecifier::OrHash],
            spend_tracker_attributes:
              MetronomeSDK::ContractV2::Commit::SpendTrackerAttributes::OrHash,
            subscription_config:
              MetronomeSDK::RecurringCommitSubscriptionConfig::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # Timestamp of when the commit was created.
          #
          # - Recurring commits: latter of commit service period date and parent commit
          #   start date
          # - Rollover commits: when the new contract started
          created_at:,
          product:,
          type:,
          # The schedule that the customer will gain access to the credits purposed with
          # this commit.
          access_schedule: nil,
          applicable_contract_ids: nil,
          applicable_product_ids: nil,
          applicable_product_tags: nil,
          archived_at: nil,
          # The current balance of the credit or commit. This balance reflects the amount of
          # credit or commit that the customer has access to use at this moment - thus,
          # expired and upcoming credit or commit segments contribute 0 to the balance. The
          # balance will match the sum of all ledger entries with the exception of the case
          # where the sum of negative manual ledger entries exceeds the positive amount
          # remaining on the credit or commit - in that case, the balance will be 0. All
          # manual ledger entries associated with active credit or commit segments are
          # included in the balance, including future-dated manual ledger entries.
          balance: nil,
          contract: nil,
          # The ratio of the amount paid for the commit to the amount of credit granted.
          cost_basis: nil,
          # The actor who created this commit. Omitted for system-generated commits such as
          # recurring commits, rollover commits, and threshold commits.
          created_by: nil,
          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          custom_fields: nil,
          description: nil,
          # Optional configuration for commit hierarchy access control
          hierarchy_configuration: nil,
          # The contract that this commit will be billed on.
          invoice_contract: nil,
          # The schedule that the customer will be invoiced for this commit.
          invoice_schedule: nil,
          # A list of ordered events that impact the balance of a commit. For example, an
          # invoice deduction or a rollover.
          ledger: nil,
          name: nil,
          # This field's availability is dependent on your client's configuration.
          netsuite_sales_order_id: nil,
          # If multiple credits or commits are applicable, the one with the lower priority
          # will apply first.
          priority: nil,
          rate_type: nil,
          # The ID of the recurring commit that created this commit
          recurring_commit_id: nil,
          rolled_over_from: nil,
          rollover_fraction: nil,
          # This field's availability is dependent on your client's configuration.
          salesforce_opportunity_id: nil,
          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown.
          specifiers: nil,
          # Optional attributes controlling how this commit interacts with spend trackers.
          spend_tracker_attributes: nil,
          # Attach a subscription to the recurring commit/credit.
          subscription_config: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              product: MetronomeSDK::ContractV2::Commit::Product,
              type: MetronomeSDK::ContractV2::Commit::Type::TaggedSymbol,
              access_schedule: MetronomeSDK::ScheduleDuration,
              applicable_contract_ids: T::Array[String],
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              archived_at: Time,
              balance: Float,
              contract: MetronomeSDK::ContractV2::Commit::Contract,
              cost_basis: Float,
              created_by: String,
              custom_fields: T::Hash[Symbol, String],
              description: String,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration,
              invoice_contract:
                MetronomeSDK::ContractV2::Commit::InvoiceContract,
              invoice_schedule: MetronomeSDK::SchedulePointInTime,
              ledger:
                T::Array[MetronomeSDK::ContractV2::Commit::Ledger::Variants],
              name: String,
              netsuite_sales_order_id: String,
              priority: Float,
              rate_type:
                MetronomeSDK::ContractV2::Commit::RateType::TaggedSymbol,
              recurring_commit_id: String,
              rolled_over_from:
                MetronomeSDK::ContractV2::Commit::RolledOverFrom,
              rollover_fraction: Float,
              salesforce_opportunity_id: String,
              specifiers: T::Array[MetronomeSDK::CommitSpecifier],
              spend_tracker_attributes:
                MetronomeSDK::ContractV2::Commit::SpendTrackerAttributes,
              subscription_config:
                MetronomeSDK::RecurringCommitSubscriptionConfig
            }
          )
        end
        def to_hash
        end

        class Product < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Commit::Product,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(String) }
          attr_accessor :name

          sig { params(id: String, name: String).returns(T.attached_class) }
          def self.new(id:, name:)
          end

          sig { override.returns({ id: String, name: String }) }
          def to_hash
          end
        end

        module Type
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::Commit::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PREPAID =
            T.let(
              :PREPAID,
              MetronomeSDK::ContractV2::Commit::Type::TaggedSymbol
            )
          POSTPAID =
            T.let(
              :POSTPAID,
              MetronomeSDK::ContractV2::Commit::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[MetronomeSDK::ContractV2::Commit::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        class Contract < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Commit::Contract,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { params(id: String).returns(T.attached_class) }
          def self.new(id:)
          end

          sig { override.returns({ id: String }) }
          def to_hash
          end
        end

        class InvoiceContract < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Commit::InvoiceContract,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          # The contract that this commit will be billed on.
          sig { params(id: String).returns(T.attached_class) }
          def self.new(id:)
          end

          sig { override.returns({ id: String }) }
          def to_hash
          end
        end

        module Ledger
          extend MetronomeSDK::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry,
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry
              )
            end

          class PrepaidCommitSegmentStartLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, segment_id:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREPAID_COMMIT_SEGMENT_START =
                T.let(
                  :PREPAID_COMMIT_SEGMENT_START,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PrepaidCommitAutomatedInvoiceDeductionLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :invoice_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig { returns(T.nilable(String)) }
            attr_reader :contract_id

            sig { params(contract_id: String).void }
            attr_writer :contract_id

            sig do
              params(
                amount: Float,
                invoice_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::OrSymbol,
                contract_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              invoice_id:,
              segment_id:,
              timestamp:,
              type:,
              contract_id: nil
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  invoice_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol,
                  contract_id: String
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREPAID_COMMIT_AUTOMATED_INVOICE_DEDUCTION =
                T.let(
                  :PREPAID_COMMIT_AUTOMATED_INVOICE_DEDUCTION,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PrepaidCommitRolloverLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :new_contract_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                new_contract_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              new_contract_id:,
              segment_id:,
              timestamp:,
              type:
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  new_contract_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREPAID_COMMIT_ROLLOVER =
                T.let(
                  :PREPAID_COMMIT_ROLLOVER,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PrepaidCommitExpirationLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, segment_id:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREPAID_COMMIT_EXPIRATION =
                T.let(
                  :PREPAID_COMMIT_EXPIRATION,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PrepaidCommitCanceledLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :invoice_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig { returns(T.nilable(String)) }
            attr_reader :contract_id

            sig { params(contract_id: String).void }
            attr_writer :contract_id

            sig do
              params(
                amount: Float,
                invoice_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type::OrSymbol,
                contract_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              invoice_id:,
              segment_id:,
              timestamp:,
              type:,
              contract_id: nil
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  invoice_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type::TaggedSymbol,
                  contract_id: String
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREPAID_COMMIT_CANCELED =
                T.let(
                  :PREPAID_COMMIT_CANCELED,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PrepaidCommitCreditedLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :invoice_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig { returns(T.nilable(String)) }
            attr_reader :contract_id

            sig { params(contract_id: String).void }
            attr_writer :contract_id

            sig do
              params(
                amount: Float,
                invoice_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type::OrSymbol,
                contract_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              invoice_id:,
              segment_id:,
              timestamp:,
              type:,
              contract_id: nil
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  invoice_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type::TaggedSymbol,
                  contract_id: String
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREPAID_COMMIT_CREDITED =
                T.let(
                  :PREPAID_COMMIT_CREDITED,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PrepaidCommitSeatBasedAdjustmentLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, segment_id:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREPAID_COMMIT_SEAT_BASED_ADJUSTMENT =
                T.let(
                  :PREPAID_COMMIT_SEAT_BASED_ADJUSTMENT,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PostpaidCommitInitialBalanceLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              POSTPAID_COMMIT_INITIAL_BALANCE =
                T.let(
                  :POSTPAID_COMMIT_INITIAL_BALANCE,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PostpaidCommitAutomatedInvoiceDeductionLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :invoice_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig { returns(T.nilable(String)) }
            attr_reader :contract_id

            sig { params(contract_id: String).void }
            attr_writer :contract_id

            sig do
              params(
                amount: Float,
                invoice_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::OrSymbol,
                contract_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              invoice_id:,
              segment_id:,
              timestamp:,
              type:,
              contract_id: nil
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  invoice_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol,
                  contract_id: String
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              POSTPAID_COMMIT_AUTOMATED_INVOICE_DEDUCTION =
                T.let(
                  :POSTPAID_COMMIT_AUTOMATED_INVOICE_DEDUCTION,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PostpaidCommitRolloverLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :new_contract_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                new_contract_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              new_contract_id:,
              segment_id:,
              timestamp:,
              type:
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  new_contract_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              POSTPAID_COMMIT_ROLLOVER =
                T.let(
                  :POSTPAID_COMMIT_ROLLOVER,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PostpaidCommitTrueupLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :invoice_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig { returns(T.nilable(String)) }
            attr_reader :contract_id

            sig { params(contract_id: String).void }
            attr_writer :contract_id

            sig do
              params(
                amount: Float,
                invoice_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type::OrSymbol,
                contract_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              invoice_id:,
              timestamp:,
              type:,
              contract_id: nil
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  invoice_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type::TaggedSymbol,
                  contract_id: String
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              POSTPAID_COMMIT_TRUEUP =
                T.let(
                  :POSTPAID_COMMIT_TRUEUP,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PrepaidCommitManualLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :reason

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                reason: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, reason:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  reason: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PREPAID_COMMIT_MANUAL =
                T.let(
                  :PREPAID_COMMIT_MANUAL,
                  MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PostpaidCommitManualLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :reason

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                reason: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, reason:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  reason: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              POSTPAID_COMMIT_MANUAL =
                T.let(
                  :POSTPAID_COMMIT_MANUAL,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class PostpaidCommitExpirationLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              POSTPAID_COMMIT_EXPIRATION =
                T.let(
                  :POSTPAID_COMMIT_EXPIRATION,
                  MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          sig do
            override.returns(
              T::Array[MetronomeSDK::ContractV2::Commit::Ledger::Variants]
            )
          end
          def self.variants
          end
        end

        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::Commit::RateType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          COMMIT_RATE =
            T.let(
              :COMMIT_RATE,
              MetronomeSDK::ContractV2::Commit::RateType::TaggedSymbol
            )
          LIST_RATE =
            T.let(
              :LIST_RATE,
              MetronomeSDK::ContractV2::Commit::RateType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[MetronomeSDK::ContractV2::Commit::RateType::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        class RolledOverFrom < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Commit::RolledOverFrom,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :commit_id

          sig { returns(String) }
          attr_accessor :contract_id

          sig do
            params(commit_id: String, contract_id: String).returns(
              T.attached_class
            )
          end
          def self.new(commit_id:, contract_id:)
          end

          sig { override.returns({ commit_id: String, contract_id: String }) }
          def to_hash
          end
        end

        class SpendTrackerAttributes < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Commit::SpendTrackerAttributes,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # If true, this commit is included in spend trackers with discounted set to
          # DISCOUNTED_ONLY
          sig { returns(T::Boolean) }
          attr_accessor :counts_as_discounted

          # Optional attributes controlling how this commit interacts with spend trackers.
          sig do
            params(counts_as_discounted: T::Boolean).returns(T.attached_class)
          end
          def self.new(
            # If true, this commit is included in spend trackers with discounted set to
            # DISCOUNTED_ONLY
            counts_as_discounted:
          )
          end

          sig { override.returns({ counts_as_discounted: T::Boolean }) }
          def to_hash
          end
        end
      end

      class Override < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::Override,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(Time) }
        attr_accessor :starting_at

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_tags

        sig { params(applicable_product_tags: T::Array[String]).void }
        attr_writer :applicable_product_tags

        sig { returns(T.nilable(Time)) }
        attr_reader :ending_before

        sig { params(ending_before: Time).void }
        attr_writer :ending_before

        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :entitled

        sig { params(entitled: T::Boolean).void }
        attr_writer :entitled

        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :is_commit_specific

        sig { params(is_commit_specific: T::Boolean).void }
        attr_writer :is_commit_specific

        sig { returns(T.nilable(Float)) }
        attr_reader :multiplier

        sig { params(multiplier: Float).void }
        attr_writer :multiplier

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::ContractV2::Override::OverrideSpecifier]
            )
          )
        end
        attr_reader :override_specifiers

        sig do
          params(
            override_specifiers:
              T::Array[
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::OrHash
              ]
          ).void
        end
        attr_writer :override_specifiers

        sig { returns(T.nilable(T::Array[MetronomeSDK::OverrideTier])) }
        attr_reader :override_tiers

        sig do
          params(
            override_tiers: T::Array[MetronomeSDK::OverrideTier::OrHash]
          ).void
        end
        attr_writer :override_tiers

        sig do
          returns(T.nilable(MetronomeSDK::ContractV2::Override::OverwriteRate))
        end
        attr_reader :overwrite_rate

        sig do
          params(
            overwrite_rate:
              MetronomeSDK::ContractV2::Override::OverwriteRate::OrHash
          ).void
        end
        attr_writer :overwrite_rate

        sig { returns(T.nilable(Float)) }
        attr_reader :priority

        sig { params(priority: Float).void }
        attr_writer :priority

        sig { returns(T.nilable(MetronomeSDK::ContractV2::Override::Product)) }
        attr_reader :product

        sig do
          params(
            product: MetronomeSDK::ContractV2::Override::Product::OrHash
          ).void
        end
        attr_writer :product

        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::Override::Target::TaggedSymbol)
          )
        end
        attr_reader :target

        sig do
          params(
            target: MetronomeSDK::ContractV2::Override::Target::OrSymbol
          ).void
        end
        attr_writer :target

        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::Override::Type::TaggedSymbol)
          )
        end
        attr_reader :type

        sig do
          params(type: MetronomeSDK::ContractV2::Override::Type::OrSymbol).void
        end
        attr_writer :type

        sig do
          params(
            id: String,
            created_at: Time,
            starting_at: Time,
            applicable_product_tags: T::Array[String],
            ending_before: Time,
            entitled: T::Boolean,
            is_commit_specific: T::Boolean,
            multiplier: Float,
            override_specifiers:
              T::Array[
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::OrHash
              ],
            override_tiers: T::Array[MetronomeSDK::OverrideTier::OrHash],
            overwrite_rate:
              MetronomeSDK::ContractV2::Override::OverwriteRate::OrHash,
            priority: Float,
            product: MetronomeSDK::ContractV2::Override::Product::OrHash,
            target: MetronomeSDK::ContractV2::Override::Target::OrSymbol,
            type: MetronomeSDK::ContractV2::Override::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          created_at:,
          starting_at:,
          applicable_product_tags: nil,
          ending_before: nil,
          entitled: nil,
          is_commit_specific: nil,
          multiplier: nil,
          override_specifiers: nil,
          override_tiers: nil,
          overwrite_rate: nil,
          priority: nil,
          product: nil,
          target: nil,
          type: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              starting_at: Time,
              applicable_product_tags: T::Array[String],
              ending_before: Time,
              entitled: T::Boolean,
              is_commit_specific: T::Boolean,
              multiplier: Float,
              override_specifiers:
                T::Array[MetronomeSDK::ContractV2::Override::OverrideSpecifier],
              override_tiers: T::Array[MetronomeSDK::OverrideTier],
              overwrite_rate: MetronomeSDK::ContractV2::Override::OverwriteRate,
              priority: Float,
              product: MetronomeSDK::ContractV2::Override::Product,
              target: MetronomeSDK::ContractV2::Override::Target::TaggedSymbol,
              type: MetronomeSDK::ContractV2::Override::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        class OverrideSpecifier < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Override::OverrideSpecifier,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :any_commit_or_credit_ids

          sig { params(any_commit_or_credit_ids: T::Array[String]).void }
          attr_writer :any_commit_or_credit_ids

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
              )
            )
          end
          attr_reader :billing_frequency

          sig do
            params(
              billing_frequency:
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::OrSymbol
            ).void
          end
          attr_writer :billing_frequency

          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :commit_ids

          sig { params(commit_ids: T::Array[String]).void }
          attr_writer :commit_ids

          sig { returns(T.nilable(T::Hash[Symbol, T.nilable(String)])) }
          attr_reader :presentation_group_values

          sig do
            params(
              presentation_group_values: T::Hash[Symbol, T.nilable(String)]
            ).void
          end
          attr_writer :presentation_group_values

          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :pricing_group_values

          sig { params(pricing_group_values: T::Hash[Symbol, String]).void }
          attr_writer :pricing_group_values

          sig { returns(T.nilable(String)) }
          attr_reader :product_id

          sig { params(product_id: String).void }
          attr_writer :product_id

          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :product_tags

          sig { params(product_tags: T::Array[String]).void }
          attr_writer :product_tags

          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :recurring_commit_ids

          sig { params(recurring_commit_ids: T::Array[String]).void }
          attr_writer :recurring_commit_ids

          sig do
            params(
              any_commit_or_credit_ids: T::Array[String],
              billing_frequency:
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::OrSymbol,
              commit_ids: T::Array[String],
              presentation_group_values: T::Hash[Symbol, T.nilable(String)],
              pricing_group_values: T::Hash[Symbol, String],
              product_id: String,
              product_tags: T::Array[String],
              recurring_commit_ids: T::Array[String]
            ).returns(T.attached_class)
          end
          def self.new(
            any_commit_or_credit_ids: nil,
            billing_frequency: nil,
            commit_ids: nil,
            presentation_group_values: nil,
            pricing_group_values: nil,
            product_id: nil,
            product_tags: nil,
            recurring_commit_ids: nil
          )
          end

          sig do
            override.returns(
              {
                any_commit_or_credit_ids: T::Array[String],
                billing_frequency:
                  MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol,
                commit_ids: T::Array[String],
                presentation_group_values: T::Hash[Symbol, T.nilable(String)],
                pricing_group_values: T::Hash[Symbol, String],
                product_id: String,
                product_tags: T::Array[String],
                recurring_commit_ids: T::Array[String]
              }
            )
          end
          def to_hash
          end

          module BillingFrequency
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MONTHLY =
              T.let(
                :MONTHLY,
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
              )
            QUARTERLY =
              T.let(
                :QUARTERLY,
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
              )
            SEMI_ANNUAL =
              T.let(
                :SEMI_ANNUAL,
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
              )
            ANNUAL =
              T.let(
                :ANNUAL,
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
              )
            WEEKLY =
              T.let(
                :WEEKLY,
                MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class OverwriteRate < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Override::OverwriteRate,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol
            )
          end
          attr_accessor :rate_type

          sig { returns(T.nilable(MetronomeSDK::CreditTypeData)) }
          attr_reader :credit_type

          sig { params(credit_type: MetronomeSDK::CreditTypeData::OrHash).void }
          attr_writer :credit_type

          # Only set for CUSTOM rate_type. This field is interpreted by custom rate
          # processors.
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_reader :custom_rate

          sig { params(custom_rate: T::Hash[Symbol, T.anything]).void }
          attr_writer :custom_rate

          # Default proration configuration. Only valid for SUBSCRIPTION rate_type. Must be
          # set to true.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :is_prorated

          sig { params(is_prorated: T::Boolean).void }
          attr_writer :is_prorated

          # Default price. For FLAT rate_type, this must be >=0. For PERCENTAGE rate_type,
          # this is a decimal fraction, e.g. use 0.1 for 10%; this must be >=0 and <=1.
          sig { returns(T.nilable(Float)) }
          attr_reader :price

          sig { params(price: Float).void }
          attr_writer :price

          # Default quantity. For SUBSCRIPTION rate_type, this must be >=0.
          sig { returns(T.nilable(Float)) }
          attr_reader :quantity

          sig { params(quantity: Float).void }
          attr_writer :quantity

          # Only set for TIERED rate_type.
          sig { returns(T.nilable(T::Array[MetronomeSDK::Tier])) }
          attr_reader :tiers

          sig { params(tiers: T::Array[MetronomeSDK::Tier::OrHash]).void }
          attr_writer :tiers

          sig do
            params(
              rate_type:
                MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::OrSymbol,
              credit_type: MetronomeSDK::CreditTypeData::OrHash,
              custom_rate: T::Hash[Symbol, T.anything],
              is_prorated: T::Boolean,
              price: Float,
              quantity: Float,
              tiers: T::Array[MetronomeSDK::Tier::OrHash]
            ).returns(T.attached_class)
          end
          def self.new(
            rate_type:,
            credit_type: nil,
            # Only set for CUSTOM rate_type. This field is interpreted by custom rate
            # processors.
            custom_rate: nil,
            # Default proration configuration. Only valid for SUBSCRIPTION rate_type. Must be
            # set to true.
            is_prorated: nil,
            # Default price. For FLAT rate_type, this must be >=0. For PERCENTAGE rate_type,
            # this is a decimal fraction, e.g. use 0.1 for 10%; this must be >=0 and <=1.
            price: nil,
            # Default quantity. For SUBSCRIPTION rate_type, this must be >=0.
            quantity: nil,
            # Only set for TIERED rate_type.
            tiers: nil
          )
          end

          sig do
            override.returns(
              {
                rate_type:
                  MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol,
                credit_type: MetronomeSDK::CreditTypeData,
                custom_rate: T::Hash[Symbol, T.anything],
                is_prorated: T::Boolean,
                price: Float,
                quantity: Float,
                tiers: T::Array[MetronomeSDK::Tier]
              }
            )
          end
          def to_hash
          end

          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::Override::OverwriteRate::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FLAT =
              T.let(
                :FLAT,
                MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol
              )
            PERCENTAGE =
              T.let(
                :PERCENTAGE,
                MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol
              )
            SUBSCRIPTION =
              T.let(
                :SUBSCRIPTION,
                MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol
              )
            TIERED =
              T.let(
                :TIERED,
                MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol
              )
            TIERED_PERCENTAGE =
              T.let(
                :TIERED_PERCENTAGE,
                MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol
              )
            CUSTOM =
              T.let(
                :CUSTOM,
                MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::Override::OverwriteRate::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Product < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Override::Product,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(String) }
          attr_accessor :name

          sig { params(id: String, name: String).returns(T.attached_class) }
          def self.new(id:, name:)
          end

          sig { override.returns({ id: String, name: String }) }
          def to_hash
          end
        end

        module Target
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::Override::Target)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          COMMIT_RATE =
            T.let(
              :COMMIT_RATE,
              MetronomeSDK::ContractV2::Override::Target::TaggedSymbol
            )
          LIST_RATE =
            T.let(
              :LIST_RATE,
              MetronomeSDK::ContractV2::Override::Target::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[MetronomeSDK::ContractV2::Override::Target::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        module Type
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::Override::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          OVERWRITE =
            T.let(
              :OVERWRITE,
              MetronomeSDK::ContractV2::Override::Type::TaggedSymbol
            )
          MULTIPLIER =
            T.let(
              :MULTIPLIER,
              MetronomeSDK::ContractV2::Override::Type::TaggedSymbol
            )
          TIERED =
            T.let(
              :TIERED,
              MetronomeSDK::ContractV2::Override::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[MetronomeSDK::ContractV2::Override::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class Transition < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::Transition,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :from_contract_id

        sig { returns(String) }
        attr_accessor :to_contract_id

        sig do
          returns(MetronomeSDK::ContractV2::Transition::Type::TaggedSymbol)
        end
        attr_accessor :type

        sig do
          params(
            from_contract_id: String,
            to_contract_id: String,
            type: MetronomeSDK::ContractV2::Transition::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(from_contract_id:, to_contract_id:, type:)
        end

        sig do
          override.returns(
            {
              from_contract_id: String,
              to_contract_id: String,
              type: MetronomeSDK::ContractV2::Transition::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::Transition::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RENEWAL =
            T.let(
              :RENEWAL,
              MetronomeSDK::ContractV2::Transition::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[MetronomeSDK::ContractV2::Transition::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class UsageFilter < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::UsageFilter,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :group_key

        sig { returns(T::Array[String]) }
        attr_accessor :group_values

        # This will match contract starting_at value if usage filter is active from the
        # beginning of the contract.
        sig { returns(Time) }
        attr_accessor :starting_at

        # This will match contract ending_before value if usage filter is active until the
        # end of the contract. It will be undefined if the contract is open-ended.
        sig { returns(T.nilable(Time)) }
        attr_reader :ending_before

        sig { params(ending_before: Time).void }
        attr_writer :ending_before

        sig do
          params(
            group_key: String,
            group_values: T::Array[String],
            starting_at: Time,
            ending_before: Time
          ).returns(T.attached_class)
        end
        def self.new(
          group_key:,
          group_values:,
          # This will match contract starting_at value if usage filter is active from the
          # beginning of the contract.
          starting_at:,
          # This will match contract ending_before value if usage filter is active until the
          # end of the contract. It will be undefined if the contract is open-ended.
          ending_before: nil
        )
        end

        sig do
          override.returns(
            {
              group_key: String,
              group_values: T::Array[String],
              starting_at: Time,
              ending_before: Time
            }
          )
        end
        def to_hash
        end
      end

      class UsageStatementSchedule < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::UsageStatementSchedule,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # Contract usage statements follow a selected cadence based on this date.
        sig { returns(Time) }
        attr_accessor :billing_anchor_date

        sig do
          returns(
            MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::TaggedSymbol
          )
        end
        attr_accessor :frequency

        sig do
          params(
            billing_anchor_date: Time,
            frequency:
              MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Contract usage statements follow a selected cadence based on this date.
          billing_anchor_date:,
          frequency:
        )
        end

        sig do
          override.returns(
            {
              billing_anchor_date: Time,
              frequency:
                MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Frequency
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MONTHLY =
            T.let(
              :MONTHLY,
              MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::TaggedSymbol
            )
          QUARTERLY =
            T.let(
              :QUARTERLY,
              MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::TaggedSymbol
            )
          SEMI_ANNUAL =
            T.let(
              :SEMI_ANNUAL,
              MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::TaggedSymbol
            )
          ANNUAL =
            T.let(
              :ANNUAL,
              MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::TaggedSymbol
            )
          WEEKLY =
            T.let(
              :WEEKLY,
              MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::UsageStatementSchedule::Frequency::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class BillingProviderConfigurationSchedule < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration
            )
          )
        end
        attr_reader :billing_provider_configuration

        sig do
          params(
            billing_provider_configuration:
              T.nilable(
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::OrHash
              )
          ).void
        end
        attr_writer :billing_provider_configuration

        # The date this billing provider configuration became or becomes active.
        sig { returns(Time) }
        attr_accessor :effective_at

        # The date this billing provider configuration is superseded by the next entry.
        # Null for the last entry in the schedule.
        sig { returns(T.nilable(Time)) }
        attr_reader :effective_until

        sig { params(effective_until: Time).void }
        attr_writer :effective_until

        sig do
          params(
            billing_provider_configuration:
              T.nilable(
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::OrHash
              ),
            effective_at: Time,
            effective_until: Time
          ).returns(T.attached_class)
        end
        def self.new(
          billing_provider_configuration:,
          # The date this billing provider configuration became or becomes active.
          effective_at:,
          # The date this billing provider configuration is superseded by the next entry.
          # Null for the last entry in the schedule.
          effective_until: nil
        )
        end

        sig do
          override.returns(
            {
              billing_provider_configuration:
                T.nilable(
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration
                ),
              effective_at: Time,
              effective_until: Time
            }
          )
        end
        def to_hash
        end

        class BillingProviderConfiguration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # ID of this configuration; can be provided as the
          # billing_provider_configuration_id when creating a contract.
          sig { returns(String) }
          attr_accessor :id

          sig { returns(T.nilable(Time)) }
          attr_accessor :archived_at

          # The billing provider set for this configuration.
          sig do
            returns(
              MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          end
          attr_accessor :billing_provider

          # Configuration for the billing provider. The structure of this object is specific
          # to the billing provider.
          sig { returns(T::Hash[Symbol, T.anything]) }
          attr_accessor :configuration

          sig { returns(String) }
          attr_accessor :customer_id

          # The method to use for delivering invoices to this customer.
          sig do
            returns(
              MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
            )
          end
          attr_accessor :delivery_method

          # Configuration for the delivery method. The structure of this object is specific
          # to the delivery method.
          sig { returns(T::Hash[Symbol, T.anything]) }
          attr_accessor :delivery_method_configuration

          # ID of the delivery method to use for this customer.
          sig { returns(String) }
          attr_accessor :delivery_method_id

          # Rules that stop matching invoices from being sent to the billing provider.
          # Supported for Stripe, NetSuite, AWS Marketplace, Azure, and GCP billing provider
          # configurations. When omitted, every invoice is sent to the billing provider.
          # Stripe invoices can be force-sent after a rule suppresses them.
          sig do
            returns(
              T.nilable(
                T::Array[
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration
                ]
              )
            )
          end
          attr_reader :unbillable_invoices_configuration

          sig do
            params(
              unbillable_invoices_configuration:
                T::Array[
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::OrHash
                ]
            ).void
          end
          attr_writer :unbillable_invoices_configuration

          sig do
            params(
              id: String,
              archived_at: T.nilable(Time),
              billing_provider:
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::OrSymbol,
              configuration: T::Hash[Symbol, T.anything],
              customer_id: String,
              delivery_method:
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod::OrSymbol,
              delivery_method_configuration: T::Hash[Symbol, T.anything],
              delivery_method_id: String,
              unbillable_invoices_configuration:
                T::Array[
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::OrHash
                ]
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of this configuration; can be provided as the
            # billing_provider_configuration_id when creating a contract.
            id:,
            archived_at:,
            # The billing provider set for this configuration.
            billing_provider:,
            # Configuration for the billing provider. The structure of this object is specific
            # to the billing provider.
            configuration:,
            customer_id:,
            # The method to use for delivering invoices to this customer.
            delivery_method:,
            # Configuration for the delivery method. The structure of this object is specific
            # to the delivery method.
            delivery_method_configuration:,
            # ID of the delivery method to use for this customer.
            delivery_method_id:,
            # Rules that stop matching invoices from being sent to the billing provider.
            # Supported for Stripe, NetSuite, AWS Marketplace, Azure, and GCP billing provider
            # configurations. When omitted, every invoice is sent to the billing provider.
            # Stripe invoices can be force-sent after a rule suppresses them.
            unbillable_invoices_configuration: nil
          )
          end

          sig do
            override.returns(
              {
                id: String,
                archived_at: T.nilable(Time),
                billing_provider:
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol,
                configuration: T::Hash[Symbol, T.anything],
                customer_id: String,
                delivery_method:
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol,
                delivery_method_configuration: T::Hash[Symbol, T.anything],
                delivery_method_id: String,
                unbillable_invoices_configuration:
                  T::Array[
                    MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration
                  ]
              }
            )
          end
          def to_hash
          end

          # The billing provider set for this configuration.
          module BillingProvider
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AWS_MARKETPLACE =
              T.let(
                :aws_marketplace,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )
            STRIPE =
              T.let(
                :stripe,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )
            NETSUITE =
              T.let(
                :netsuite,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )
            CUSTOM =
              T.let(
                :custom,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )
            AZURE_MARKETPLACE =
              T.let(
                :azure_marketplace,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )
            QUICKBOOKS_ONLINE =
              T.let(
                :quickbooks_online,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )
            WORKDAY =
              T.let(
                :workday,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )
            GCP_MARKETPLACE =
              T.let(
                :gcp_marketplace,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )
            METRONOME =
              T.let(
                :metronome,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The method to use for delivering invoices to this customer.
          module DeliveryMethod
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DIRECT_TO_BILLING_PROVIDER =
              T.let(
                :direct_to_billing_provider,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
              )
            AWS_SQS =
              T.let(
                :aws_sqs,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
              )
            AWS_SNS =
              T.let(
                :aws_sns,
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class UnbillableInvoicesConfiguration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # The type of invoice this rule applies to.
            sig do
              returns(
                MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol
              )
            end
            attr_accessor :invoice_type

            # Restricts the rule to invoices in this fiat currency. Omit for a catch-all rule
            # that applies to every currency of the `invoice_type`. Required when `max_amount`
            # is set.
            sig { returns(T.nilable(String)) }
            attr_reader :fiat_credit_type_id

            sig { params(fiat_credit_type_id: String).void }
            attr_writer :fiat_credit_type_id

            # A positive decimal, in the units of `fiat_credit_type_id`. Only invoices whose
            # total is at or below this amount are suppressed; a higher total is still sent to
            # the billing provider. When omitted, every matching invoice is suppressed
            # regardless of amount.
            sig { returns(T.nilable(Float)) }
            attr_reader :max_amount

            sig { params(max_amount: Float).void }
            attr_writer :max_amount

            # An individual rule that, when evaluated to true, indicates that any invoices for
            # this billing provider will not be sent to its associated destination for the
            # associated contract. Rules only apply to the specified `invoice_type` (or all
            # invoices if omitted) and `fiat_credit_type_id` (or all invoices if omitted).
            # Rule precedence is evaluated from more specific to less specific. This method
            # will fail with a 400 if multiple rules with the same specificity are included.
            sig do
              params(
                invoice_type:
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::OrSymbol,
                fiat_credit_type_id: String,
                max_amount: Float
              ).returns(T.attached_class)
            end
            def self.new(
              # The type of invoice this rule applies to.
              invoice_type:,
              # Restricts the rule to invoices in this fiat currency. Omit for a catch-all rule
              # that applies to every currency of the `invoice_type`. Required when `max_amount`
              # is set.
              fiat_credit_type_id: nil,
              # A positive decimal, in the units of `fiat_credit_type_id`. Only invoices whose
              # total is at or below this amount are suppressed; a higher total is still sent to
              # the billing provider. When omitted, every matching invoice is suppressed
              # regardless of amount.
              max_amount: nil
            )
            end

            sig do
              override.returns(
                {
                  invoice_type:
                    MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol,
                  fiat_credit_type_id: String,
                  max_amount: Float
                }
              )
            end
            def to_hash
            end

            # The type of invoice this rule applies to.
            module InvoiceType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USAGE =
                T.let(
                  :USAGE,
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol
                )
              SCHEDULED =
                T.let(
                  :SCHEDULED,
                  MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::BillingProviderConfigurationSchedule::BillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end
      end

      class Credit < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::Credit,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(MetronomeSDK::ContractV2::Credit::Product) }
        attr_reader :product

        sig do
          params(
            product: MetronomeSDK::ContractV2::Credit::Product::OrHash
          ).void
        end
        attr_writer :product

        sig { returns(MetronomeSDK::ContractV2::Credit::Type::TaggedSymbol) }
        attr_accessor :type

        # The schedule that the customer will gain access to the credits.
        sig { returns(T.nilable(MetronomeSDK::ScheduleDuration)) }
        attr_reader :access_schedule

        sig do
          params(access_schedule: MetronomeSDK::ScheduleDuration::OrHash).void
        end
        attr_writer :access_schedule

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_contract_ids

        sig { params(applicable_contract_ids: T::Array[String]).void }
        attr_writer :applicable_contract_ids

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_ids

        sig { params(applicable_product_ids: T::Array[String]).void }
        attr_writer :applicable_product_ids

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_tags

        sig { params(applicable_product_tags: T::Array[String]).void }
        attr_writer :applicable_product_tags

        sig { returns(T.nilable(Time)) }
        attr_reader :archived_at

        sig { params(archived_at: Time).void }
        attr_writer :archived_at

        # The current balance of the credit or commit. This balance reflects the amount of
        # credit or commit that the customer has access to use at this moment - thus,
        # expired and upcoming credit or commit segments contribute 0 to the balance. The
        # balance will match the sum of all ledger entries with the exception of the case
        # where the sum of negative manual ledger entries exceeds the positive amount
        # remaining on the credit or commit - in that case, the balance will be 0. All
        # manual ledger entries associated with active credit or commit segments are
        # included in the balance, including future-dated manual ledger entries.
        sig { returns(T.nilable(Float)) }
        attr_reader :balance

        sig { params(balance: Float).void }
        attr_writer :balance

        sig { returns(T.nilable(MetronomeSDK::ContractV2::Credit::Contract)) }
        attr_reader :contract

        sig do
          params(
            contract: MetronomeSDK::ContractV2::Credit::Contract::OrHash
          ).void
        end
        attr_writer :contract

        # Timestamp of when the credit was created.
        #
        # - Recurring credits: latter of credit service period date and parent credit
        #   start date
        sig { returns(T.nilable(Time)) }
        attr_reader :created_at

        sig { params(created_at: Time).void }
        attr_writer :created_at

        # The actor who created this credit. Omitted for system-generated credits such as
        # recurring credits.
        sig { returns(T.nilable(String)) }
        attr_reader :created_by

        sig { params(created_by: String).void }
        attr_writer :created_by

        # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :custom_fields

        sig { params(custom_fields: T::Hash[Symbol, String]).void }
        attr_writer :custom_fields

        sig { returns(T.nilable(String)) }
        attr_reader :description

        sig { params(description: String).void }
        attr_writer :description

        # Optional configuration for credit hierarchy access control
        sig { returns(T.nilable(MetronomeSDK::CommitHierarchyConfiguration)) }
        attr_reader :hierarchy_configuration

        sig do
          params(
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash
          ).void
        end
        attr_writer :hierarchy_configuration

        # A list of ordered events that impact the balance of a credit. For example, an
        # invoice deduction or an expiration.
        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::ContractV2::Credit::Ledger::Variants]
            )
          )
        end
        attr_reader :ledger

        sig do
          params(
            ledger:
              T::Array[
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::OrHash
                )
              ]
          ).void
        end
        attr_writer :ledger

        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # This field's availability is dependent on your client's configuration.
        sig { returns(T.nilable(String)) }
        attr_reader :netsuite_sales_order_id

        sig { params(netsuite_sales_order_id: String).void }
        attr_writer :netsuite_sales_order_id

        # If multiple credits or commits are applicable, the one with the lower priority
        # will apply first.
        sig { returns(T.nilable(Float)) }
        attr_reader :priority

        sig { params(priority: Float).void }
        attr_writer :priority

        # The ID of the recurring credit that created this credit
        sig { returns(T.nilable(String)) }
        attr_reader :recurring_credit_id

        sig { params(recurring_credit_id: String).void }
        attr_writer :recurring_credit_id

        sig do
          returns(T.nilable(MetronomeSDK::ContractV2::Credit::RolledOverFrom))
        end
        attr_reader :rolled_over_from

        sig do
          params(
            rolled_over_from:
              MetronomeSDK::ContractV2::Credit::RolledOverFrom::OrHash
          ).void
        end
        attr_writer :rolled_over_from

        # This field's availability is dependent on your client's configuration.
        sig { returns(T.nilable(String)) }
        attr_reader :salesforce_opportunity_id

        sig { params(salesforce_opportunity_id: String).void }
        attr_writer :salesforce_opportunity_id

        # List of filters that determine what kind of customer usage draws down a commit
        # or credit. A customer's usage needs to meet the condition of at least one of the
        # specifiers to contribute to a commit's or credit's drawdown.
        sig { returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifier])) }
        attr_reader :specifiers

        sig do
          params(
            specifiers: T::Array[MetronomeSDK::CommitSpecifier::OrHash]
          ).void
        end
        attr_writer :specifiers

        # Attach a subscription to the recurring commit/credit.
        sig do
          returns(T.nilable(MetronomeSDK::RecurringCommitSubscriptionConfig))
        end
        attr_reader :subscription_config

        sig do
          params(
            subscription_config:
              MetronomeSDK::RecurringCommitSubscriptionConfig::OrHash
          ).void
        end
        attr_writer :subscription_config

        sig do
          params(
            id: String,
            product: MetronomeSDK::ContractV2::Credit::Product::OrHash,
            type: MetronomeSDK::ContractV2::Credit::Type::OrSymbol,
            access_schedule: MetronomeSDK::ScheduleDuration::OrHash,
            applicable_contract_ids: T::Array[String],
            applicable_product_ids: T::Array[String],
            applicable_product_tags: T::Array[String],
            archived_at: Time,
            balance: Float,
            contract: MetronomeSDK::ContractV2::Credit::Contract::OrHash,
            created_at: Time,
            created_by: String,
            custom_fields: T::Hash[Symbol, String],
            description: String,
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash,
            ledger:
              T::Array[
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::OrHash,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::OrHash
                )
              ],
            name: String,
            netsuite_sales_order_id: String,
            priority: Float,
            recurring_credit_id: String,
            rolled_over_from:
              MetronomeSDK::ContractV2::Credit::RolledOverFrom::OrHash,
            salesforce_opportunity_id: String,
            specifiers: T::Array[MetronomeSDK::CommitSpecifier::OrHash],
            subscription_config:
              MetronomeSDK::RecurringCommitSubscriptionConfig::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          product:,
          type:,
          # The schedule that the customer will gain access to the credits.
          access_schedule: nil,
          applicable_contract_ids: nil,
          applicable_product_ids: nil,
          applicable_product_tags: nil,
          archived_at: nil,
          # The current balance of the credit or commit. This balance reflects the amount of
          # credit or commit that the customer has access to use at this moment - thus,
          # expired and upcoming credit or commit segments contribute 0 to the balance. The
          # balance will match the sum of all ledger entries with the exception of the case
          # where the sum of negative manual ledger entries exceeds the positive amount
          # remaining on the credit or commit - in that case, the balance will be 0. All
          # manual ledger entries associated with active credit or commit segments are
          # included in the balance, including future-dated manual ledger entries.
          balance: nil,
          contract: nil,
          # Timestamp of when the credit was created.
          #
          # - Recurring credits: latter of credit service period date and parent credit
          #   start date
          created_at: nil,
          # The actor who created this credit. Omitted for system-generated credits such as
          # recurring credits.
          created_by: nil,
          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          custom_fields: nil,
          description: nil,
          # Optional configuration for credit hierarchy access control
          hierarchy_configuration: nil,
          # A list of ordered events that impact the balance of a credit. For example, an
          # invoice deduction or an expiration.
          ledger: nil,
          name: nil,
          # This field's availability is dependent on your client's configuration.
          netsuite_sales_order_id: nil,
          # If multiple credits or commits are applicable, the one with the lower priority
          # will apply first.
          priority: nil,
          # The ID of the recurring credit that created this credit
          recurring_credit_id: nil,
          rolled_over_from: nil,
          # This field's availability is dependent on your client's configuration.
          salesforce_opportunity_id: nil,
          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown.
          specifiers: nil,
          # Attach a subscription to the recurring commit/credit.
          subscription_config: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              product: MetronomeSDK::ContractV2::Credit::Product,
              type: MetronomeSDK::ContractV2::Credit::Type::TaggedSymbol,
              access_schedule: MetronomeSDK::ScheduleDuration,
              applicable_contract_ids: T::Array[String],
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              archived_at: Time,
              balance: Float,
              contract: MetronomeSDK::ContractV2::Credit::Contract,
              created_at: Time,
              created_by: String,
              custom_fields: T::Hash[Symbol, String],
              description: String,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration,
              ledger:
                T::Array[MetronomeSDK::ContractV2::Credit::Ledger::Variants],
              name: String,
              netsuite_sales_order_id: String,
              priority: Float,
              recurring_credit_id: String,
              rolled_over_from:
                MetronomeSDK::ContractV2::Credit::RolledOverFrom,
              salesforce_opportunity_id: String,
              specifiers: T::Array[MetronomeSDK::CommitSpecifier],
              subscription_config:
                MetronomeSDK::RecurringCommitSubscriptionConfig
            }
          )
        end
        def to_hash
        end

        class Product < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Credit::Product,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(String) }
          attr_accessor :name

          sig { params(id: String, name: String).returns(T.attached_class) }
          def self.new(id:, name:)
          end

          sig { override.returns({ id: String, name: String }) }
          def to_hash
          end
        end

        module Type
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::Credit::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CREDIT =
            T.let(:CREDIT, MetronomeSDK::ContractV2::Credit::Type::TaggedSymbol)

          sig do
            override.returns(
              T::Array[MetronomeSDK::ContractV2::Credit::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        class Contract < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Credit::Contract,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { params(id: String).returns(T.attached_class) }
          def self.new(id:)
          end

          sig { override.returns({ id: String }) }
          def to_hash
          end
        end

        module Ledger
          extend MetronomeSDK::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry,
                MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry,
                MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry,
                MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry,
                MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry,
                MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry,
                MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry,
                MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry
              )
            end

          class CreditSegmentStartLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, segment_id:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREDIT_SEGMENT_START =
                T.let(
                  :CREDIT_SEGMENT_START,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditSegmentStartLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class CreditAutomatedInvoiceDeductionLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :invoice_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig { returns(T.nilable(String)) }
            attr_reader :contract_id

            sig { params(contract_id: String).void }
            attr_writer :contract_id

            sig do
              params(
                amount: Float,
                invoice_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type::OrSymbol,
                contract_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              invoice_id:,
              segment_id:,
              timestamp:,
              type:,
              contract_id: nil
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  invoice_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol,
                  contract_id: String
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREDIT_AUTOMATED_INVOICE_DEDUCTION =
                T.let(
                  :CREDIT_AUTOMATED_INVOICE_DEDUCTION,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class CreditExpirationLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, segment_id:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREDIT_EXPIRATION =
                T.let(
                  :CREDIT_EXPIRATION,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditExpirationLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class CreditCanceledLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :invoice_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig { returns(T.nilable(String)) }
            attr_reader :contract_id

            sig { params(contract_id: String).void }
            attr_writer :contract_id

            sig do
              params(
                amount: Float,
                invoice_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type::OrSymbol,
                contract_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              invoice_id:,
              segment_id:,
              timestamp:,
              type:,
              contract_id: nil
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  invoice_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type::TaggedSymbol,
                  contract_id: String
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREDIT_CANCELED =
                T.let(
                  :CREDIT_CANCELED,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditCanceledLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class CreditCreditedLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :invoice_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig { returns(T.nilable(String)) }
            attr_reader :contract_id

            sig { params(contract_id: String).void }
            attr_writer :contract_id

            sig do
              params(
                amount: Float,
                invoice_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type::OrSymbol,
                contract_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              invoice_id:,
              segment_id:,
              timestamp:,
              type:,
              contract_id: nil
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  invoice_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type::TaggedSymbol,
                  contract_id: String
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREDIT_CREDITED =
                T.let(
                  :CREDIT_CREDITED,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditCreditedLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class CreditManualLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :reason

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                reason: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, reason:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  reason: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREDIT_MANUAL =
                T.let(
                  :CREDIT_MANUAL,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditManualLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class CreditSeatBasedAdjustmentLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(amount:, segment_id:, timestamp:, type:)
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREDIT_SEAT_BASED_ADJUSTMENT =
                T.let(
                  :CREDIT_SEAT_BASED_ADJUSTMENT,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class CreditRolloverLedgerEntry < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :amount

            sig { returns(String) }
            attr_accessor :new_contract_id

            sig { returns(String) }
            attr_accessor :segment_id

            sig { returns(Time) }
            attr_accessor :timestamp

            sig do
              returns(
                MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type::TaggedSymbol
              )
            end
            attr_accessor :type

            sig do
              params(
                amount: Float,
                new_contract_id: String,
                segment_id: String,
                timestamp: Time,
                type:
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              amount:,
              new_contract_id:,
              segment_id:,
              timestamp:,
              type:
            )
            end

            sig do
              override.returns(
                {
                  amount: Float,
                  new_contract_id: String,
                  segment_id: String,
                  timestamp: Time,
                  type:
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Type
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CREDIT_ROLLOVER =
                T.let(
                  :CREDIT_ROLLOVER,
                  MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Credit::Ledger::CreditRolloverLedgerEntry::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          sig do
            override.returns(
              T::Array[MetronomeSDK::ContractV2::Credit::Ledger::Variants]
            )
          end
          def self.variants
          end
        end

        class RolledOverFrom < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Credit::RolledOverFrom,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :contract_id

          sig { returns(String) }
          attr_accessor :credit_id

          sig do
            params(contract_id: String, credit_id: String).returns(
              T.attached_class
            )
          end
          def self.new(contract_id:, credit_id:)
          end

          sig { override.returns({ contract_id: String, credit_id: String }) }
          def to_hash
          end
        end
      end

      class CustomerBillingProviderConfiguration < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # ID of this configuration; can be provided as the
        # billing_provider_configuration_id when creating a contract.
        sig { returns(String) }
        attr_accessor :id

        sig { returns(T.nilable(Time)) }
        attr_accessor :archived_at

        # The billing provider set for this configuration.
        sig do
          returns(
            MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
          )
        end
        attr_accessor :billing_provider

        # Configuration for the billing provider. The structure of this object is specific
        # to the billing provider.
        sig { returns(T::Hash[Symbol, T.anything]) }
        attr_accessor :configuration

        sig { returns(String) }
        attr_accessor :customer_id

        # The method to use for delivering invoices to this customer.
        sig do
          returns(
            MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod::TaggedSymbol
          )
        end
        attr_accessor :delivery_method

        # Configuration for the delivery method. The structure of this object is specific
        # to the delivery method.
        sig { returns(T::Hash[Symbol, T.anything]) }
        attr_accessor :delivery_method_configuration

        # ID of the delivery method to use for this customer.
        sig { returns(String) }
        attr_accessor :delivery_method_id

        # Rules that stop matching invoices from being sent to the billing provider.
        # Supported for Stripe, NetSuite, AWS Marketplace, Azure, and GCP billing provider
        # configurations. When omitted, every invoice is sent to the billing provider.
        # Stripe invoices can be force-sent after a rule suppresses them.
        sig do
          returns(
            T.nilable(
              T::Array[
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration
              ]
            )
          )
        end
        attr_reader :unbillable_invoices_configuration

        sig do
          params(
            unbillable_invoices_configuration:
              T::Array[
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::OrHash
              ]
          ).void
        end
        attr_writer :unbillable_invoices_configuration

        sig do
          params(
            id: String,
            archived_at: T.nilable(Time),
            billing_provider:
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::OrSymbol,
            configuration: T::Hash[Symbol, T.anything],
            customer_id: String,
            delivery_method:
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod::OrSymbol,
            delivery_method_configuration: T::Hash[Symbol, T.anything],
            delivery_method_id: String,
            unbillable_invoices_configuration:
              T::Array[
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::OrHash
              ]
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of this configuration; can be provided as the
          # billing_provider_configuration_id when creating a contract.
          id:,
          archived_at:,
          # The billing provider set for this configuration.
          billing_provider:,
          # Configuration for the billing provider. The structure of this object is specific
          # to the billing provider.
          configuration:,
          customer_id:,
          # The method to use for delivering invoices to this customer.
          delivery_method:,
          # Configuration for the delivery method. The structure of this object is specific
          # to the delivery method.
          delivery_method_configuration:,
          # ID of the delivery method to use for this customer.
          delivery_method_id:,
          # Rules that stop matching invoices from being sent to the billing provider.
          # Supported for Stripe, NetSuite, AWS Marketplace, Azure, and GCP billing provider
          # configurations. When omitted, every invoice is sent to the billing provider.
          # Stripe invoices can be force-sent after a rule suppresses them.
          unbillable_invoices_configuration: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              archived_at: T.nilable(Time),
              billing_provider:
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol,
              configuration: T::Hash[Symbol, T.anything],
              customer_id: String,
              delivery_method:
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod::TaggedSymbol,
              delivery_method_configuration: T::Hash[Symbol, T.anything],
              delivery_method_id: String,
              unbillable_invoices_configuration:
                T::Array[
                  MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration
                ]
            }
          )
        end
        def to_hash
        end

        # The billing provider set for this configuration.
        module BillingProvider
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AWS_MARKETPLACE =
            T.let(
              :aws_marketplace,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          STRIPE =
            T.let(
              :stripe,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          NETSUITE =
            T.let(
              :netsuite,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          CUSTOM =
            T.let(
              :custom,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          AZURE_MARKETPLACE =
            T.let(
              :azure_marketplace,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          QUICKBOOKS_ONLINE =
            T.let(
              :quickbooks_online,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          WORKDAY =
            T.let(
              :workday,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          GCP_MARKETPLACE =
            T.let(
              :gcp_marketplace,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )
          METRONOME =
            T.let(
              :metronome,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::BillingProvider::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # The method to use for delivering invoices to this customer.
        module DeliveryMethod
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DIRECT_TO_BILLING_PROVIDER =
            T.let(
              :direct_to_billing_provider,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod::TaggedSymbol
            )
          AWS_SQS =
            T.let(
              :aws_sqs,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod::TaggedSymbol
            )
          AWS_SNS =
            T.let(
              :aws_sns,
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::DeliveryMethod::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class UnbillableInvoicesConfiguration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # The type of invoice this rule applies to.
          sig do
            returns(
              MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol
            )
          end
          attr_accessor :invoice_type

          # Restricts the rule to invoices in this fiat currency. Omit for a catch-all rule
          # that applies to every currency of the `invoice_type`. Required when `max_amount`
          # is set.
          sig { returns(T.nilable(String)) }
          attr_reader :fiat_credit_type_id

          sig { params(fiat_credit_type_id: String).void }
          attr_writer :fiat_credit_type_id

          # A positive decimal, in the units of `fiat_credit_type_id`. Only invoices whose
          # total is at or below this amount are suppressed; a higher total is still sent to
          # the billing provider. When omitted, every matching invoice is suppressed
          # regardless of amount.
          sig { returns(T.nilable(Float)) }
          attr_reader :max_amount

          sig { params(max_amount: Float).void }
          attr_writer :max_amount

          # An individual rule that, when evaluated to true, indicates that any invoices for
          # this billing provider will not be sent to its associated destination for the
          # associated contract. Rules only apply to the specified `invoice_type` (or all
          # invoices if omitted) and `fiat_credit_type_id` (or all invoices if omitted).
          # Rule precedence is evaluated from more specific to less specific. This method
          # will fail with a 400 if multiple rules with the same specificity are included.
          sig do
            params(
              invoice_type:
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::OrSymbol,
              fiat_credit_type_id: String,
              max_amount: Float
            ).returns(T.attached_class)
          end
          def self.new(
            # The type of invoice this rule applies to.
            invoice_type:,
            # Restricts the rule to invoices in this fiat currency. Omit for a catch-all rule
            # that applies to every currency of the `invoice_type`. Required when `max_amount`
            # is set.
            fiat_credit_type_id: nil,
            # A positive decimal, in the units of `fiat_credit_type_id`. Only invoices whose
            # total is at or below this amount are suppressed; a higher total is still sent to
            # the billing provider. When omitted, every matching invoice is suppressed
            # regardless of amount.
            max_amount: nil
          )
          end

          sig do
            override.returns(
              {
                invoice_type:
                  MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol,
                fiat_credit_type_id: String,
                max_amount: Float
              }
            )
          end
          def to_hash
          end

          # The type of invoice this rule applies to.
          module InvoiceType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            USAGE =
              T.let(
                :USAGE,
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol
              )
            SCHEDULED =
              T.let(
                :SCHEDULED,
                MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::CustomerBillingProviderConfiguration::UnbillableInvoicesConfiguration::InvoiceType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end

      class HasMore < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::HasMore,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # Whether there are more commits on this contract than the limit for this
        # endpoint. Use the /contracts/customerCommits/list endpoint to get the full list
        # of commits.
        sig { returns(T::Boolean) }
        attr_accessor :commits

        # Whether there are more credits on this contract than the limit for this
        # endpoint. Use the /contracts/customerCredits/list endpoint to get the full list
        # of credits.
        sig { returns(T::Boolean) }
        attr_accessor :credits

        # Indicates whether there are more items than the limit for this endpoint. Use the
        # respective list endpoints to get the full lists.
        sig do
          params(commits: T::Boolean, credits: T::Boolean).returns(
            T.attached_class
          )
        end
        def self.new(
          # Whether there are more commits on this contract than the limit for this
          # endpoint. Use the /contracts/customerCommits/list endpoint to get the full list
          # of commits.
          commits:,
          # Whether there are more credits on this contract than the limit for this
          # endpoint. Use the /contracts/customerCredits/list endpoint to get the full list
          # of credits.
          credits:
        )
        end

        sig { override.returns({ commits: T::Boolean, credits: T::Boolean }) }
        def to_hash
        end
      end

      # Either a **parent** configuration with a list of children or a **child**
      # configuration with a single parent.
      module HierarchyConfiguration
        extend MetronomeSDK::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration,
              MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2
            )
          end

        class ParentHierarchyConfiguration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # List of contracts that belong to this parent.
          sig do
            returns(
              T::Array[
                MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::Child
              ]
            )
          end
          attr_accessor :children

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior
              )
            )
          end
          attr_reader :parent_behavior

          sig do
            params(
              parent_behavior:
                MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::OrHash
            ).void
          end
          attr_writer :parent_behavior

          sig do
            params(
              children:
                T::Array[
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::Child::OrHash
                ],
              parent_behavior:
                MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # List of contracts that belong to this parent.
            children:,
            parent_behavior: nil
          )
          end

          sig do
            override.returns(
              {
                children:
                  T::Array[
                    MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::Child
                  ],
                parent_behavior:
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior
              }
            )
          end
          def to_hash
          end

          class Child < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::Child,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :contract_id

            sig { returns(String) }
            attr_accessor :customer_id

            sig do
              params(contract_id: String, customer_id: String).returns(
                T.attached_class
              )
            end
            def self.new(contract_id:, customer_id:)
            end

            sig do
              override.returns({ contract_id: String, customer_id: String })
            end
            def to_hash
            end
          end

          class ParentBehavior < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Indicates the desired behavior of consolidated invoices generated by the parent
            # in a customer hierarchy
            #
            # **CONCATENATE**: Statements on the invoices of child customers will be appended
            # to the consolidated invoice
            #
            # **NONE**: Do not generate consolidated invoices
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType::TaggedSymbol
                )
              )
            end
            attr_reader :invoice_consolidation_type

            sig do
              params(
                invoice_consolidation_type:
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType::OrSymbol
              ).void
            end
            attr_writer :invoice_consolidation_type

            sig do
              params(
                invoice_consolidation_type:
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Indicates the desired behavior of consolidated invoices generated by the parent
              # in a customer hierarchy
              #
              # **CONCATENATE**: Statements on the invoices of child customers will be appended
              # to the consolidated invoice
              #
              # **NONE**: Do not generate consolidated invoices
              invoice_consolidation_type: nil
            )
            end

            sig do
              override.returns(
                {
                  invoice_consolidation_type:
                    MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            # Indicates the desired behavior of consolidated invoices generated by the parent
            # in a customer hierarchy
            #
            # **CONCATENATE**: Statements on the invoices of child customers will be appended
            # to the consolidated invoice
            #
            # **NONE**: Do not generate consolidated invoices
            module InvoiceConsolidationType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              CONCATENATE =
                T.let(
                  :CONCATENATE,
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType::TaggedSymbol
                )
              NONE =
                T.let(
                  :NONE,
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::HierarchyConfiguration::ParentHierarchyConfiguration::ParentBehavior::InvoiceConsolidationType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class ChildHierarchyConfigurationV2 < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # The single parent contract/customer for this child.
          sig do
            returns(
              MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Parent
            )
          end
          attr_reader :parent

          sig do
            params(
              parent:
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Parent::OrHash
            ).void
          end
          attr_writer :parent

          # Indicates which customer should pay for the child's invoice charges **SELF**:
          # The child pays for its own invoice charges **PARENT**: The parent pays for the
          # child's invoice charges
          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer::TaggedSymbol
              )
            )
          end
          attr_reader :payer

          sig do
            params(
              payer:
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer::OrSymbol
            ).void
          end
          attr_writer :payer

          # Indicates the behavior of the child's invoice statements on the parent's
          # invoices.
          #
          # **CONSOLIDATE**: Child's invoice statements will be added to parent's
          # consolidated invoices
          #
          # **SEPARATE**: Child's invoice statements will appear not appear on parent's
          # consolidated invoices
          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior::TaggedSymbol
              )
            )
          end
          attr_reader :usage_statement_behavior

          sig do
            params(
              usage_statement_behavior:
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior::OrSymbol
            ).void
          end
          attr_writer :usage_statement_behavior

          sig do
            params(
              parent:
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Parent::OrHash,
              payer:
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer::OrSymbol,
              usage_statement_behavior:
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The single parent contract/customer for this child.
            parent:,
            # Indicates which customer should pay for the child's invoice charges **SELF**:
            # The child pays for its own invoice charges **PARENT**: The parent pays for the
            # child's invoice charges
            payer: nil,
            # Indicates the behavior of the child's invoice statements on the parent's
            # invoices.
            #
            # **CONSOLIDATE**: Child's invoice statements will be added to parent's
            # consolidated invoices
            #
            # **SEPARATE**: Child's invoice statements will appear not appear on parent's
            # consolidated invoices
            usage_statement_behavior: nil
          )
          end

          sig do
            override.returns(
              {
                parent:
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Parent,
                payer:
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer::TaggedSymbol,
                usage_statement_behavior:
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          class Parent < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Parent,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :contract_id

            sig { returns(String) }
            attr_accessor :customer_id

            # The single parent contract/customer for this child.
            sig do
              params(contract_id: String, customer_id: String).returns(
                T.attached_class
              )
            end
            def self.new(contract_id:, customer_id:)
            end

            sig do
              override.returns({ contract_id: String, customer_id: String })
            end
            def to_hash
            end
          end

          # Indicates which customer should pay for the child's invoice charges **SELF**:
          # The child pays for its own invoice charges **PARENT**: The parent pays for the
          # child's invoice charges
          module Payer
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SELF =
              T.let(
                :SELF,
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer::TaggedSymbol
              )
            PARENT =
              T.let(
                :PARENT,
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::Payer::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Indicates the behavior of the child's invoice statements on the parent's
          # invoices.
          #
          # **CONSOLIDATE**: Child's invoice statements will be added to parent's
          # consolidated invoices
          #
          # **SEPARATE**: Child's invoice statements will appear not appear on parent's
          # consolidated invoices
          module UsageStatementBehavior
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CONSOLIDATE =
              T.let(
                :CONSOLIDATE,
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior::TaggedSymbol
              )
            SEPARATE =
              T.let(
                :SEPARATE,
                MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::HierarchyConfiguration::ChildHierarchyConfigurationV2::UsageStatementBehavior::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        sig do
          override.returns(
            T::Array[MetronomeSDK::ContractV2::HierarchyConfiguration::Variants]
          )
        end
        def self.variants
        end
      end

      # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
      # prices automatically. EXPLICIT prioritization requires specifying priorities for
      # each multiplier; the one with the lowest priority value will be prioritized
      # first.
      module MultiplierOverridePrioritization
        extend MetronomeSDK::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              MetronomeSDK::ContractV2::MultiplierOverridePrioritization
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LOWEST_MULTIPLIER =
          T.let(
            :LOWEST_MULTIPLIER,
            MetronomeSDK::ContractV2::MultiplierOverridePrioritization::TaggedSymbol
          )
        EXPLICIT =
          T.let(
            :EXPLICIT,
            MetronomeSDK::ContractV2::MultiplierOverridePrioritization::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              MetronomeSDK::ContractV2::MultiplierOverridePrioritization::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class RecurringCommit < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::RecurringCommit,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # The amount of commit to grant.
        sig { returns(MetronomeSDK::ContractV2::RecurringCommit::AccessAmount) }
        attr_reader :access_amount

        sig do
          params(
            access_amount:
              MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::OrHash
          ).void
        end
        attr_writer :access_amount

        # The date this recurring commit's billing periods are anchored to.
        sig { returns(Time) }
        attr_accessor :anchor_date

        # The amount of time the created commits will be valid for
        sig do
          returns(MetronomeSDK::ContractV2::RecurringCommit::CommitDuration)
        end
        attr_reader :commit_duration

        sig do
          params(
            commit_duration:
              MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::OrHash
          ).void
        end
        attr_writer :commit_duration

        # Will be passed down to the individual commits
        sig { returns(Float) }
        attr_accessor :priority

        sig { returns(MetronomeSDK::ContractV2::RecurringCommit::Product) }
        attr_reader :product

        sig do
          params(
            product: MetronomeSDK::ContractV2::RecurringCommit::Product::OrHash
          ).void
        end
        attr_writer :product

        # Whether the created commits will use the commit rate or list rate
        sig do
          returns(
            MetronomeSDK::ContractV2::RecurringCommit::RateType::TaggedSymbol
          )
        end
        attr_accessor :rate_type

        # Determines the start time for the first commit
        sig { returns(Time) }
        attr_accessor :starting_at

        # Will be passed down to the individual commits
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_ids

        sig { params(applicable_product_ids: T::Array[String]).void }
        attr_writer :applicable_product_ids

        # Will be passed down to the individual commits
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_tags

        sig { params(applicable_product_tags: T::Array[String]).void }
        attr_writer :applicable_product_tags

        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::RecurringCommit::Contract)
          )
        end
        attr_reader :contract

        sig do
          params(
            contract:
              MetronomeSDK::ContractV2::RecurringCommit::Contract::OrHash
          ).void
        end
        attr_writer :contract

        # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :custom_fields

        sig { params(custom_fields: T::Hash[Symbol, String]).void }
        attr_writer :custom_fields

        # Will be passed down to the individual commits
        sig { returns(T.nilable(String)) }
        attr_reader :description

        sig { params(description: String).void }
        attr_writer :description

        # Determines when the contract will stop creating recurring commits. Optional
        sig { returns(T.nilable(Time)) }
        attr_reader :ending_before

        sig { params(ending_before: Time).void }
        attr_writer :ending_before

        # Optional configuration for recurring credit hierarchy access control
        sig { returns(T.nilable(MetronomeSDK::CommitHierarchyConfiguration)) }
        attr_reader :hierarchy_configuration

        sig do
          params(
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash
          ).void
        end
        attr_writer :hierarchy_configuration

        # The amount the customer should be billed for the commit. Not required.
        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::RecurringCommit::InvoiceAmount)
          )
        end
        attr_reader :invoice_amount

        sig do
          params(
            invoice_amount:
              MetronomeSDK::ContractV2::RecurringCommit::InvoiceAmount::OrHash
          ).void
        end
        attr_writer :invoice_amount

        # Displayed on invoices. Will be passed through to the individual commits
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # Will be passed down to the individual commits
        sig { returns(T.nilable(String)) }
        attr_reader :netsuite_sales_order_id

        sig { params(netsuite_sales_order_id: String).void }
        attr_writer :netsuite_sales_order_id

        # Determines whether the first and last commit will be prorated. If not provided,
        # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::RecurringCommit::Proration::TaggedSymbol
            )
          )
        end
        attr_reader :proration

        sig do
          params(
            proration:
              MetronomeSDK::ContractV2::RecurringCommit::Proration::OrSymbol
          ).void
        end
        attr_writer :proration

        # Rounding configuration for prorated recurring commit amounts.
        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding
            )
          )
        end
        attr_reader :proration_rounding

        sig do
          params(
            proration_rounding:
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::OrHash
              )
          ).void
        end
        attr_writer :proration_rounding

        # The frequency at which the recurring commits will be created. If not provided: -
        # The commits will be created on the usage invoice frequency. If provided: - The
        # period defined in the duration will correspond to this frequency. - Commits will
        # be created aligned with the recurring commit's starting_at rather than the usage
        # invoice dates. - Daily recurring commits have a limit of one per contract, and
        # are unable to be created with seat-based subscriptions
        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol
            )
          )
        end
        attr_reader :recurrence_frequency

        sig do
          params(
            recurrence_frequency:
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::OrSymbol
          ).void
        end
        attr_writer :recurrence_frequency

        # Will be passed down to the individual commits. This controls how much of an
        # individual unexpired commit will roll over upon contract transition. Must be
        # between 0 and 1.
        sig { returns(T.nilable(Float)) }
        attr_reader :rollover_fraction

        sig { params(rollover_fraction: Float).void }
        attr_writer :rollover_fraction

        # List of filters that determine what kind of customer usage draws down a commit
        # or credit. A customer's usage needs to meet the condition of at least one of the
        # specifiers to contribute to a commit's or credit's drawdown.
        sig { returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifier])) }
        attr_reader :specifiers

        sig do
          params(
            specifiers: T::Array[MetronomeSDK::CommitSpecifier::OrHash]
          ).void
        end
        attr_writer :specifiers

        # Attach a subscription to the recurring commit/credit.
        sig do
          returns(T.nilable(MetronomeSDK::RecurringCommitSubscriptionConfig))
        end
        attr_reader :subscription_config

        sig do
          params(
            subscription_config:
              MetronomeSDK::RecurringCommitSubscriptionConfig::OrHash
          ).void
        end
        attr_writer :subscription_config

        sig do
          params(
            id: String,
            access_amount:
              MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::OrHash,
            anchor_date: Time,
            commit_duration:
              MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::OrHash,
            priority: Float,
            product: MetronomeSDK::ContractV2::RecurringCommit::Product::OrHash,
            rate_type:
              MetronomeSDK::ContractV2::RecurringCommit::RateType::OrSymbol,
            starting_at: Time,
            applicable_product_ids: T::Array[String],
            applicable_product_tags: T::Array[String],
            contract:
              MetronomeSDK::ContractV2::RecurringCommit::Contract::OrHash,
            custom_fields: T::Hash[Symbol, String],
            description: String,
            ending_before: Time,
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash,
            invoice_amount:
              MetronomeSDK::ContractV2::RecurringCommit::InvoiceAmount::OrHash,
            name: String,
            netsuite_sales_order_id: String,
            proration:
              MetronomeSDK::ContractV2::RecurringCommit::Proration::OrSymbol,
            proration_rounding:
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::OrHash
              ),
            recurrence_frequency:
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::OrSymbol,
            rollover_fraction: Float,
            specifiers: T::Array[MetronomeSDK::CommitSpecifier::OrHash],
            subscription_config:
              MetronomeSDK::RecurringCommitSubscriptionConfig::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # The amount of commit to grant.
          access_amount:,
          # The date this recurring commit's billing periods are anchored to.
          anchor_date:,
          # The amount of time the created commits will be valid for
          commit_duration:,
          # Will be passed down to the individual commits
          priority:,
          product:,
          # Whether the created commits will use the commit rate or list rate
          rate_type:,
          # Determines the start time for the first commit
          starting_at:,
          # Will be passed down to the individual commits
          applicable_product_ids: nil,
          # Will be passed down to the individual commits
          applicable_product_tags: nil,
          contract: nil,
          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          custom_fields: nil,
          # Will be passed down to the individual commits
          description: nil,
          # Determines when the contract will stop creating recurring commits. Optional
          ending_before: nil,
          # Optional configuration for recurring credit hierarchy access control
          hierarchy_configuration: nil,
          # The amount the customer should be billed for the commit. Not required.
          invoice_amount: nil,
          # Displayed on invoices. Will be passed through to the individual commits
          name: nil,
          # Will be passed down to the individual commits
          netsuite_sales_order_id: nil,
          # Determines whether the first and last commit will be prorated. If not provided,
          # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
          proration: nil,
          # Rounding configuration for prorated recurring commit amounts.
          proration_rounding: nil,
          # The frequency at which the recurring commits will be created. If not provided: -
          # The commits will be created on the usage invoice frequency. If provided: - The
          # period defined in the duration will correspond to this frequency. - Commits will
          # be created aligned with the recurring commit's starting_at rather than the usage
          # invoice dates. - Daily recurring commits have a limit of one per contract, and
          # are unable to be created with seat-based subscriptions
          recurrence_frequency: nil,
          # Will be passed down to the individual commits. This controls how much of an
          # individual unexpired commit will roll over upon contract transition. Must be
          # between 0 and 1.
          rollover_fraction: nil,
          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown.
          specifiers: nil,
          # Attach a subscription to the recurring commit/credit.
          subscription_config: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              access_amount:
                MetronomeSDK::ContractV2::RecurringCommit::AccessAmount,
              anchor_date: Time,
              commit_duration:
                MetronomeSDK::ContractV2::RecurringCommit::CommitDuration,
              priority: Float,
              product: MetronomeSDK::ContractV2::RecurringCommit::Product,
              rate_type:
                MetronomeSDK::ContractV2::RecurringCommit::RateType::TaggedSymbol,
              starting_at: Time,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              contract: MetronomeSDK::ContractV2::RecurringCommit::Contract,
              custom_fields: T::Hash[Symbol, String],
              description: String,
              ending_before: Time,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration,
              invoice_amount:
                MetronomeSDK::ContractV2::RecurringCommit::InvoiceAmount,
              name: String,
              netsuite_sales_order_id: String,
              proration:
                MetronomeSDK::ContractV2::RecurringCommit::Proration::TaggedSymbol,
              proration_rounding:
                T.nilable(
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding
                ),
              recurrence_frequency:
                MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifier],
              subscription_config:
                MetronomeSDK::RecurringCommitSubscriptionConfig
            }
          )
        end
        def to_hash
        end

        class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCommit::AccessAmount,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # This ID identifies the credit type for the access amount. Quantity-based
          # recurring commits and credits return the null credit type UUID.
          sig { returns(String) }
          attr_accessor :credit_type_id

          sig { returns(Float) }
          attr_accessor :unit_price

          # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          # dollar cost of usage. `QUANTITY` deducts the number of units used.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType::TaggedSymbol
              )
            )
          end
          attr_reader :access_type

          sig do
            params(
              access_type:
                MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType::OrSymbol
            ).void
          end
          attr_writer :access_type

          sig { returns(T.nilable(Float)) }
          attr_reader :quantity

          sig { params(quantity: Float).void }
          attr_writer :quantity

          # The amount of commit to grant.
          sig do
            params(
              credit_type_id: String,
              unit_price: Float,
              access_type:
                MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType::OrSymbol,
              quantity: Float
            ).returns(T.attached_class)
          end
          def self.new(
            # This ID identifies the credit type for the access amount. Quantity-based
            # recurring commits and credits return the null credit type UUID.
            credit_type_id:,
            unit_price:,
            # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            # dollar cost of usage. `QUANTITY` deducts the number of units used.
            access_type: nil,
            quantity: nil
          )
          end

          sig do
            override.returns(
              {
                credit_type_id: String,
                unit_price: Float,
                access_type:
                  MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType::TaggedSymbol,
                quantity: Float
              }
            )
          end
          def to_hash
          end

          # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          # dollar cost of usage. `QUANTITY` deducts the number of units used.
          module AccessType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SPEND =
              T.let(
                :SPEND,
                MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType::TaggedSymbol
              )
            QUANTITY =
              T.let(
                :QUANTITY,
                MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::RecurringCommit::AccessAmount::AccessType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCommit::CommitDuration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(Float) }
          attr_accessor :value

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::Unit::TaggedSymbol
              )
            )
          end
          attr_reader :unit

          sig do
            params(
              unit:
                MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::Unit::OrSymbol
            ).void
          end
          attr_writer :unit

          # The amount of time the created commits will be valid for
          sig do
            params(
              value: Float,
              unit:
                MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::Unit::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(value:, unit: nil)
          end

          sig do
            override.returns(
              {
                value: Float,
                unit:
                  MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::Unit::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          module Unit
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::Unit
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PERIODS =
              T.let(
                :PERIODS,
                MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::Unit::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::RecurringCommit::CommitDuration::Unit::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Product < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCommit::Product,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(String) }
          attr_accessor :name

          sig { params(id: String, name: String).returns(T.attached_class) }
          def self.new(id:, name:)
          end

          sig { override.returns({ id: String, name: String }) }
          def to_hash
          end
        end

        # Whether the created commits will use the commit rate or list rate
        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::RecurringCommit::RateType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          COMMIT_RATE =
            T.let(
              :COMMIT_RATE,
              MetronomeSDK::ContractV2::RecurringCommit::RateType::TaggedSymbol
            )
          LIST_RATE =
            T.let(
              :LIST_RATE,
              MetronomeSDK::ContractV2::RecurringCommit::RateType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::RecurringCommit::RateType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Contract < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCommit::Contract,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { params(id: String).returns(T.attached_class) }
          def self.new(id:)
          end

          sig { override.returns({ id: String }) }
          def to_hash
          end
        end

        class InvoiceAmount < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCommit::InvoiceAmount,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :credit_type_id

          sig { returns(Float) }
          attr_accessor :quantity

          sig { returns(Float) }
          attr_accessor :unit_price

          # The amount the customer should be billed for the commit. Not required.
          sig do
            params(
              credit_type_id: String,
              quantity: Float,
              unit_price: Float
            ).returns(T.attached_class)
          end
          def self.new(credit_type_id:, quantity:, unit_price:)
          end

          sig do
            override.returns(
              { credit_type_id: String, quantity: Float, unit_price: Float }
            )
          end
          def to_hash
          end
        end

        # Determines whether the first and last commit will be prorated. If not provided,
        # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
        module Proration
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::RecurringCommit::Proration
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          NONE =
            T.let(
              :NONE,
              MetronomeSDK::ContractV2::RecurringCommit::Proration::TaggedSymbol
            )
          FIRST =
            T.let(
              :FIRST,
              MetronomeSDK::ContractV2::RecurringCommit::Proration::TaggedSymbol
            )
          LAST =
            T.let(
              :LAST,
              MetronomeSDK::ContractV2::RecurringCommit::Proration::TaggedSymbol
            )
          FIRST_AND_LAST =
            T.let(
              :FIRST_AND_LAST,
              MetronomeSDK::ContractV2::RecurringCommit::Proration::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::RecurringCommit::Proration::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access
              )
            )
          end
          attr_reader :access

          sig do
            params(
              access:
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::OrHash
            ).void
          end
          attr_writer :access

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice
              )
            )
          end
          attr_reader :invoice

          sig do
            params(
              invoice:
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::OrHash
            ).void
          end
          attr_writer :invoice

          # Rounding configuration for prorated recurring commit amounts.
          sig do
            params(
              access:
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::OrHash,
              invoice:
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::OrHash
            ).returns(T.attached_class)
          end
          def self.new(access: nil, invoice: nil)
          end

          sig do
            override.returns(
              {
                access:
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access,
                invoice:
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice
              }
            )
          end
          def to_hash
          end

          class Access < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Number of decimal places to round to. Applied directly to the stored monetary
            # representation. Negative values round to powers of 10 (e.g., -2 rounds to
            # nearest 100 in the stored unit).
            sig { returns(Float) }
            attr_accessor :decimal_places

            sig do
              returns(
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
              )
            end
            attr_accessor :rounding_method

            sig do
              params(
                decimal_places: Float,
                rounding_method:
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Number of decimal places to round to. Applied directly to the stored monetary
              # representation. Negative values round to powers of 10 (e.g., -2 rounds to
              # nearest 100 in the stored unit).
              decimal_places:,
              rounding_method:
            )
            end

            sig do
              override.returns(
                {
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module RoundingMethod
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              HALF_UP =
                T.let(
                  :HALF_UP,
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                )
              FLOOR =
                T.let(
                  :FLOOR,
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                )
              CEILING =
                T.let(
                  :CEILING,
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Invoice < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Number of decimal places to round to. Applied directly to the stored monetary
            # representation. Negative values round to powers of 10 (e.g., -2 rounds to
            # nearest 100 in the stored unit).
            sig { returns(Float) }
            attr_accessor :decimal_places

            sig do
              returns(
                MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
              )
            end
            attr_accessor :rounding_method

            sig do
              params(
                decimal_places: Float,
                rounding_method:
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Number of decimal places to round to. Applied directly to the stored monetary
              # representation. Negative values round to powers of 10 (e.g., -2 rounds to
              # nearest 100 in the stored unit).
              decimal_places:,
              rounding_method:
            )
            end

            sig do
              override.returns(
                {
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module RoundingMethod
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              HALF_UP =
                T.let(
                  :HALF_UP,
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                )
              FLOOR =
                T.let(
                  :FLOOR,
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                )
              CEILING =
                T.let(
                  :CEILING,
                  MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        # The frequency at which the recurring commits will be created. If not provided: -
        # The commits will be created on the usage invoice frequency. If provided: - The
        # period defined in the duration will correspond to this frequency. - Commits will
        # be created aligned with the recurring commit's starting_at rather than the usage
        # invoice dates. - Daily recurring commits have a limit of one per contract, and
        # are unable to be created with seat-based subscriptions
        module RecurrenceFrequency
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MONTHLY =
            T.let(
              :MONTHLY,
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol
            )
          QUARTERLY =
            T.let(
              :QUARTERLY,
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol
            )
          SEMI_ANNUAL =
            T.let(
              :SEMI_ANNUAL,
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol
            )
          ANNUAL =
            T.let(
              :ANNUAL,
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol
            )
          WEEKLY =
            T.let(
              :WEEKLY,
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol
            )
          DAILY =
            T.let(
              :DAILY,
              MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::RecurringCommit::RecurrenceFrequency::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class RecurringCredit < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::RecurringCredit,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        # The amount of commit to grant.
        sig { returns(MetronomeSDK::ContractV2::RecurringCredit::AccessAmount) }
        attr_reader :access_amount

        sig do
          params(
            access_amount:
              MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::OrHash
          ).void
        end
        attr_writer :access_amount

        # The date this recurring commit's billing periods are anchored to.
        sig { returns(Time) }
        attr_accessor :anchor_date

        # The amount of time the created commits will be valid for
        sig do
          returns(MetronomeSDK::ContractV2::RecurringCredit::CommitDuration)
        end
        attr_reader :commit_duration

        sig do
          params(
            commit_duration:
              MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::OrHash
          ).void
        end
        attr_writer :commit_duration

        # Will be passed down to the individual commits
        sig { returns(Float) }
        attr_accessor :priority

        sig { returns(MetronomeSDK::ContractV2::RecurringCredit::Product) }
        attr_reader :product

        sig do
          params(
            product: MetronomeSDK::ContractV2::RecurringCredit::Product::OrHash
          ).void
        end
        attr_writer :product

        # Whether the created commits will use the commit rate or list rate
        sig do
          returns(
            MetronomeSDK::ContractV2::RecurringCredit::RateType::TaggedSymbol
          )
        end
        attr_accessor :rate_type

        # Determines the start time for the first commit
        sig { returns(Time) }
        attr_accessor :starting_at

        # Will be passed down to the individual commits
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_ids

        sig { params(applicable_product_ids: T::Array[String]).void }
        attr_writer :applicable_product_ids

        # Will be passed down to the individual commits
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :applicable_product_tags

        sig { params(applicable_product_tags: T::Array[String]).void }
        attr_writer :applicable_product_tags

        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::RecurringCredit::Contract)
          )
        end
        attr_reader :contract

        sig do
          params(
            contract:
              MetronomeSDK::ContractV2::RecurringCredit::Contract::OrHash
          ).void
        end
        attr_writer :contract

        # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :custom_fields

        sig { params(custom_fields: T::Hash[Symbol, String]).void }
        attr_writer :custom_fields

        # Will be passed down to the individual commits
        sig { returns(T.nilable(String)) }
        attr_reader :description

        sig { params(description: String).void }
        attr_writer :description

        # Determines when the contract will stop creating recurring commits. Optional
        sig { returns(T.nilable(Time)) }
        attr_reader :ending_before

        sig { params(ending_before: Time).void }
        attr_writer :ending_before

        # Optional configuration for recurring credit hierarchy access control
        sig { returns(T.nilable(MetronomeSDK::CommitHierarchyConfiguration)) }
        attr_reader :hierarchy_configuration

        sig do
          params(
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash
          ).void
        end
        attr_writer :hierarchy_configuration

        # Displayed on invoices. Will be passed through to the individual commits
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # Will be passed down to the individual commits
        sig { returns(T.nilable(String)) }
        attr_reader :netsuite_sales_order_id

        sig { params(netsuite_sales_order_id: String).void }
        attr_writer :netsuite_sales_order_id

        # Determines whether the first and last commit will be prorated. If not provided,
        # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::RecurringCredit::Proration::TaggedSymbol
            )
          )
        end
        attr_reader :proration

        sig do
          params(
            proration:
              MetronomeSDK::ContractV2::RecurringCredit::Proration::OrSymbol
          ).void
        end
        attr_writer :proration

        # Rounding configuration for prorated recurring credit amounts.
        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding
            )
          )
        end
        attr_reader :proration_rounding

        sig do
          params(
            proration_rounding:
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::OrHash
              )
          ).void
        end
        attr_writer :proration_rounding

        # The frequency at which the recurring commits will be created. If not provided: -
        # The commits will be created on the usage invoice frequency. If provided: - The
        # period defined in the duration will correspond to this frequency. - Commits will
        # be created aligned with the recurring commit's starting_at rather than the usage
        # invoice dates. - Daily recurring commits have a limit of one per contract, and
        # are unable to be created with seat-based subscriptions
        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol
            )
          )
        end
        attr_reader :recurrence_frequency

        sig do
          params(
            recurrence_frequency:
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::OrSymbol
          ).void
        end
        attr_writer :recurrence_frequency

        # Will be passed down to the individual commits. This controls how much of an
        # individual unexpired commit will roll over upon contract transition. Must be
        # between 0 and 1.
        sig { returns(T.nilable(Float)) }
        attr_reader :rollover_fraction

        sig { params(rollover_fraction: Float).void }
        attr_writer :rollover_fraction

        # List of filters that determine what kind of customer usage draws down a commit
        # or credit. A customer's usage needs to meet the condition of at least one of the
        # specifiers to contribute to a commit's or credit's drawdown.
        sig { returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifier])) }
        attr_reader :specifiers

        sig do
          params(
            specifiers: T::Array[MetronomeSDK::CommitSpecifier::OrHash]
          ).void
        end
        attr_writer :specifiers

        # Attach a subscription to the recurring commit/credit.
        sig do
          returns(T.nilable(MetronomeSDK::RecurringCommitSubscriptionConfig))
        end
        attr_reader :subscription_config

        sig do
          params(
            subscription_config:
              MetronomeSDK::RecurringCommitSubscriptionConfig::OrHash
          ).void
        end
        attr_writer :subscription_config

        sig do
          params(
            id: String,
            access_amount:
              MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::OrHash,
            anchor_date: Time,
            commit_duration:
              MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::OrHash,
            priority: Float,
            product: MetronomeSDK::ContractV2::RecurringCredit::Product::OrHash,
            rate_type:
              MetronomeSDK::ContractV2::RecurringCredit::RateType::OrSymbol,
            starting_at: Time,
            applicable_product_ids: T::Array[String],
            applicable_product_tags: T::Array[String],
            contract:
              MetronomeSDK::ContractV2::RecurringCredit::Contract::OrHash,
            custom_fields: T::Hash[Symbol, String],
            description: String,
            ending_before: Time,
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash,
            name: String,
            netsuite_sales_order_id: String,
            proration:
              MetronomeSDK::ContractV2::RecurringCredit::Proration::OrSymbol,
            proration_rounding:
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::OrHash
              ),
            recurrence_frequency:
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::OrSymbol,
            rollover_fraction: Float,
            specifiers: T::Array[MetronomeSDK::CommitSpecifier::OrHash],
            subscription_config:
              MetronomeSDK::RecurringCommitSubscriptionConfig::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # The amount of commit to grant.
          access_amount:,
          # The date this recurring commit's billing periods are anchored to.
          anchor_date:,
          # The amount of time the created commits will be valid for
          commit_duration:,
          # Will be passed down to the individual commits
          priority:,
          product:,
          # Whether the created commits will use the commit rate or list rate
          rate_type:,
          # Determines the start time for the first commit
          starting_at:,
          # Will be passed down to the individual commits
          applicable_product_ids: nil,
          # Will be passed down to the individual commits
          applicable_product_tags: nil,
          contract: nil,
          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          custom_fields: nil,
          # Will be passed down to the individual commits
          description: nil,
          # Determines when the contract will stop creating recurring commits. Optional
          ending_before: nil,
          # Optional configuration for recurring credit hierarchy access control
          hierarchy_configuration: nil,
          # Displayed on invoices. Will be passed through to the individual commits
          name: nil,
          # Will be passed down to the individual commits
          netsuite_sales_order_id: nil,
          # Determines whether the first and last commit will be prorated. If not provided,
          # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
          proration: nil,
          # Rounding configuration for prorated recurring credit amounts.
          proration_rounding: nil,
          # The frequency at which the recurring commits will be created. If not provided: -
          # The commits will be created on the usage invoice frequency. If provided: - The
          # period defined in the duration will correspond to this frequency. - Commits will
          # be created aligned with the recurring commit's starting_at rather than the usage
          # invoice dates. - Daily recurring commits have a limit of one per contract, and
          # are unable to be created with seat-based subscriptions
          recurrence_frequency: nil,
          # Will be passed down to the individual commits. This controls how much of an
          # individual unexpired commit will roll over upon contract transition. Must be
          # between 0 and 1.
          rollover_fraction: nil,
          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown.
          specifiers: nil,
          # Attach a subscription to the recurring commit/credit.
          subscription_config: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              access_amount:
                MetronomeSDK::ContractV2::RecurringCredit::AccessAmount,
              anchor_date: Time,
              commit_duration:
                MetronomeSDK::ContractV2::RecurringCredit::CommitDuration,
              priority: Float,
              product: MetronomeSDK::ContractV2::RecurringCredit::Product,
              rate_type:
                MetronomeSDK::ContractV2::RecurringCredit::RateType::TaggedSymbol,
              starting_at: Time,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              contract: MetronomeSDK::ContractV2::RecurringCredit::Contract,
              custom_fields: T::Hash[Symbol, String],
              description: String,
              ending_before: Time,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration,
              name: String,
              netsuite_sales_order_id: String,
              proration:
                MetronomeSDK::ContractV2::RecurringCredit::Proration::TaggedSymbol,
              proration_rounding:
                T.nilable(
                  MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding
                ),
              recurrence_frequency:
                MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifier],
              subscription_config:
                MetronomeSDK::RecurringCommitSubscriptionConfig
            }
          )
        end
        def to_hash
        end

        class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCredit::AccessAmount,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # This ID identifies the credit type for the access amount. Quantity-based
          # recurring commits and credits return the null credit type UUID.
          sig { returns(String) }
          attr_accessor :credit_type_id

          sig { returns(Float) }
          attr_accessor :unit_price

          # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          # dollar cost of usage. `QUANTITY` deducts the number of units used.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType::TaggedSymbol
              )
            )
          end
          attr_reader :access_type

          sig do
            params(
              access_type:
                MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType::OrSymbol
            ).void
          end
          attr_writer :access_type

          sig { returns(T.nilable(Float)) }
          attr_reader :quantity

          sig { params(quantity: Float).void }
          attr_writer :quantity

          # The amount of commit to grant.
          sig do
            params(
              credit_type_id: String,
              unit_price: Float,
              access_type:
                MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType::OrSymbol,
              quantity: Float
            ).returns(T.attached_class)
          end
          def self.new(
            # This ID identifies the credit type for the access amount. Quantity-based
            # recurring commits and credits return the null credit type UUID.
            credit_type_id:,
            unit_price:,
            # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            # dollar cost of usage. `QUANTITY` deducts the number of units used.
            access_type: nil,
            quantity: nil
          )
          end

          sig do
            override.returns(
              {
                credit_type_id: String,
                unit_price: Float,
                access_type:
                  MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType::TaggedSymbol,
                quantity: Float
              }
            )
          end
          def to_hash
          end

          # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
          # dollar cost of usage. `QUANTITY` deducts the number of units used.
          module AccessType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SPEND =
              T.let(
                :SPEND,
                MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType::TaggedSymbol
              )
            QUANTITY =
              T.let(
                :QUANTITY,
                MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::RecurringCredit::AccessAmount::AccessType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCredit::CommitDuration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(Float) }
          attr_accessor :value

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::Unit::TaggedSymbol
              )
            )
          end
          attr_reader :unit

          sig do
            params(
              unit:
                MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::Unit::OrSymbol
            ).void
          end
          attr_writer :unit

          # The amount of time the created commits will be valid for
          sig do
            params(
              value: Float,
              unit:
                MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::Unit::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(value:, unit: nil)
          end

          sig do
            override.returns(
              {
                value: Float,
                unit:
                  MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::Unit::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          module Unit
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::Unit
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PERIODS =
              T.let(
                :PERIODS,
                MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::Unit::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::RecurringCredit::CommitDuration::Unit::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Product < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCredit::Product,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(String) }
          attr_accessor :name

          sig { params(id: String, name: String).returns(T.attached_class) }
          def self.new(id:, name:)
          end

          sig { override.returns({ id: String, name: String }) }
          def to_hash
          end
        end

        # Whether the created commits will use the commit rate or list rate
        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::RecurringCredit::RateType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          COMMIT_RATE =
            T.let(
              :COMMIT_RATE,
              MetronomeSDK::ContractV2::RecurringCredit::RateType::TaggedSymbol
            )
          LIST_RATE =
            T.let(
              :LIST_RATE,
              MetronomeSDK::ContractV2::RecurringCredit::RateType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::RecurringCredit::RateType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Contract < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCredit::Contract,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { params(id: String).returns(T.attached_class) }
          def self.new(id:)
          end

          sig { override.returns({ id: String }) }
          def to_hash
          end
        end

        # Determines whether the first and last commit will be prorated. If not provided,
        # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
        module Proration
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::RecurringCredit::Proration
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          NONE =
            T.let(
              :NONE,
              MetronomeSDK::ContractV2::RecurringCredit::Proration::TaggedSymbol
            )
          FIRST =
            T.let(
              :FIRST,
              MetronomeSDK::ContractV2::RecurringCredit::Proration::TaggedSymbol
            )
          LAST =
            T.let(
              :LAST,
              MetronomeSDK::ContractV2::RecurringCredit::Proration::TaggedSymbol
            )
          FIRST_AND_LAST =
            T.let(
              :FIRST_AND_LAST,
              MetronomeSDK::ContractV2::RecurringCredit::Proration::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::RecurringCredit::Proration::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access
              )
            )
          end
          attr_reader :access

          sig do
            params(
              access:
                MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::OrHash
            ).void
          end
          attr_writer :access

          # Rounding configuration for prorated recurring credit amounts.
          sig do
            params(
              access:
                MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::OrHash
            ).returns(T.attached_class)
          end
          def self.new(access: nil)
          end

          sig do
            override.returns(
              {
                access:
                  MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access
              }
            )
          end
          def to_hash
          end

          class Access < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Number of decimal places to round to. Applied directly to the stored monetary
            # representation. Negative values round to powers of 10 (e.g., -2 rounds to
            # nearest 100 in the stored unit).
            sig { returns(Float) }
            attr_accessor :decimal_places

            sig do
              returns(
                MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
              )
            end
            attr_accessor :rounding_method

            sig do
              params(
                decimal_places: Float,
                rounding_method:
                  MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Number of decimal places to round to. Applied directly to the stored monetary
              # representation. Negative values round to powers of 10 (e.g., -2 rounds to
              # nearest 100 in the stored unit).
              decimal_places:,
              rounding_method:
            )
            end

            sig do
              override.returns(
                {
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module RoundingMethod
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              HALF_UP =
                T.let(
                  :HALF_UP,
                  MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                )
              FLOOR =
                T.let(
                  :FLOOR,
                  MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                )
              CEILING =
                T.let(
                  :CEILING,
                  MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        # The frequency at which the recurring commits will be created. If not provided: -
        # The commits will be created on the usage invoice frequency. If provided: - The
        # period defined in the duration will correspond to this frequency. - Commits will
        # be created aligned with the recurring commit's starting_at rather than the usage
        # invoice dates. - Daily recurring commits have a limit of one per contract, and
        # are unable to be created with seat-based subscriptions
        module RecurrenceFrequency
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MONTHLY =
            T.let(
              :MONTHLY,
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol
            )
          QUARTERLY =
            T.let(
              :QUARTERLY,
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol
            )
          SEMI_ANNUAL =
            T.let(
              :SEMI_ANNUAL,
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol
            )
          ANNUAL =
            T.let(
              :ANNUAL,
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol
            )
          WEEKLY =
            T.let(
              :WEEKLY,
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol
            )
          DAILY =
            T.let(
              :DAILY,
              MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::RecurringCredit::RecurrenceFrequency::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class ResellerRoyalty < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::ResellerRoyalty,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig do
          returns(
            MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType::TaggedSymbol
          )
        end
        attr_accessor :reseller_type

        sig do
          returns(T::Array[MetronomeSDK::ContractV2::ResellerRoyalty::Segment])
        end
        attr_accessor :segments

        sig do
          params(
            reseller_type:
              MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType::OrSymbol,
            segments:
              T::Array[
                MetronomeSDK::ContractV2::ResellerRoyalty::Segment::OrHash
              ]
          ).returns(T.attached_class)
        end
        def self.new(reseller_type:, segments:)
        end

        sig do
          override.returns(
            {
              reseller_type:
                MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType::TaggedSymbol,
              segments:
                T::Array[MetronomeSDK::ContractV2::ResellerRoyalty::Segment]
            }
          )
        end
        def to_hash
        end

        module ResellerType
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AWS =
            T.let(
              :AWS,
              MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType::TaggedSymbol
            )
          AWS_PRO_SERVICE =
            T.let(
              :AWS_PRO_SERVICE,
              MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType::TaggedSymbol
            )
          GCP =
            T.let(
              :GCP,
              MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType::TaggedSymbol
            )
          GCP_PRO_SERVICE =
            T.let(
              :GCP_PRO_SERVICE,
              MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::ResellerRoyalty::ResellerType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Segment < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::ResellerRoyalty::Segment,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(Float) }
          attr_accessor :fraction

          sig { returns(String) }
          attr_accessor :netsuite_reseller_id

          sig do
            returns(
              MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType::TaggedSymbol
            )
          end
          attr_accessor :reseller_type

          sig { returns(Time) }
          attr_accessor :starting_at

          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_ids

          sig { params(applicable_product_ids: T::Array[String]).void }
          attr_writer :applicable_product_ids

          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_tags

          sig { params(applicable_product_tags: T::Array[String]).void }
          attr_writer :applicable_product_tags

          sig { returns(T.nilable(String)) }
          attr_reader :aws_account_number

          sig { params(aws_account_number: String).void }
          attr_writer :aws_account_number

          sig { returns(T.nilable(String)) }
          attr_reader :aws_offer_id

          sig { params(aws_offer_id: String).void }
          attr_writer :aws_offer_id

          sig { returns(T.nilable(String)) }
          attr_reader :aws_payer_reference_id

          sig { params(aws_payer_reference_id: String).void }
          attr_writer :aws_payer_reference_id

          sig { returns(T.nilable(Time)) }
          attr_reader :ending_before

          sig { params(ending_before: Time).void }
          attr_writer :ending_before

          sig { returns(T.nilable(String)) }
          attr_reader :gcp_account_id

          sig { params(gcp_account_id: String).void }
          attr_writer :gcp_account_id

          sig { returns(T.nilable(String)) }
          attr_reader :gcp_offer_id

          sig { params(gcp_offer_id: String).void }
          attr_writer :gcp_offer_id

          sig { returns(T.nilable(Float)) }
          attr_reader :reseller_contract_value

          sig { params(reseller_contract_value: Float).void }
          attr_writer :reseller_contract_value

          sig do
            params(
              fraction: Float,
              netsuite_reseller_id: String,
              reseller_type:
                MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType::OrSymbol,
              starting_at: Time,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              aws_account_number: String,
              aws_offer_id: String,
              aws_payer_reference_id: String,
              ending_before: Time,
              gcp_account_id: String,
              gcp_offer_id: String,
              reseller_contract_value: Float
            ).returns(T.attached_class)
          end
          def self.new(
            fraction:,
            netsuite_reseller_id:,
            reseller_type:,
            starting_at:,
            applicable_product_ids: nil,
            applicable_product_tags: nil,
            aws_account_number: nil,
            aws_offer_id: nil,
            aws_payer_reference_id: nil,
            ending_before: nil,
            gcp_account_id: nil,
            gcp_offer_id: nil,
            reseller_contract_value: nil
          )
          end

          sig do
            override.returns(
              {
                fraction: Float,
                netsuite_reseller_id: String,
                reseller_type:
                  MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType::TaggedSymbol,
                starting_at: Time,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                aws_account_number: String,
                aws_offer_id: String,
                aws_payer_reference_id: String,
                ending_before: Time,
                gcp_account_id: String,
                gcp_offer_id: String,
                reseller_contract_value: Float
              }
            )
          end
          def to_hash
          end

          module ResellerType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AWS =
              T.let(
                :AWS,
                MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType::TaggedSymbol
              )
            AWS_PRO_SERVICE =
              T.let(
                :AWS_PRO_SERVICE,
                MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType::TaggedSymbol
              )
            GCP =
              T.let(
                :GCP,
                MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType::TaggedSymbol
              )
            GCP_PRO_SERVICE =
              T.let(
                :GCP_PRO_SERVICE,
                MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::ResellerRoyalty::Segment::ResellerType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end

      class RevenueSystemConfigurationSchedule < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # The date this revenue system configuration became or becomes active.
        sig { returns(Time) }
        attr_accessor :effective_at

        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration
            )
          )
        end
        attr_reader :revenue_system_configuration

        sig do
          params(
            revenue_system_configuration:
              T.nilable(
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::OrHash
              )
          ).void
        end
        attr_writer :revenue_system_configuration

        # The date this revenue system configuration is superseded by the next entry. Null
        # for the last entry in the schedule.
        sig { returns(T.nilable(Time)) }
        attr_reader :effective_until

        sig { params(effective_until: Time).void }
        attr_writer :effective_until

        sig do
          params(
            effective_at: Time,
            revenue_system_configuration:
              T.nilable(
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::OrHash
              ),
            effective_until: Time
          ).returns(T.attached_class)
        end
        def self.new(
          # The date this revenue system configuration became or becomes active.
          effective_at:,
          revenue_system_configuration:,
          # The date this revenue system configuration is superseded by the next entry. Null
          # for the last entry in the schedule.
          effective_until: nil
        )
        end

        sig do
          override.returns(
            {
              effective_at: Time,
              revenue_system_configuration:
                T.nilable(
                  MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration
                ),
              effective_until: Time
            }
          )
        end
        def to_hash
        end

        class RevenueSystemConfiguration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # ID of the revenue system configuration.
          sig { returns(String) }
          attr_accessor :id

          # Configuration for the revenue system. The structure of this object is specific
          # to the provider.
          sig { returns(T::Hash[Symbol, T.anything]) }
          attr_accessor :configuration

          sig { returns(String) }
          attr_accessor :customer_id

          # ID of the delivery method used for this customer configuration.
          sig { returns(String) }
          attr_accessor :delivery_method_id

          # The revenue system provider (e.g. netsuite).
          sig do
            returns(
              MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider::TaggedSymbol
            )
          end
          attr_accessor :provider

          sig { returns(T.nilable(Time)) }
          attr_accessor :archived_at

          # The method to use for delivering data to the revenue system.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
              )
            )
          end
          attr_reader :delivery_method

          sig do
            params(
              delivery_method:
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod::OrSymbol
            ).void
          end
          attr_writer :delivery_method

          # Configuration for the delivery method. The structure of this object is specific
          # to the delivery method.
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_reader :delivery_method_configuration

          sig do
            params(
              delivery_method_configuration: T::Hash[Symbol, T.anything]
            ).void
          end
          attr_writer :delivery_method_configuration

          sig do
            params(
              id: String,
              configuration: T::Hash[Symbol, T.anything],
              customer_id: String,
              delivery_method_id: String,
              provider:
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider::OrSymbol,
              archived_at: T.nilable(Time),
              delivery_method:
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod::OrSymbol,
              delivery_method_configuration: T::Hash[Symbol, T.anything]
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of the revenue system configuration.
            id:,
            # Configuration for the revenue system. The structure of this object is specific
            # to the provider.
            configuration:,
            customer_id:,
            # ID of the delivery method used for this customer configuration.
            delivery_method_id:,
            # The revenue system provider (e.g. netsuite).
            provider:,
            archived_at: nil,
            # The method to use for delivering data to the revenue system.
            delivery_method: nil,
            # Configuration for the delivery method. The structure of this object is specific
            # to the delivery method.
            delivery_method_configuration: nil
          )
          end

          sig do
            override.returns(
              {
                id: String,
                configuration: T::Hash[Symbol, T.anything],
                customer_id: String,
                delivery_method_id: String,
                provider:
                  MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider::TaggedSymbol,
                archived_at: T.nilable(Time),
                delivery_method:
                  MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol,
                delivery_method_configuration: T::Hash[Symbol, T.anything]
              }
            )
          end
          def to_hash
          end

          # The revenue system provider (e.g. netsuite).
          module Provider
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NETSUITE =
              T.let(
                :netsuite,
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::Provider::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The method to use for delivering data to the revenue system.
          module DeliveryMethod
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DIRECT_TO_BILLING_PROVIDER =
              T.let(
                :direct_to_billing_provider,
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
              )
            AWS_SQS =
              T.let(
                :aws_sqs,
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
              )
            AWS_SNS =
              T.let(
                :aws_sns,
                MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::RevenueSystemConfigurationSchedule::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
                ]
              )
            end
            def self.values
            end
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

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              MetronomeSDK::ContractV2::ScheduledChargesOnUsageInvoices
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ALL =
          T.let(
            :ALL,
            MetronomeSDK::ContractV2::ScheduledChargesOnUsageInvoices::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              MetronomeSDK::ContractV2::ScheduledChargesOnUsageInvoices::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class SpendTracker < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::SpendTracker,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # Human-readable identifier, unique per contract.
        sig { returns(String) }
        attr_accessor :alias_

        sig do
          returns(
            T::Array[
              MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier
            ]
          )
        end
        attr_accessor :applicable_spend_specifiers

        sig { returns(String) }
        attr_accessor :credit_type_id

        sig do
          returns(
            MetronomeSDK::ContractV2::SpendTracker::ResetFrequency::TaggedSymbol
          )
        end
        attr_accessor :reset_frequency

        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::SpendTracker::AccumulatedSpend)
          )
        end
        attr_reader :accumulated_spend

        sig do
          params(
            accumulated_spend:
              MetronomeSDK::ContractV2::SpendTracker::AccumulatedSpend::OrHash
          ).void
        end
        attr_writer :accumulated_spend

        sig do
          params(
            alias_: String,
            applicable_spend_specifiers:
              T::Array[
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::OrHash
              ],
            credit_type_id: String,
            reset_frequency:
              MetronomeSDK::ContractV2::SpendTracker::ResetFrequency::OrSymbol,
            accumulated_spend:
              MetronomeSDK::ContractV2::SpendTracker::AccumulatedSpend::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Human-readable identifier, unique per contract.
          alias_:,
          applicable_spend_specifiers:,
          credit_type_id:,
          reset_frequency:,
          accumulated_spend: nil
        )
        end

        sig do
          override.returns(
            {
              alias_: String,
              applicable_spend_specifiers:
                T::Array[
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier
                ],
              credit_type_id: String,
              reset_frequency:
                MetronomeSDK::ContractV2::SpendTracker::ResetFrequency::TaggedSymbol,
              accumulated_spend:
                MetronomeSDK::ContractV2::SpendTracker::AccumulatedSpend
            }
          )
        end
        def to_hash
        end

        class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              T::Array[
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
              ]
            )
          end
          attr_accessor :sources

          sig do
            returns(
              MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType::TaggedSymbol
            )
          end
          attr_accessor :spend_type

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
              )
            )
          end
          attr_reader :discounted

          sig do
            params(
              discounted:
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
            ).void
          end
          attr_writer :discounted

          sig do
            params(
              sources:
                T::Array[
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source::OrSymbol
                ],
              spend_type:
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType::OrSymbol,
              discounted:
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(sources:, spend_type:, discounted: nil)
          end

          sig do
            override.returns(
              {
                sources:
                  T::Array[
                    MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
                  ],
                spend_type:
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType::TaggedSymbol,
                discounted:
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          module Source
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            THRESHOLD_RECHARGE =
              T.let(
                :THRESHOLD_RECHARGE,
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
              )
            MANUAL =
              T.let(
                :MANUAL,
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module SpendType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_PURCHASE =
              T.let(
                :COMMIT_PURCHASE,
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::SpendType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module Discounted
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ANY =
              T.let(
                :ANY,
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
              )
            DISCOUNTED_ONLY =
              T.let(
                :DISCOUNTED_ONLY,
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
              )
            UNDISCOUNTED_ONLY =
              T.let(
                :UNDISCOUNTED_ONLY,
                MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        module ResetFrequency
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::SpendTracker::ResetFrequency
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          BILLING_PERIOD =
            T.let(
              :BILLING_PERIOD,
              MetronomeSDK::ContractV2::SpendTracker::ResetFrequency::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::SpendTracker::ResetFrequency::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class AccumulatedSpend < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::SpendTracker::AccumulatedSpend,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(Float) }
          attr_accessor :amount

          sig { returns(Time) }
          attr_accessor :period_ending_before

          sig { returns(Time) }
          attr_accessor :period_starting_at

          sig do
            params(
              amount: Float,
              period_ending_before: Time,
              period_starting_at: Time
            ).returns(T.attached_class)
          end
          def self.new(amount:, period_ending_before:, period_starting_at:)
          end

          sig do
            override.returns(
              {
                amount: Float,
                period_ending_before: Time,
                period_starting_at: Time
              }
            )
          end
          def to_hash
          end
        end
      end

      class Subscription < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::ContractV2::Subscription,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # Previous, current, and next billing periods for the subscription.
        sig { returns(MetronomeSDK::ContractV2::Subscription::BillingPeriods) }
        attr_reader :billing_periods

        sig do
          params(
            billing_periods:
              MetronomeSDK::ContractV2::Subscription::BillingPeriods::OrHash
          ).void
        end
        attr_writer :billing_periods

        sig do
          returns(
            MetronomeSDK::ContractV2::Subscription::CollectionSchedule::TaggedSymbol
          )
        end
        attr_accessor :collection_schedule

        sig { returns(Time) }
        attr_accessor :created_at

        sig { returns(MetronomeSDK::ContractV2::Subscription::Proration) }
        attr_reader :proration

        sig do
          params(
            proration: MetronomeSDK::ContractV2::Subscription::Proration::OrHash
          ).void
        end
        attr_writer :proration

        # Determines how the subscription's quantity is controlled. Defaults to
        # QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
        # directly on the subscription. `initial_quantity` must be provided with this
        # option. Compatible with recurring commits/credits that use POOLED allocation.
        # **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
        # user_123) to increment and decrement a subscription quantity, rather than
        # directly providing the quantity. You must use a **SEAT_BASED** subscription to
        # use a linked recurring credit with an allocation per seat. `seat_config` must be
        # provided with this option.
        sig do
          returns(
            MetronomeSDK::ContractV2::Subscription::QuantityManagementMode::TaggedSymbol
          )
        end
        attr_accessor :quantity_management_mode

        # List of quantity schedule items for the subscription. Only includes the current
        # quantity and future quantity changes.
        sig do
          returns(
            T::Array[MetronomeSDK::ContractV2::Subscription::QuantitySchedule]
          )
        end
        attr_accessor :quantity_schedule

        sig { returns(Time) }
        attr_accessor :starting_at

        sig do
          returns(MetronomeSDK::ContractV2::Subscription::SubscriptionRate)
        end
        attr_reader :subscription_rate

        sig do
          params(
            subscription_rate:
              MetronomeSDK::ContractV2::Subscription::SubscriptionRate::OrHash
          ).void
        end
        attr_writer :subscription_rate

        sig { returns(T.nilable(String)) }
        attr_reader :id

        sig { params(id: String).void }
        attr_writer :id

        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::Subscription::BillingCycleConfig
            )
          )
        end
        attr_reader :billing_cycle_config

        sig do
          params(
            billing_cycle_config:
              MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::OrHash
          ).void
        end
        attr_writer :billing_cycle_config

        # If provided, the subscription's price will be in terms of this custom pricing
        # unit instead of the fiat currency.
        sig { returns(T.nilable(String)) }
        attr_reader :custom_credit_type_id

        sig { params(custom_credit_type_id: String).void }
        attr_writer :custom_credit_type_id

        # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :custom_fields

        sig { params(custom_fields: T::Hash[Symbol, String]).void }
        attr_writer :custom_fields

        sig { returns(T.nilable(String)) }
        attr_reader :description

        sig { params(description: String).void }
        attr_writer :description

        sig { returns(T.nilable(Time)) }
        attr_reader :ending_before

        sig { params(ending_before: Time).void }
        attr_writer :ending_before

        sig { returns(T.nilable(String)) }
        attr_reader :fiat_credit_type_id

        sig { params(fiat_credit_type_id: String).void }
        attr_writer :fiat_credit_type_id

        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig { returns(T.nilable(Float)) }
        attr_reader :paid_quantity

        sig { params(paid_quantity: Float).void }
        attr_writer :paid_quantity

        sig do
          returns(
            T.nilable(MetronomeSDK::ContractV2::Subscription::PaymentGateConfig)
          )
        end
        attr_reader :payment_gate_config

        sig do
          params(
            payment_gate_config:
              MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::OrHash
          ).void
        end
        attr_writer :payment_gate_config

        # Custom fields from the subscription product referenced by
        # `subscription_rate.product`. These are distinct from the subscription instance's
        # `custom_fields`.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :product_custom_fields

        sig { params(product_custom_fields: T::Hash[Symbol, String]).void }
        attr_writer :product_custom_fields

        sig do
          returns(T.nilable(MetronomeSDK::ContractV2::Subscription::SeatConfig))
        end
        attr_reader :seat_config

        sig do
          params(
            seat_config:
              MetronomeSDK::ContractV2::Subscription::SeatConfig::OrHash
          ).void
        end
        attr_writer :seat_config

        sig do
          returns(
            T.nilable(
              MetronomeSDK::ContractV2::Subscription::Status::TaggedSymbol
            )
          )
        end
        attr_reader :status

        sig do
          params(
            status: MetronomeSDK::ContractV2::Subscription::Status::OrSymbol
          ).void
        end
        attr_writer :status

        sig do
          params(
            billing_periods:
              MetronomeSDK::ContractV2::Subscription::BillingPeriods::OrHash,
            collection_schedule:
              MetronomeSDK::ContractV2::Subscription::CollectionSchedule::OrSymbol,
            created_at: Time,
            proration:
              MetronomeSDK::ContractV2::Subscription::Proration::OrHash,
            quantity_management_mode:
              MetronomeSDK::ContractV2::Subscription::QuantityManagementMode::OrSymbol,
            quantity_schedule:
              T::Array[
                MetronomeSDK::ContractV2::Subscription::QuantitySchedule::OrHash
              ],
            starting_at: Time,
            subscription_rate:
              MetronomeSDK::ContractV2::Subscription::SubscriptionRate::OrHash,
            id: String,
            billing_cycle_config:
              MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::OrHash,
            custom_credit_type_id: String,
            custom_fields: T::Hash[Symbol, String],
            description: String,
            ending_before: Time,
            fiat_credit_type_id: String,
            name: String,
            paid_quantity: Float,
            payment_gate_config:
              MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::OrHash,
            product_custom_fields: T::Hash[Symbol, String],
            seat_config:
              MetronomeSDK::ContractV2::Subscription::SeatConfig::OrHash,
            status: MetronomeSDK::ContractV2::Subscription::Status::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Previous, current, and next billing periods for the subscription.
          billing_periods:,
          collection_schedule:,
          created_at:,
          proration:,
          # Determines how the subscription's quantity is controlled. Defaults to
          # QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
          # directly on the subscription. `initial_quantity` must be provided with this
          # option. Compatible with recurring commits/credits that use POOLED allocation.
          # **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
          # user_123) to increment and decrement a subscription quantity, rather than
          # directly providing the quantity. You must use a **SEAT_BASED** subscription to
          # use a linked recurring credit with an allocation per seat. `seat_config` must be
          # provided with this option.
          quantity_management_mode:,
          # List of quantity schedule items for the subscription. Only includes the current
          # quantity and future quantity changes.
          quantity_schedule:,
          starting_at:,
          subscription_rate:,
          id: nil,
          billing_cycle_config: nil,
          # If provided, the subscription's price will be in terms of this custom pricing
          # unit instead of the fiat currency.
          custom_credit_type_id: nil,
          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          custom_fields: nil,
          description: nil,
          ending_before: nil,
          fiat_credit_type_id: nil,
          name: nil,
          paid_quantity: nil,
          payment_gate_config: nil,
          # Custom fields from the subscription product referenced by
          # `subscription_rate.product`. These are distinct from the subscription instance's
          # `custom_fields`.
          product_custom_fields: nil,
          seat_config: nil,
          status: nil
        )
        end

        sig do
          override.returns(
            {
              billing_periods:
                MetronomeSDK::ContractV2::Subscription::BillingPeriods,
              collection_schedule:
                MetronomeSDK::ContractV2::Subscription::CollectionSchedule::TaggedSymbol,
              created_at: Time,
              proration: MetronomeSDK::ContractV2::Subscription::Proration,
              quantity_management_mode:
                MetronomeSDK::ContractV2::Subscription::QuantityManagementMode::TaggedSymbol,
              quantity_schedule:
                T::Array[
                  MetronomeSDK::ContractV2::Subscription::QuantitySchedule
                ],
              starting_at: Time,
              subscription_rate:
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate,
              id: String,
              billing_cycle_config:
                MetronomeSDK::ContractV2::Subscription::BillingCycleConfig,
              custom_credit_type_id: String,
              custom_fields: T::Hash[Symbol, String],
              description: String,
              ending_before: Time,
              fiat_credit_type_id: String,
              name: String,
              paid_quantity: Float,
              payment_gate_config:
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig,
              product_custom_fields: T::Hash[Symbol, String],
              seat_config: MetronomeSDK::ContractV2::Subscription::SeatConfig,
              status:
                MetronomeSDK::ContractV2::Subscription::Status::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        class BillingPeriods < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Subscription::BillingPeriods,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Current
              )
            )
          end
          attr_reader :current

          sig do
            params(
              current:
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Current::OrHash
            ).void
          end
          attr_writer :current

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Next
              )
            )
          end
          attr_reader :next_

          sig do
            params(
              next_:
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Next::OrHash
            ).void
          end
          attr_writer :next_

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Previous
              )
            )
          end
          attr_reader :previous

          sig do
            params(
              previous:
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Previous::OrHash
            ).void
          end
          attr_writer :previous

          # Previous, current, and next billing periods for the subscription.
          sig do
            params(
              current:
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Current::OrHash,
              next_:
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Next::OrHash,
              previous:
                MetronomeSDK::ContractV2::Subscription::BillingPeriods::Previous::OrHash
            ).returns(T.attached_class)
          end
          def self.new(current: nil, next_: nil, previous: nil)
          end

          sig do
            override.returns(
              {
                current:
                  MetronomeSDK::ContractV2::Subscription::BillingPeriods::Current,
                next_:
                  MetronomeSDK::ContractV2::Subscription::BillingPeriods::Next,
                previous:
                  MetronomeSDK::ContractV2::Subscription::BillingPeriods::Previous
              }
            )
          end
          def to_hash
          end

          class Current < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Subscription::BillingPeriods::Current,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Time) }
            attr_accessor :ending_before

            sig { returns(Time) }
            attr_accessor :starting_at

            sig do
              params(ending_before: Time, starting_at: Time).returns(
                T.attached_class
              )
            end
            def self.new(ending_before:, starting_at:)
            end

            sig { override.returns({ ending_before: Time, starting_at: Time }) }
            def to_hash
            end
          end

          class Next < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Subscription::BillingPeriods::Next,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Time) }
            attr_accessor :ending_before

            sig { returns(Time) }
            attr_accessor :starting_at

            sig do
              params(ending_before: Time, starting_at: Time).returns(
                T.attached_class
              )
            end
            def self.new(ending_before:, starting_at:)
            end

            sig { override.returns({ ending_before: Time, starting_at: Time }) }
            def to_hash
            end
          end

          class Previous < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Subscription::BillingPeriods::Previous,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Time) }
            attr_accessor :ending_before

            sig { returns(Time) }
            attr_accessor :starting_at

            sig do
              params(ending_before: Time, starting_at: Time).returns(
                T.attached_class
              )
            end
            def self.new(ending_before:, starting_at:)
            end

            sig { override.returns({ ending_before: Time, starting_at: Time }) }
            def to_hash
            end
          end
        end

        module CollectionSchedule
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::Subscription::CollectionSchedule
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ADVANCE =
            T.let(
              :ADVANCE,
              MetronomeSDK::ContractV2::Subscription::CollectionSchedule::TaggedSymbol
            )
          ARREARS =
            T.let(
              :ARREARS,
              MetronomeSDK::ContractV2::Subscription::CollectionSchedule::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::Subscription::CollectionSchedule::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Proration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Subscription::Proration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::ContractV2::Subscription::Proration::InvoiceBehavior::TaggedSymbol
            )
          end
          attr_accessor :invoice_behavior

          sig { returns(T::Boolean) }
          attr_accessor :is_prorated

          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::Subscription::Proration::Rounding
              )
            )
          end
          attr_reader :rounding

          sig do
            params(
              rounding:
                MetronomeSDK::ContractV2::Subscription::Proration::Rounding::OrHash
            ).void
          end
          attr_writer :rounding

          sig do
            params(
              invoice_behavior:
                MetronomeSDK::ContractV2::Subscription::Proration::InvoiceBehavior::OrSymbol,
              is_prorated: T::Boolean,
              rounding:
                MetronomeSDK::ContractV2::Subscription::Proration::Rounding::OrHash
            ).returns(T.attached_class)
          end
          def self.new(invoice_behavior:, is_prorated:, rounding: nil)
          end

          sig do
            override.returns(
              {
                invoice_behavior:
                  MetronomeSDK::ContractV2::Subscription::Proration::InvoiceBehavior::TaggedSymbol,
                is_prorated: T::Boolean,
                rounding:
                  MetronomeSDK::ContractV2::Subscription::Proration::Rounding
              }
            )
          end
          def to_hash
          end

          module InvoiceBehavior
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::Subscription::Proration::InvoiceBehavior
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            BILL_IMMEDIATELY =
              T.let(
                :BILL_IMMEDIATELY,
                MetronomeSDK::ContractV2::Subscription::Proration::InvoiceBehavior::TaggedSymbol
              )
            BILL_ON_NEXT_COLLECTION_DATE =
              T.let(
                :BILL_ON_NEXT_COLLECTION_DATE,
                MetronomeSDK::ContractV2::Subscription::Proration::InvoiceBehavior::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::Subscription::Proration::InvoiceBehavior::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Rounding < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Subscription::Proration::Rounding,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Number of decimal places to round to. Applied directly to the stored monetary
            # representation. Negative values round to powers of 10 (e.g., -2 rounds to
            # nearest 100 in the stored unit).
            sig { returns(Float) }
            attr_accessor :decimal_places

            sig do
              returns(
                MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
              )
            end
            attr_accessor :rounding_method

            sig do
              params(
                decimal_places: Float,
                rounding_method:
                  MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Number of decimal places to round to. Applied directly to the stored monetary
              # representation. Negative values round to powers of 10 (e.g., -2 rounds to
              # nearest 100 in the stored unit).
              decimal_places:,
              rounding_method:
            )
            end

            sig do
              override.returns(
                {
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module RoundingMethod
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              HALF_UP =
                T.let(
                  :HALF_UP,
                  MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                )
              FLOOR =
                T.let(
                  :FLOOR,
                  MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                )
              CEILING =
                T.let(
                  :CEILING,
                  MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::ContractV2::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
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
        module QuantityManagementMode
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::ContractV2::Subscription::QuantityManagementMode
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SEAT_BASED =
            T.let(
              :SEAT_BASED,
              MetronomeSDK::ContractV2::Subscription::QuantityManagementMode::TaggedSymbol
            )
          QUANTITY_ONLY =
            T.let(
              :QUANTITY_ONLY,
              MetronomeSDK::ContractV2::Subscription::QuantityManagementMode::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::Subscription::QuantityManagementMode::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class QuantitySchedule < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Subscription::QuantitySchedule,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(Float) }
          attr_accessor :quantity

          sig { returns(Time) }
          attr_accessor :starting_at

          sig { returns(T.nilable(Time)) }
          attr_reader :ending_before

          sig { params(ending_before: Time).void }
          attr_writer :ending_before

          sig do
            params(
              quantity: Float,
              starting_at: Time,
              ending_before: Time
            ).returns(T.attached_class)
          end
          def self.new(quantity:, starting_at:, ending_before: nil)
          end

          sig do
            override.returns(
              { quantity: Float, starting_at: Time, ending_before: Time }
            )
          end
          def to_hash
          end
        end

        class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
            )
          end
          attr_accessor :billing_frequency

          sig do
            returns(
              MetronomeSDK::ContractV2::Subscription::SubscriptionRate::Product
            )
          end
          attr_reader :product

          sig do
            params(
              product:
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate::Product::OrHash
            ).void
          end
          attr_writer :product

          sig do
            params(
              billing_frequency:
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::OrSymbol,
              product:
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate::Product::OrHash
            ).returns(T.attached_class)
          end
          def self.new(billing_frequency:, product:)
          end

          sig do
            override.returns(
              {
                billing_frequency:
                  MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol,
                product:
                  MetronomeSDK::ContractV2::Subscription::SubscriptionRate::Product
              }
            )
          end
          def to_hash
          end

          module BillingFrequency
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MONTHLY =
              T.let(
                :MONTHLY,
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
              )
            QUARTERLY =
              T.let(
                :QUARTERLY,
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
              )
            SEMI_ANNUAL =
              T.let(
                :SEMI_ANNUAL,
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
              )
            ANNUAL =
              T.let(
                :ANNUAL,
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
              )
            WEEKLY =
              T.let(
                :WEEKLY,
                MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Product < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::ContractV2::Subscription::SubscriptionRate::Product,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(String) }
            attr_accessor :name

            sig { params(id: String, name: String).returns(T.attached_class) }
            def self.new(id:, name:)
            end

            sig { override.returns({ id: String, name: String }) }
            def to_hash
            end
          end
        end

        class BillingCycleConfig < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Subscription::BillingCycleConfig,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # The date this subscription's billing cycle is anchored to.
          sig { returns(Time) }
          attr_accessor :anchor_date

          # Controls whether this subscription consolidates onto usage invoices or gets its
          # own scheduled invoice.
          sig do
            returns(
              MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
            )
          end
          attr_accessor :invoice_placement

          sig do
            params(
              anchor_date: Time,
              invoice_placement:
                MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The date this subscription's billing cycle is anchored to.
            anchor_date:,
            # Controls whether this subscription consolidates onto usage invoices or gets its
            # own scheduled invoice.
            invoice_placement:
          )
          end

          sig do
            override.returns(
              {
                anchor_date: Time,
                invoice_placement:
                  MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Controls whether this subscription consolidates onto usage invoices or gets its
          # own scheduled invoice.
          module InvoicePlacement
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ON_SCHEDULED_INVOICE =
              T.let(
                :ON_SCHEDULED_INVOICE,
                MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
              )
            ON_USAGE_INVOICE =
              T.let(
                :ON_USAGE_INVOICE,
                MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Successful Stripe payment gates access to the subscription.
          sig do
            returns(
              MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
            )
          end
          attr_accessor :payment_gate_type

          # Determines whether Stripe calculates tax for the payment-gated subscription.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
              )
            )
          end
          attr_reader :tax_type

          sig do
            params(
              tax_type:
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType::OrSymbol
            ).void
          end
          attr_writer :tax_type

          sig do
            params(
              payment_gate_type:
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::PaymentGateType::OrSymbol,
              tax_type:
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Successful Stripe payment gates access to the subscription.
            payment_gate_type:,
            # Determines whether Stripe calculates tax for the payment-gated subscription.
            tax_type: nil
          )
          end

          sig do
            override.returns(
              {
                payment_gate_type:
                  MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol,
                tax_type:
                  MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Successful Stripe payment gates access to the subscription.
          module PaymentGateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::PaymentGateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            STRIPE =
              T.let(
                :STRIPE,
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Determines whether Stripe calculates tax for the payment-gated subscription.
          module TaxType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NONE =
              T.let(
                :NONE,
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
              )
            STRIPE =
              T.let(
                :STRIPE,
                MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::ContractV2::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class SeatConfig < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::ContractV2::Subscription::SeatConfig,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # The property name, sent on usage events, that identifies the seat ID associated
          # with the usage event. For example, the property name might be seat_id or
          # user_id. The property must be set as a group key on billable metrics and a
          # presentation/pricing group key on contract products. This allows linked
          # recurring credits with an allocation per seat to be consumed by only one seat's
          # usage.
          sig { returns(String) }
          attr_accessor :seat_group_key

          sig { params(seat_group_key: String).returns(T.attached_class) }
          def self.new(
            # The property name, sent on usage events, that identifies the seat ID associated
            # with the usage event. For example, the property name might be seat_id or
            # user_id. The property must be set as a group key on billable metrics and a
            # presentation/pricing group key on contract products. This allows linked
            # recurring credits with an allocation per seat to be consumed by only one seat's
            # usage.
            seat_group_key:
          )
          end

          sig { override.returns({ seat_group_key: String }) }
          def to_hash
          end
        end

        module Status
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, MetronomeSDK::ContractV2::Subscription::Status)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          NOT_STARTED =
            T.let(
              :NOT_STARTED,
              MetronomeSDK::ContractV2::Subscription::Status::TaggedSymbol
            )
          INCOMPLETE =
            T.let(
              :INCOMPLETE,
              MetronomeSDK::ContractV2::Subscription::Status::TaggedSymbol
            )
          ACTIVE =
            T.let(
              :ACTIVE,
              MetronomeSDK::ContractV2::Subscription::Status::TaggedSymbol
            )
          UNPAID =
            T.let(
              :UNPAID,
              MetronomeSDK::ContractV2::Subscription::Status::TaggedSymbol
            )
          ENDED =
            T.let(
              :ENDED,
              MetronomeSDK::ContractV2::Subscription::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::ContractV2::Subscription::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
