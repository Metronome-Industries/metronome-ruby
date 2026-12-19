# frozen_string_literal: true

module MetronomeSDK
  module Models
    module V2
      # @see MetronomeSDK::Resources::V2::Contracts#edit
      class ContractEditParams < MetronomeSDK::Internal::Type::BaseModel
        extend MetronomeSDK::Internal::Type::RequestParameters::Converter
        include MetronomeSDK::Internal::Type::RequestParameters

        # @!attribute contract_id
        #   ID of the contract being edited
        #
        #   @return [String]
        required :contract_id, String

        # @!attribute customer_id
        #   ID of the customer whose contract is being edited
        #
        #   @return [String]
        required :customer_id, String

        # @!attribute add_billing_provider_configuration_update
        #   Update the billing provider configuration on the contract.
        #
        #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate, nil]
        optional :add_billing_provider_configuration_update,
                 -> { MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate }

        # @!attribute add_commits
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCommit>, nil]
        optional :add_commits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddCommit] }

        # @!attribute add_credits
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCredit>, nil]
        optional :add_credits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddCredit] }

        # @!attribute add_discounts
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddDiscount>, nil]
        optional :add_discounts,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddDiscount] }

        # @!attribute add_overrides
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddOverride>, nil]
        optional :add_overrides,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddOverride] }

        # @!attribute add_prepaid_balance_threshold_configuration
        #
        #   @return [MetronomeSDK::Models::PrepaidBalanceThresholdConfigurationV2, nil]
        optional :add_prepaid_balance_threshold_configuration,
                 -> { MetronomeSDK::PrepaidBalanceThresholdConfigurationV2 }

        # @!attribute add_professional_services
        #   This field's availability is dependent on your client's configuration.
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddProfessionalService>, nil]
        optional :add_professional_services,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddProfessionalService] }

        # @!attribute add_recurring_commits
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit>, nil]
        optional :add_recurring_commits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddRecurringCommit] }

        # @!attribute add_recurring_credits
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit>, nil]
        optional :add_recurring_credits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddRecurringCredit] }

        # @!attribute add_reseller_royalties
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty>, nil]
        optional :add_reseller_royalties,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty] }

        # @!attribute add_revenue_system_configuration_update
        #   Update the revenue system configuration on the contract. Currently only supports
        #   adding a revenue system configuration to a contract that does not already have
        #   one.
        #
        #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate, nil]
        optional :add_revenue_system_configuration_update,
                 -> { MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate }

        # @!attribute add_scheduled_charges
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge>, nil]
        optional :add_scheduled_charges,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddScheduledCharge] }

        # @!attribute add_spend_threshold_configuration
        #
        #   @return [MetronomeSDK::Models::SpendThresholdConfigurationV2, nil]
        optional :add_spend_threshold_configuration, -> { MetronomeSDK::SpendThresholdConfigurationV2 }

        # @!attribute add_spend_trackers
        #   Spend trackers to add to this contract. Aliases must be unique within a
        #   contract.
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker>, nil]
        optional :add_spend_trackers,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddSpendTracker] }

        # @!attribute add_subscriptions
        #   Optional list of
        #   [subscriptions](https://docs.metronome.com/manage-product-access/create-subscription/)
        #   to add to the contract.
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddSubscription>, nil]
        optional :add_subscriptions,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddSubscription] }

        # @!attribute allow_contract_ending_before_finalized_invoice
        #   If true, allows setting the contract end date earlier than the end_timestamp of
        #   existing finalized invoices. Finalized invoices will be unchanged; if you want
        #   to incorporate the new end date, you can void and regenerate finalized usage
        #   invoices. Defaults to true.
        #
        #   @return [Boolean, nil]
        optional :allow_contract_ending_before_finalized_invoice, MetronomeSDK::Internal::Type::Boolean

        # @!attribute allow_subhour_alignment
        #   If true, `update_contract_end_date` may fall off an hour boundary (e.g. 1:30
        #   instead of 1:00). Defaults to false, which requires it to be on an hour
        #   boundary.
        #
        #   @return [Boolean, nil]
        optional :allow_subhour_alignment, MetronomeSDK::Internal::Type::Boolean

        # @!attribute archive_commits
        #   IDs of commits to archive
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::ArchiveCommit>, nil]
        optional :archive_commits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::ArchiveCommit] }

        # @!attribute archive_credits
        #   IDs of credits to archive
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::ArchiveCredit>, nil]
        optional :archive_credits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::ArchiveCredit] }

        # @!attribute archive_scheduled_charges
        #   IDs of scheduled charges to archive
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::ArchiveScheduledCharge>, nil]
        optional :archive_scheduled_charges,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::ArchiveScheduledCharge] }

        # @!attribute archive_spend_trackers
        #   Aliases of spend trackers to archive.
        #
        #   @return [Array<String>, nil]
        optional :archive_spend_trackers, MetronomeSDK::Internal::Type::ArrayOf[String]

        # @!attribute remove_overrides
        #   IDs of overrides to remove
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::RemoveOverride>, nil]
        optional :remove_overrides,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::RemoveOverride] }

        # @!attribute uniqueness_key
        #   Optional uniqueness key to prevent duplicate contract edits.
        #
        #   @return [String, nil]
        optional :uniqueness_key, String

        # @!attribute update_commits
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit>, nil]
        optional :update_commits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCommit] }

        # @!attribute update_contract_end_date
        #   RFC 3339 timestamp indicating when the contract will end (exclusive).
        #
        #   @return [Time, nil]
        optional :update_contract_end_date, Time, nil?: true

        # @!attribute update_contract_name
        #   Value to update the contract name to. If not provided, the contract name will
        #   remain unchanged.
        #
        #   @return [String, nil]
        optional :update_contract_name, String, nil?: true

        # @!attribute update_credits
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit>, nil]
        optional :update_credits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCredit] }

        # @!attribute update_net_payment_terms_days
        #   Number of days after issuance of invoice after which the invoice is due (e.g.
        #   Net 30).
        #
        #   @return [Float, nil]
        optional :update_net_payment_terms_days, Float, nil?: true

        # @!attribute update_prepaid_balance_threshold_configuration
        #
        #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration, nil]
        optional :update_prepaid_balance_threshold_configuration,
                 -> { MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration }

        # @!attribute update_recurring_commits
        #   Edits to these recurring commits will only affect commits whose access schedules
        #   has not started. Expired commits, and commits with an active access schedule
        #   will remain unchanged.
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit>, nil]
        optional :update_recurring_commits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit] }

        # @!attribute update_recurring_credits
        #   Edits to these recurring credits will only affect credits whose access schedules
        #   has not started. Expired credits, and credits with an active access schedule
        #   will remain unchanged.
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit>, nil]
        optional :update_recurring_credits,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit] }

        # @!attribute update_scheduled_charges
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge>, nil]
        optional :update_scheduled_charges,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge] }

        # @!attribute update_spend_threshold_configuration
        #
        #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration, nil]
        optional :update_spend_threshold_configuration,
                 -> { MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration }

        # @!attribute update_subscriptions
        #   Optional list of subscriptions to update.
        #
        #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription>, nil]
        optional :update_subscriptions,
                 -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateSubscription] }

        # @!method initialize(contract_id:, customer_id:, add_billing_provider_configuration_update: nil, add_commits: nil, add_credits: nil, add_discounts: nil, add_overrides: nil, add_prepaid_balance_threshold_configuration: nil, add_professional_services: nil, add_recurring_commits: nil, add_recurring_credits: nil, add_reseller_royalties: nil, add_revenue_system_configuration_update: nil, add_scheduled_charges: nil, add_spend_threshold_configuration: nil, add_spend_trackers: nil, add_subscriptions: nil, allow_contract_ending_before_finalized_invoice: nil, allow_subhour_alignment: nil, archive_commits: nil, archive_credits: nil, archive_scheduled_charges: nil, archive_spend_trackers: nil, remove_overrides: nil, uniqueness_key: nil, update_commits: nil, update_contract_end_date: nil, update_contract_name: nil, update_credits: nil, update_net_payment_terms_days: nil, update_prepaid_balance_threshold_configuration: nil, update_recurring_commits: nil, update_recurring_credits: nil, update_scheduled_charges: nil, update_spend_threshold_configuration: nil, update_subscriptions: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::V2::ContractEditParams} for more details.
        #
        #   @param contract_id [String] ID of the contract being edited
        #
        #   @param customer_id [String] ID of the customer whose contract is being edited
        #
        #   @param add_billing_provider_configuration_update [MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate] Update the billing provider configuration on the contract.
        #
        #   @param add_commits [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCommit>]
        #
        #   @param add_credits [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCredit>]
        #
        #   @param add_discounts [Array<MetronomeSDK::Models::V2::ContractEditParams::AddDiscount>]
        #
        #   @param add_overrides [Array<MetronomeSDK::Models::V2::ContractEditParams::AddOverride>]
        #
        #   @param add_prepaid_balance_threshold_configuration [MetronomeSDK::Models::PrepaidBalanceThresholdConfigurationV2]
        #
        #   @param add_professional_services [Array<MetronomeSDK::Models::V2::ContractEditParams::AddProfessionalService>] This field's availability is dependent on your client's configuration.
        #
        #   @param add_recurring_commits [Array<MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit>]
        #
        #   @param add_recurring_credits [Array<MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit>]
        #
        #   @param add_reseller_royalties [Array<MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty>]
        #
        #   @param add_revenue_system_configuration_update [MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate] Update the revenue system configuration on the contract. Currently only supports
        #
        #   @param add_scheduled_charges [Array<MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge>]
        #
        #   @param add_spend_threshold_configuration [MetronomeSDK::Models::SpendThresholdConfigurationV2]
        #
        #   @param add_spend_trackers [Array<MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker>] Spend trackers to add to this contract. Aliases must be unique within a contract
        #
        #   @param add_subscriptions [Array<MetronomeSDK::Models::V2::ContractEditParams::AddSubscription>] Optional list of [subscriptions](https://docs.metronome.com/manage-product-acces
        #
        #   @param allow_contract_ending_before_finalized_invoice [Boolean] If true, allows setting the contract end date earlier than the end_timestamp of
        #
        #   @param allow_subhour_alignment [Boolean] If true, `update_contract_end_date` may fall off an hour boundary (e.g. 1:30 ins
        #
        #   @param archive_commits [Array<MetronomeSDK::Models::V2::ContractEditParams::ArchiveCommit>] IDs of commits to archive
        #
        #   @param archive_credits [Array<MetronomeSDK::Models::V2::ContractEditParams::ArchiveCredit>] IDs of credits to archive
        #
        #   @param archive_scheduled_charges [Array<MetronomeSDK::Models::V2::ContractEditParams::ArchiveScheduledCharge>] IDs of scheduled charges to archive
        #
        #   @param archive_spend_trackers [Array<String>] Aliases of spend trackers to archive.
        #
        #   @param remove_overrides [Array<MetronomeSDK::Models::V2::ContractEditParams::RemoveOverride>] IDs of overrides to remove
        #
        #   @param uniqueness_key [String] Optional uniqueness key to prevent duplicate contract edits.
        #
        #   @param update_commits [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit>]
        #
        #   @param update_contract_end_date [Time, nil] RFC 3339 timestamp indicating when the contract will end (exclusive).
        #
        #   @param update_contract_name [String, nil] Value to update the contract name to. If not provided, the contract name will re
        #
        #   @param update_credits [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit>]
        #
        #   @param update_net_payment_terms_days [Float, nil] Number of days after issuance of invoice after which the invoice is due (e.g. Ne
        #
        #   @param update_prepaid_balance_threshold_configuration [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration]
        #
        #   @param update_recurring_commits [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit>] Edits to these recurring commits will only affect commits whose access schedules
        #
        #   @param update_recurring_credits [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit>] Edits to these recurring credits will only affect credits whose access schedules
        #
        #   @param update_scheduled_charges [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge>]
        #
        #   @param update_spend_threshold_configuration [MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration]
        #
        #   @param update_subscriptions [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription>] Optional list of subscriptions to update.
        #
        #   @param request_options [MetronomeSDK::RequestOptions, Hash{Symbol=>Object}]

        class AddBillingProviderConfigurationUpdate < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute billing_provider_configuration
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration]
          required :billing_provider_configuration,
                   -> { MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration }

          # @!attribute schedule
          #   Indicates when the billing provider will be active on the contract. Any charges
          #   accrued during the schedule will be billed to the indicated billing provider.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule]
          required :schedule,
                   -> { MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule }

          # @!method initialize(billing_provider_configuration:, schedule:)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate}
          #   for more details.
          #
          #   Update the billing provider configuration on the contract.
          #
          #   @param billing_provider_configuration [MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration]
          #
          #   @param schedule [MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule] Indicates when the billing provider will be active on the contract. Any charges

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate#billing_provider_configuration
          class BillingProviderConfiguration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute billing_provider
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider, nil]
            optional :billing_provider,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider }

            # @!attribute billing_provider_configuration_id
            #
            #   @return [String, nil]
            optional :billing_provider_configuration_id, String, nil?: true

            # @!attribute delivery_method
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod, nil]
            optional :delivery_method,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod }

            # @!method initialize(billing_provider: nil, billing_provider_configuration_id: nil, delivery_method: nil)
            #   @param billing_provider [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider]
            #   @param billing_provider_configuration_id [String, nil]
            #   @param delivery_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod]

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration#billing_provider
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

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration#delivery_method
            module DeliveryMethod
              extend MetronomeSDK::Internal::Type::Enum

              DIRECT_TO_BILLING_PROVIDER = :direct_to_billing_provider
              AWS_SQS = :aws_sqs
              AWS_SNS = :aws_sns

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate#schedule
          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute effective_at
            #   When the billing provider update will take effect.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt]
            required :effective_at,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt }

            # @!method initialize(effective_at:)
            #   Indicates when the billing provider will be active on the contract. Any charges
            #   accrued during the schedule will be billed to the indicated billing provider.
            #
            #   @param effective_at [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt] When the billing provider update will take effect.

            # When the billing provider update will take effect.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule#effective_at
            module EffectiveAt
              extend MetronomeSDK::Internal::Type::Enum

              START_OF_CURRENT_PERIOD = :START_OF_CURRENT_PERIOD
              START_OF_NEXT_PERIOD = :START_OF_NEXT_PERIOD
              TODAY = :TODAY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class AddCommit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute type
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::Type]
          required :type, enum: -> { MetronomeSDK::V2::ContractEditParams::AddCommit::Type }

          # @!attribute access_schedule
          #   Required: Schedule for distributing the commit to the customer. For "POSTPAID"
          #   commits only one schedule item is allowed. Spend access must match the invoice
          #   total; quantity access specifies the committed quantity units.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::AccessSchedule, nil]
          optional :access_schedule, -> { MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule }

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
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule, nil]
          optional :invoice_schedule, -> { MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule }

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

          # @!attribute payment_gate_config
          #   optionally payment gate this commit
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig, nil]
          optional :payment_gate_config, -> { MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig }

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
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditParams::AddCommit::RateType }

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
          #   Instead, to target usage by product or product tag, pass those values in the
          #   body of `specifiers`.
          #
          #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
          optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

          # @!attribute spend_tracker_attributes
          #   Optional attributes for spend tracker integration. Immutable after creation.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::SpendTrackerAttributes, nil]
          optional :spend_tracker_attributes,
                   -> { MetronomeSDK::V2::ContractEditParams::AddCommit::SpendTrackerAttributes }

          # @!attribute temporary_id
          #   A temporary ID for the commit that can be used to reference the commit for
          #   commit specific overrides.
          #
          #   @return [String, nil]
          optional :temporary_id, String

          # @!method initialize(product_id:, type:, access_schedule: nil, amount: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, invoice_schedule: nil, name: nil, netsuite_sales_order_id: nil, payment_gate_config: nil, priority: nil, rate_type: nil, rollover_fraction: nil, specifiers: nil, spend_tracker_attributes: nil, temporary_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit} for more details.
          #
          #   @param product_id [String]
          #
          #   @param type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::Type]
          #
          #   @param access_schedule [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::AccessSchedule] Required: Schedule for distributing the commit to the customer. For "POSTPAID" c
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
          #   @param invoice_schedule [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule] Required for "POSTPAID" commits: one true-up invoice date at or after access end
          #
          #   @param name [String] displayed on invoices
          #
          #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
          #
          #   @param payment_gate_config [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig] optionally payment gate this commit
          #
          #   @param priority [Float] If multiple commits are applicable, the one with the lower priority will apply f
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::RateType]
          #
          #   @param rollover_fraction [Float] Fraction of unused segments that will be rolled over. Must be between 0 and 1.
          #
          #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
          #
          #   @param spend_tracker_attributes [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::SpendTrackerAttributes] Optional attributes for spend tracker integration. Immutable after creation.
          #
          #   @param temporary_id [String] A temporary ID for the commit that can be used to reference the commit for commi

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit#type
          module Type
            extend MetronomeSDK::Internal::Type::Enum

            PREPAID = :PREPAID
            POSTPAID = :POSTPAID

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit#access_schedule
          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCommit::AccessSchedule::ScheduleItem>]
            required :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::ScheduleItem] }

            # @!attribute access_type
            #   Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            #   usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            #   omitted.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType, nil]
            optional :access_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType }

            # @!attribute credit_type_id
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!method initialize(schedule_items:, access_type: nil, credit_type_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit::AccessSchedule} for
            #   more details.
            #
            #   Required: Schedule for distributing the commit to the customer. For "POSTPAID"
            #   commits only one schedule item is allowed. Spend access must match the invoice
            #   total; quantity access specifies the committed quantity units.
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCommit::AccessSchedule::ScheduleItem>]
            #
            #   @param access_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType] Determines how the balance is drawn down. `SPEND` deducts the dollar cost of usa
            #
            #   @param credit_type_id [String]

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
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::AccessSchedule#access_type
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              SPEND = :SPEND
              QUANTITY = :QUANTITY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit#invoice_schedule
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
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule, nil]
            optional :recurring_schedule,
                     -> { MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule }

            # @!attribute schedule_items
            #   Either provide amount or provide both unit_price and quantity.
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem>, nil]
            optional :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem] }

            # @!method initialize(credit_type_id: nil, do_not_invoice: nil, quantity_to_fiat_conversion_rate: nil, recurring_schedule: nil, schedule_items: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule} for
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
            #   @param quantity_to_fiat_conversion_rate [Float] Positive conversion rate from unused quantity units to the invoice currency. Req
            #
            #   @param recurring_schedule [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule] Enter the unit price and quantity for the charge or instead only send the amount
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem>] Either provide amount or provide both unit_price and quantity.

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule#recurring_schedule
            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount_distribution
              #
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution]
              required :amount_distribution,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution }

              # @!attribute ending_before
              #   RFC 3339 timestamp (exclusive).
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency]
              required :frequency,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency }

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
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule}
              #   for more details.
              #
              #   Enter the unit price and quantity for the charge or instead only send the
              #   amount. If amount is sent, the unit price is assumed to be the amount and
              #   quantity is inferred to be 1.
              #
              #   @param amount_distribution [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution]
              #
              #   @param ending_before [Time] RFC 3339 timestamp (exclusive).
              #
              #   @param frequency [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency]
              #
              #   @param starting_at [Time] RFC 3339 timestamp (inclusive).
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule#amount_distribution
              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                DIVIDED = :DIVIDED
                DIVIDED_ROUNDED = :DIVIDED_ROUNDED
                EACH = :EACH

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule#frequency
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
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem}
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

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit#payment_gate_config
          class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute payment_gate_type
            #   Gate access to the commit balance based on successful collection of payment.
            #   Select STRIPE for Metronome to facilitate payment via Stripe. Select EXTERNAL to
            #   facilitate payment using your own payment integration. Select NONE if you do not
            #   wish to payment gate the commit balance.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType]
            required :payment_gate_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType }

            # @!attribute precalculated_tax_config
            #   Only applicable if using PRECALCULATED as your tax type.
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig, nil]
            optional :precalculated_tax_config,
                     -> { MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig }

            # @!attribute stripe_config
            #   Only applicable if using STRIPE as your payment gateway type.
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig, nil]
            optional :stripe_config,
                     -> { MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig }

            # @!attribute tax_type
            #   Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            #   not wish Metronome to calculate tax on your behalf. Leaving this field blank
            #   will default to NONE.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType, nil]
            optional :tax_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType }

            # @!method initialize(payment_gate_type:, precalculated_tax_config: nil, stripe_config: nil, tax_type: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig} for
            #   more details.
            #
            #   optionally payment gate this commit
            #
            #   @param payment_gate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType] Gate access to the commit balance based on successful collection of payment. Sel
            #
            #   @param precalculated_tax_config [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig] Only applicable if using PRECALCULATED as your tax type.
            #
            #   @param stripe_config [MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig] Only applicable if using STRIPE as your payment gateway type.
            #
            #   @param tax_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType] Stripe tax is only supported for Stripe payment gateway. Select NONE if you do n

            # Gate access to the commit balance based on successful collection of payment.
            # Select STRIPE for Metronome to facilitate payment via Stripe. Select EXTERNAL to
            # facilitate payment using your own payment integration. Select NONE if you do not
            # wish to payment gate the commit balance.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig#payment_gate_type
            module PaymentGateType
              extend MetronomeSDK::Internal::Type::Enum

              NONE = :NONE
              STRIPE = :STRIPE
              EXTERNAL = :EXTERNAL

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig#precalculated_tax_config
            class PrecalculatedTaxConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute tax_amount
              #   Amount of tax to be applied. This should be in the same currency and
              #   denomination as the commit's invoice schedule
              #
              #   @return [Float]
              required :tax_amount, Float

              # @!attribute tax_name
              #   Name of the tax to be applied. This may be used in an invoice line item
              #   description.
              #
              #   @return [String, nil]
              optional :tax_name, String

              # @!method initialize(tax_amount:, tax_name: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig}
              #   for more details.
              #
              #   Only applicable if using PRECALCULATED as your tax type.
              #
              #   @param tax_amount [Float] Amount of tax to be applied. This should be in the same currency and denominatio
              #
              #   @param tax_name [String] Name of the tax to be applied. This may be used in an invoice line item descript
            end

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig#stripe_config
            class StripeConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute payment_type
              #   If left blank, will default to INVOICE
              #
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType]
              required :payment_type,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType }

              # @!attribute invoice_metadata
              #   Metadata to be added to the Stripe invoice. Only applicable if using INVOICE as
              #   your payment type.
              #
              #   @return [Hash{Symbol=>String}, nil]
              optional :invoice_metadata, MetronomeSDK::Internal::Type::HashOf[String]

              # @!attribute on_session_payment
              #   If true, the payment will be made assuming the customer is present (i.e. on
              #   session).
              #
              #   If false, the payment will be made assuming the customer is not present (i.e.
              #   off session). For cardholders from a country with an e-mandate requirement (e.g.
              #   India), the payment may be declined.
              #
              #   If left blank, will default to false.
              #
              #   @return [Boolean, nil]
              optional :on_session_payment, MetronomeSDK::Internal::Type::Boolean

              # @!method initialize(payment_type:, invoice_metadata: nil, on_session_payment: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig}
              #   for more details.
              #
              #   Only applicable if using STRIPE as your payment gateway type.
              #
              #   @param payment_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType] If left blank, will default to INVOICE
              #
              #   @param invoice_metadata [Hash{Symbol=>String}] Metadata to be added to the Stripe invoice. Only applicable if using INVOICE as
              #
              #   @param on_session_payment [Boolean] If true, the payment will be made assuming the customer is present (i.e. on sess

              # If left blank, will default to INVOICE
              #
              # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig#payment_type
              module PaymentType
                extend MetronomeSDK::Internal::Type::Enum

                INVOICE = :INVOICE
                PAYMENT_INTENT = :PAYMENT_INTENT

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            # not wish Metronome to calculate tax on your behalf. Leaving this field blank
            # will default to NONE.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit::PaymentGateConfig#tax_type
            module TaxType
              extend MetronomeSDK::Internal::Type::Enum

              NONE = :NONE
              STRIPE = :STRIPE
              ANROK = :ANROK
              PRECALCULATED = :PRECALCULATED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_RATE = :COMMIT_RATE
            LIST_RATE = :LIST_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddCommit#spend_tracker_attributes
          class SpendTrackerAttributes < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute counts_as_discounted
            #   If true, this commit will be included in spend trackers with discounted set to
            #   DISCOUNTED_ONLY
            #
            #   @return [Boolean]
            required :counts_as_discounted, MetronomeSDK::Internal::Type::Boolean

            # @!method initialize(counts_as_discounted:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddCommit::SpendTrackerAttributes}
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
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddCredit::AccessSchedule]
          required :access_schedule, -> { MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule }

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
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCredit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditParams::AddCredit::RateType }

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
          #   Instead, to target usage by product or product tag, pass those values in the
          #   body of `specifiers`.
          #
          #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
          optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

          # @!method initialize(access_schedule:, product_id:, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, rate_type: nil, rollover_fraction: nil, specifiers: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::AddCredit} for more details.
          #
          #   @param access_schedule [MetronomeSDK::Models::V2::ContractEditParams::AddCredit::AccessSchedule] Schedule for distributing the credit to the customer.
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
          #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCredit::RateType]
          #
          #   @param rollover_fraction [Float] Fraction of unused segments that will be rolled over. Must be between 0 and 1.
          #
          #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddCredit#access_schedule
          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCredit::AccessSchedule::ScheduleItem>]
            required :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::ScheduleItem] }

            # @!attribute access_type
            #   Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            #   usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            #   omitted.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType, nil]
            optional :access_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType }

            # @!attribute credit_type_id
            #
            #   @return [String, nil]
            optional :credit_type_id, String

            # @!method initialize(schedule_items:, access_type: nil, credit_type_id: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddCredit::AccessSchedule} for
            #   more details.
            #
            #   Schedule for distributing the credit to the customer.
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::AddCredit::AccessSchedule::ScheduleItem>]
            #
            #   @param access_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType] Determines how the balance is drawn down. `SPEND` deducts the dollar cost of usa
            #
            #   @param credit_type_id [String]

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
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddCredit::AccessSchedule#access_type
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              SPEND = :SPEND
              QUANTITY = :QUANTITY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddCredit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            COMMIT_RATE = :COMMIT_RATE
            LIST_RATE = :LIST_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class AddDiscount < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute product_id
          #
          #   @return [String]
          required :product_id, String

          # @!attribute schedule
          #   Must provide either schedule_items or recurring_schedule.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule]
          required :schedule, -> { MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule }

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
          #   @param schedule [MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule] Must provide either schedule_items or recurring_schedule.
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param name [String] displayed on invoices
          #
          #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddDiscount#schedule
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
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule, nil]
            optional :recurring_schedule,
                     -> { MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule }

            # @!attribute schedule_items
            #   Either provide amount or provide both unit_price and quantity.
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem>, nil]
            optional :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem] }

            # @!method initialize(credit_type_id: nil, do_not_invoice: nil, quantity_to_fiat_conversion_rate: nil, recurring_schedule: nil, schedule_items: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule} for more
            #   details.
            #
            #   Must provide either schedule_items or recurring_schedule.
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed.
            #
            #   @param do_not_invoice [Boolean] This field is only applicable to commit invoice schedules. If true, this schedul
            #
            #   @param quantity_to_fiat_conversion_rate [Float] Positive conversion rate from unused quantity units to the invoice currency. Req
            #
            #   @param recurring_schedule [MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule] Enter the unit price and quantity for the charge or instead only send the amount
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem>] Either provide amount or provide both unit_price and quantity.

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule#recurring_schedule
            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount_distribution
              #
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution]
              required :amount_distribution,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution }

              # @!attribute ending_before
              #   RFC 3339 timestamp (exclusive).
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency]
              required :frequency,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency }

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
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule}
              #   for more details.
              #
              #   Enter the unit price and quantity for the charge or instead only send the
              #   amount. If amount is sent, the unit price is assumed to be the amount and
              #   quantity is inferred to be 1.
              #
              #   @param amount_distribution [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution]
              #
              #   @param ending_before [Time] RFC 3339 timestamp (exclusive).
              #
              #   @param frequency [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency]
              #
              #   @param starting_at [Time] RFC 3339 timestamp (inclusive).
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule#amount_distribution
              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                DIVIDED = :DIVIDED
                DIVIDED_ROUNDED = :DIVIDED_ROUNDED
                EACH = :EACH

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule#frequency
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
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem}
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

        class AddOverride < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute starting_at
          #   RFC 3339 timestamp indicating when the override will start applying (inclusive)
          #
          #   @return [Time]
          required :starting_at, Time

          # @!attribute applicable_product_tags
          #   tags identifying products whose rates are being overridden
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
          #   `false`. If `true`, you can specify relevant commits in `override_specifiers` by
          #   passing `commit_ids`.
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
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverrideSpecifier>, nil]
          optional :override_specifiers,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier] }

          # @!attribute overwrite_rate
          #   Required for OVERWRITE type.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverwriteRate, nil]
          optional :overwrite_rate, -> { MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate }

          # @!attribute priority
          #   Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
          #   Under EXPLICIT prioritization, overwrites are prioritized first, and then tiered
          #   and multiplier overrides are prioritized by their priority value (lowest first).
          #   Must be > 0.
          #
          #   @return [Float, nil]
          optional :priority, Float

          # @!attribute product_id
          #   ID of the product whose rate is being overridden
          #
          #   @return [String, nil]
          optional :product_id, String

          # @!attribute target
          #   Indicates whether the override applies to commit rates or list rates. Can only
          #   be used for overrides that have `is_commit_specific` set to `true`. Defaults to
          #   `"LIST_RATE"`.
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddOverride::Target, nil]
          optional :target, enum: -> { MetronomeSDK::V2::ContractEditParams::AddOverride::Target }

          # @!attribute tiers
          #   Required for TIERED type. Must have at least one tier.
          #
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddOverride::Tier>, nil]
          optional :tiers,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddOverride::Tier] }

          # @!attribute type
          #   Overwrites are prioritized over multipliers and tiered overrides.
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddOverride::Type, nil]
          optional :type, enum: -> { MetronomeSDK::V2::ContractEditParams::AddOverride::Type }

          # @!method initialize(starting_at:, applicable_product_tags: nil, ending_before: nil, entitled: nil, is_commit_specific: nil, multiplier: nil, override_specifiers: nil, overwrite_rate: nil, priority: nil, product_id: nil, target: nil, tiers: nil, type: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::AddOverride} for more details.
          #
          #   @param starting_at [Time] RFC 3339 timestamp indicating when the override will start applying (inclusive)
          #
          #   @param applicable_product_tags [Array<String>] tags identifying products whose rates are being overridden
          #
          #   @param ending_before [Time] RFC 3339 timestamp indicating when the override will stop applying (exclusive)
          #
          #   @param entitled [Boolean]
          #
          #   @param is_commit_specific [Boolean] Indicates whether the override should only apply to commits. Defaults to `false`
          #
          #   @param multiplier [Float] Required for MULTIPLIER type. Must be >=0.
          #
          #   @param override_specifiers [Array<MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverrideSpecifier>] Cannot be used in conjunction with product_id or applicable_product_tags. If pro
          #
          #   @param overwrite_rate [MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverwriteRate] Required for OVERWRITE type.
          #
          #   @param priority [Float] Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
          #
          #   @param product_id [String] ID of the product whose rate is being overridden
          #
          #   @param target [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddOverride::Target] Indicates whether the override applies to commit rates or list rates. Can only b
          #
          #   @param tiers [Array<MetronomeSDK::Models::V2::ContractEditParams::AddOverride::Tier>] Required for TIERED type. Must have at least one tier.
          #
          #   @param type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddOverride::Type] Overwrites are prioritized over multipliers and tiered overrides.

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
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency, nil]
            optional :billing_frequency,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency }

            # @!attribute commit_ids
            #   If provided, the override will only apply to the specified commits. Can only be
            #   used for commit specific overrides. If not provided, the override will apply to
            #   all commits.
            #
            #   @return [Array<String>, nil]
            optional :commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute presentation_group_values
            #   A map of group names to values. The override will only apply to line items with
            #   the specified presentation group values. Can only be used for multiplier
            #   overrides.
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
            #   one of product_id, product_tags, pricing_group_values, or
            #   presentation_group_values. If provided, the override will only apply to commits
            #   created by the specified recurring commit ids.
            #
            #   @return [Array<String>, nil]
            optional :recurring_commit_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!method initialize(any_commit_or_credit_ids: nil, billing_frequency: nil, commit_ids: nil, presentation_group_values: nil, pricing_group_values: nil, product_id: nil, product_tags: nil, recurring_commit_ids: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverrideSpecifier}
            #   for more details.
            #
            #   @param any_commit_or_credit_ids [Array<String>] Can only be used for commit specific overrides. Must be used in conjunction with
            #
            #   @param billing_frequency [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency]
            #
            #   @param commit_ids [Array<String>] If provided, the override will only apply to the specified commits. Can only be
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

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverrideSpecifier#billing_frequency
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

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddOverride#overwrite_rate
          class OverwriteRate < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute rate_type
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverwriteRate::RateType]
            required :rate_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType }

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
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverwriteRate} for
            #   more details.
            #
            #   Required for OVERWRITE type.
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverwriteRate::RateType]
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

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddOverride::OverwriteRate#rate_type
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddOverride#target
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddOverride#type
          module Type
            extend MetronomeSDK::Internal::Type::Enum

            OVERWRITE = :OVERWRITE
            MULTIPLIER = :MULTIPLIER
            TIERED = :TIERED

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class AddProfessionalService < MetronomeSDK::Internal::Type::BaseModel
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
          #   {MetronomeSDK::Models::V2::ContractEditParams::AddProfessionalService} for more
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

        class AddRecurringCommit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access_amount
          #   The amount of commit to grant.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::AccessAmount]
          required :access_amount, -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount }

          # @!attribute commit_duration
          #   Defines the length of the access schedule for each created commit/credit. The
          #   value represents the number of units. Unit defaults to "PERIODS", where the
          #   length of a period is determined by the recurrence_frequency.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::CommitDuration]
          required :commit_duration, -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration }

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
          #   Optional configuration for recurring credit hierarchy access control
          #
          #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
          optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

          # @!attribute invoice_amount
          #   The amount the customer should be billed for the commit. Not required.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::InvoiceAmount, nil]
          optional :invoice_amount, -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::InvoiceAmount }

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
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::Proration, nil]
          optional :proration, enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration }

          # @!attribute proration_rounding
          #   Optional rounding configuration for prorated recurring commit amounts.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding, nil]
          optional :proration_rounding,
                   -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding }

          # @!attribute rate_type
          #   Whether the created commits will use the commit rate or list rate
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType }

          # @!attribute recurrence_frequency
          #   The frequency at which the recurring commits will be created. If not provided: -
          #   The commits will be created on the usage invoice frequency. If provided: - The
          #   period defined in the duration will correspond to this frequency. - Commits will
          #   be created aligned with the recurring commit's starting_at rather than the usage
          #   invoice dates. - Daily recurring commits have a limit of one per contract, and
          #   are unable to be created with seat-based subscriptions
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency, nil]
          optional :recurrence_frequency,
                   enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency }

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
          #   Instead, to target usage by product or product tag, pass those values in the
          #   body of `specifiers`.
          #
          #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
          optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

          # @!attribute subscription_config
          #   Attach a subscription to the recurring commit/credit.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig, nil]
          optional :subscription_config,
                   -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig }

          # @!attribute temporary_id
          #   A temporary ID that can be used to reference the recurring commit for commit
          #   specific overrides.
          #
          #   @return [String, nil]
          optional :temporary_id, String

          # @!method initialize(access_amount:, commit_duration:, priority:, product_id:, starting_at:, anchor_date: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, ending_before: nil, hierarchy_configuration: nil, invoice_amount: nil, name: nil, netsuite_sales_order_id: nil, proration: nil, proration_rounding: nil, rate_type: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil, temporary_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit} for more
          #   details.
          #
          #   @param access_amount [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::AccessAmount] The amount of commit to grant.
          #
          #   @param commit_duration [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::CommitDuration] Defines the length of the access schedule for each created commit/credit. The va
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
          #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring credit hierarchy access control
          #
          #   @param invoice_amount [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::InvoiceAmount] The amount the customer should be billed for the commit. Not required.
          #
          #   @param name [String] displayed on invoices. will be passed through to the individual commits
          #
          #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
          #
          #   @param proration [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::Proration] Determines whether the first and last commit will be prorated. If not provided,
          #
          #   @param proration_rounding [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding] Optional rounding configuration for prorated recurring commit amounts.
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::RateType] Whether the created commits will use the commit rate or list rate
          #
          #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
          #
          #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
          #
          #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
          #
          #   @param subscription_config [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig] Attach a subscription to the recurring commit/credit.
          #
          #   @param temporary_id [String] A temporary ID that can be used to reference the recurring commit for commit spe

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit#access_amount
          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute unit_price
            #
            #   @return [Float]
            required :unit_price, Float

            # @!attribute access_type
            #   Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            #   dollar cost of usage. `QUANTITY` deducts the number of units used.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType, nil]
            optional :access_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType }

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
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::AccessAmount}
            #   for more details.
            #
            #   The amount of commit to grant.
            #
            #   @param unit_price [Float]
            #
            #   @param access_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed
            #
            #   @param quantity [Float] This field is required unless a subscription is attached via `subscription_confi

            # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            # dollar cost of usage. `QUANTITY` deducts the number of units used.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::AccessAmount#access_type
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              SPEND = :SPEND
              QUANTITY = :QUANTITY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit#commit_duration
          class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute value
            #
            #   @return [Float]
            required :value, Float

            # @!attribute unit
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit, nil]
            optional :unit,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit }

            # @!method initialize(value:, unit: nil)
            #   Defines the length of the access schedule for each created commit/credit. The
            #   value represents the number of units. Unit defaults to "PERIODS", where the
            #   length of a period is determined by the recurrence_frequency.
            #
            #   @param value [Float]
            #   @param unit [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit]

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::CommitDuration#unit
            module Unit
              extend MetronomeSDK::Internal::Type::Enum

              PERIODS = :PERIODS

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit#invoice_amount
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit#proration
          module Proration
            extend MetronomeSDK::Internal::Type::Enum

            NONE = :NONE
            FIRST = :FIRST
            LAST = :LAST
            FIRST_AND_LAST = :FIRST_AND_LAST

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit#proration_rounding
          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access, nil]
            optional :access,
                     -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access }

            # @!attribute invoice
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice, nil]
            optional :invoice,
                     -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice }

            # @!method initialize(access: nil, invoice: nil)
            #   Optional rounding configuration for prorated recurring commit amounts.
            #
            #   @param access [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access]
            #   @param invoice [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice]

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding#access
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
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod]

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access#rounding_method
              module RoundingMethod
                extend MetronomeSDK::Internal::Type::Enum

                HALF_UP = :HALF_UP
                FLOOR = :FLOOR
                CEILING = :CEILING

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding#invoice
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
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod]

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice#rounding_method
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit#rate_type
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit#recurrence_frequency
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

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit#subscription_config
          class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute apply_seat_increase_config
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig]
            required :apply_seat_increase_config,
                     -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig }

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
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy, nil]
            optional :access_policy,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy }

            # @!attribute allocation
            #   If set to POOLED, allocation added per seat is pooled across the account. If set
            #   to INDIVIDUAL, each seat in the subscription will have its own allocation.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation, nil]
            optional :allocation,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation }

            # @!method initialize(apply_seat_increase_config:, subscription_id:, access_policy: nil, allocation: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig}
            #   for more details.
            #
            #   Attach a subscription to the recurring commit/credit.
            #
            #   @param apply_seat_increase_config [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig]
            #
            #   @param subscription_id [String] ID of the subscription to configure on the recurring commit/credit.
            #
            #   @param access_policy [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh
            #
            #   @param allocation [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation] If set to POOLED, allocation added per seat is pooled across the account. If set

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig#apply_seat_increase_config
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
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig#access_policy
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
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig#allocation
            module Allocation
              extend MetronomeSDK::Internal::Type::Enum

              POOLED = :POOLED
              INDIVIDUAL = :INDIVIDUAL

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class AddRecurringCredit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute access_amount
          #   The amount of commit to grant.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::AccessAmount]
          required :access_amount, -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount }

          # @!attribute commit_duration
          #   Defines the length of the access schedule for each created commit/credit. The
          #   value represents the number of units. Unit defaults to "PERIODS", where the
          #   length of a period is determined by the recurrence_frequency.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::CommitDuration]
          required :commit_duration, -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration }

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
          #   Optional configuration for recurring credit hierarchy access control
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
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::Proration, nil]
          optional :proration, enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration }

          # @!attribute proration_rounding
          #   Optional rounding configuration for prorated recurring credit amounts.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding, nil]
          optional :proration_rounding,
                   -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding }

          # @!attribute rate_type
          #   Whether the created commits will use the commit rate or list rate
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType }

          # @!attribute recurrence_frequency
          #   The frequency at which the recurring commits will be created. If not provided: -
          #   The commits will be created on the usage invoice frequency. If provided: - The
          #   period defined in the duration will correspond to this frequency. - Commits will
          #   be created aligned with the recurring commit's starting_at rather than the usage
          #   invoice dates. - Daily recurring commits have a limit of one per contract, and
          #   are unable to be created with seat-based subscriptions
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency, nil]
          optional :recurrence_frequency,
                   enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency }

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
          #   Instead, to target usage by product or product tag, pass those values in the
          #   body of `specifiers`.
          #
          #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
          optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] }

          # @!attribute subscription_config
          #   Attach a subscription to the recurring commit/credit.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig, nil]
          optional :subscription_config,
                   -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig }

          # @!attribute temporary_id
          #   A temporary ID that can be used to reference the recurring commit for commit
          #   specific overrides.
          #
          #   @return [String, nil]
          optional :temporary_id, String

          # @!method initialize(access_amount:, commit_duration:, priority:, product_id:, starting_at:, anchor_date: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, ending_before: nil, hierarchy_configuration: nil, name: nil, netsuite_sales_order_id: nil, proration: nil, proration_rounding: nil, rate_type: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil, temporary_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit} for more
          #   details.
          #
          #   @param access_amount [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::AccessAmount] The amount of commit to grant.
          #
          #   @param commit_duration [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::CommitDuration] Defines the length of the access schedule for each created commit/credit. The va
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
          #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for recurring credit hierarchy access control
          #
          #   @param name [String] displayed on invoices. will be passed through to the individual commits
          #
          #   @param netsuite_sales_order_id [String] Will be passed down to the individual commits
          #
          #   @param proration [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::Proration] Determines whether the first and last commit will be prorated. If not provided,
          #
          #   @param proration_rounding [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding] Optional rounding configuration for prorated recurring credit amounts.
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::RateType] Whether the created commits will use the commit rate or list rate
          #
          #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
          #
          #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
          #
          #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>] List of filters that determine what kind of customer usage draws down a commit o
          #
          #   @param subscription_config [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig] Attach a subscription to the recurring commit/credit.
          #
          #   @param temporary_id [String] A temporary ID that can be used to reference the recurring commit for commit spe

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit#access_amount
          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute unit_price
            #
            #   @return [Float]
            required :unit_price, Float

            # @!attribute access_type
            #   Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            #   dollar cost of usage. `QUANTITY` deducts the number of units used.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType, nil]
            optional :access_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType }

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
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::AccessAmount}
            #   for more details.
            #
            #   The amount of commit to grant.
            #
            #   @param unit_price [Float]
            #
            #   @param access_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed
            #
            #   @param quantity [Float] This field is required unless a subscription is attached via `subscription_confi

            # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            # dollar cost of usage. `QUANTITY` deducts the number of units used.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::AccessAmount#access_type
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              SPEND = :SPEND
              QUANTITY = :QUANTITY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit#commit_duration
          class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute value
            #
            #   @return [Float]
            required :value, Float

            # @!attribute unit
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit, nil]
            optional :unit,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit }

            # @!method initialize(value:, unit: nil)
            #   Defines the length of the access schedule for each created commit/credit. The
            #   value represents the number of units. Unit defaults to "PERIODS", where the
            #   length of a period is determined by the recurrence_frequency.
            #
            #   @param value [Float]
            #   @param unit [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit]

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::CommitDuration#unit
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit#proration
          module Proration
            extend MetronomeSDK::Internal::Type::Enum

            NONE = :NONE
            FIRST = :FIRST
            LAST = :LAST
            FIRST_AND_LAST = :FIRST_AND_LAST

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit#proration_rounding
          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access, nil]
            optional :access,
                     -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access }

            # @!method initialize(access: nil)
            #   Optional rounding configuration for prorated recurring credit amounts.
            #
            #   @param access [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access]

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding#access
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
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod]

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access#rounding_method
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit#rate_type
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit#recurrence_frequency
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

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit#subscription_config
          class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute apply_seat_increase_config
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig]
            required :apply_seat_increase_config,
                     -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig }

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
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy, nil]
            optional :access_policy,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy }

            # @!attribute allocation
            #   If set to POOLED, allocation added per seat is pooled across the account. If set
            #   to INDIVIDUAL, each seat in the subscription will have its own allocation.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation, nil]
            optional :allocation,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation }

            # @!method initialize(apply_seat_increase_config:, subscription_id:, access_policy: nil, allocation: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig}
            #   for more details.
            #
            #   Attach a subscription to the recurring commit/credit.
            #
            #   @param apply_seat_increase_config [MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig]
            #
            #   @param subscription_id [String] ID of the subscription to configure on the recurring commit/credit.
            #
            #   @param access_policy [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh
            #
            #   @param allocation [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation] If set to POOLED, allocation added per seat is pooled across the account. If set

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig#apply_seat_increase_config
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
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig#access_policy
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
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig#allocation
            module Allocation
              extend MetronomeSDK::Internal::Type::Enum

              POOLED = :POOLED
              INDIVIDUAL = :INDIVIDUAL

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class AddResellerRoyalty < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute reseller_type
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty::ResellerType]
          required :reseller_type,
                   enum: -> { MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType }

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
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty::AwsOptions, nil]
          optional :aws_options, -> { MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::AwsOptions }

          # @!attribute ending_before
          #   Use null to indicate that the existing end timestamp should be removed.
          #
          #   @return [Time, nil]
          optional :ending_before, Time, nil?: true

          # @!attribute fraction
          #
          #   @return [Float, nil]
          optional :fraction, Float

          # @!attribute gcp_options
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty::GcpOptions, nil]
          optional :gcp_options, -> { MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::GcpOptions }

          # @!attribute netsuite_reseller_id
          #
          #   @return [String, nil]
          optional :netsuite_reseller_id, String

          # @!attribute reseller_contract_value
          #
          #   @return [Float, nil]
          optional :reseller_contract_value, Float

          # @!attribute starting_at
          #
          #   @return [Time, nil]
          optional :starting_at, Time

          # @!method initialize(reseller_type:, applicable_product_ids: nil, applicable_product_tags: nil, aws_options: nil, ending_before: nil, fraction: nil, gcp_options: nil, netsuite_reseller_id: nil, reseller_contract_value: nil, starting_at: nil)
          #   @param reseller_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty::ResellerType]
          #
          #   @param applicable_product_ids [Array<String>] Must provide at least one of applicable_product_ids or applicable_product_tags.
          #
          #   @param applicable_product_tags [Array<String>] Must provide at least one of applicable_product_ids or applicable_product_tags.
          #
          #   @param aws_options [MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty::AwsOptions]
          #
          #   @param ending_before [Time, nil] Use null to indicate that the existing end timestamp should be removed.
          #
          #   @param fraction [Float]
          #
          #   @param gcp_options [MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty::GcpOptions]
          #
          #   @param netsuite_reseller_id [String]
          #
          #   @param reseller_contract_value [Float]
          #
          #   @param starting_at [Time]

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty#reseller_type
          module ResellerType
            extend MetronomeSDK::Internal::Type::Enum

            AWS = :AWS
            AWS_PRO_SERVICE = :AWS_PRO_SERVICE
            GCP = :GCP
            GCP_PRO_SERVICE = :GCP_PRO_SERVICE

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty#aws_options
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

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddResellerRoyalty#gcp_options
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

        class AddRevenueSystemConfigurationUpdate < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute revenue_system_configuration
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration]
          required :revenue_system_configuration,
                   -> { MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration }

          # @!attribute schedule
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule]
          required :schedule,
                   -> { MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule }

          # @!method initialize(revenue_system_configuration:, schedule:)
          #   Update the revenue system configuration on the contract. Currently only supports
          #   adding a revenue system configuration to a contract that does not already have
          #   one.
          #
          #   @param revenue_system_configuration [MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration]
          #   @param schedule [MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule]

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate#revenue_system_configuration
          class RevenueSystemConfiguration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute delivery_method
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod, nil]
            optional :delivery_method,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod }

            # @!attribute provider
            #   The revenue system provider type.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider, nil]
            optional :provider,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider }

            # @!attribute revenue_system_configuration_id
            #
            #   @return [String, nil]
            optional :revenue_system_configuration_id, String, nil?: true

            # @!method initialize(delivery_method: nil, provider: nil, revenue_system_configuration_id: nil)
            #   @param delivery_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod]
            #
            #   @param provider [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider] The revenue system provider type.
            #
            #   @param revenue_system_configuration_id [String, nil]

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration#delivery_method
            module DeliveryMethod
              extend MetronomeSDK::Internal::Type::Enum

              DIRECT_TO_BILLING_PROVIDER = :direct_to_billing_provider
              AWS_SQS = :aws_sqs
              AWS_SNS = :aws_sns

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # The revenue system provider type.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration#provider
            module Provider
              extend MetronomeSDK::Internal::Type::Enum

              NETSUITE = :netsuite

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate#schedule
          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute effective_at
            #   When the revenue system configuration update will take effect.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt]
            required :effective_at,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt }

            # @!method initialize(effective_at:)
            #   @param effective_at [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt] When the revenue system configuration update will take effect.

            # When the revenue system configuration update will take effect.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule#effective_at
            module EffectiveAt
              extend MetronomeSDK::Internal::Type::Enum

              START_OF_CURRENT_PERIOD = :START_OF_CURRENT_PERIOD
              START_OF_NEXT_PERIOD = :START_OF_NEXT_PERIOD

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
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule]
          required :schedule, -> { MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule }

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
          #   @param schedule [MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule] Must provide either schedule_items or recurring_schedule.
          #
          #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          #
          #   @param name [String] displayed on invoices
          #
          #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge#schedule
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
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule, nil]
            optional :recurring_schedule,
                     -> { MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule }

            # @!attribute schedule_items
            #   Either provide amount or provide both unit_price and quantity.
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem>, nil]
            optional :schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem] }

            # @!method initialize(credit_type_id: nil, do_not_invoice: nil, quantity_to_fiat_conversion_rate: nil, recurring_schedule: nil, schedule_items: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule} for
            #   more details.
            #
            #   Must provide either schedule_items or recurring_schedule.
            #
            #   @param credit_type_id [String] Defaults to USD (cents) if not passed.
            #
            #   @param do_not_invoice [Boolean] This field is only applicable to commit invoice schedules. If true, this schedul
            #
            #   @param quantity_to_fiat_conversion_rate [Float] Positive conversion rate from unused quantity units to the invoice currency. Req
            #
            #   @param recurring_schedule [MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule] Enter the unit price and quantity for the charge or instead only send the amount
            #
            #   @param schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem>] Either provide amount or provide both unit_price and quantity.

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule#recurring_schedule
            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount_distribution
              #
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution]
              required :amount_distribution,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution }

              # @!attribute ending_before
              #   RFC 3339 timestamp (exclusive).
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency]
              required :frequency,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency }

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
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule}
              #   for more details.
              #
              #   Enter the unit price and quantity for the charge or instead only send the
              #   amount. If amount is sent, the unit price is assumed to be the amount and
              #   quantity is inferred to be 1.
              #
              #   @param amount_distribution [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution]
              #
              #   @param ending_before [Time] RFC 3339 timestamp (exclusive).
              #
              #   @param frequency [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency]
              #
              #   @param starting_at [Time] RFC 3339 timestamp (inclusive).
              #
              #   @param amount [Float] Amount for the charge. Can be provided instead of unit_price and quantity. If am
              #
              #   @param quantity [Float] Quantity for the charge. Will be multiplied by unit_price to determine the amoun
              #
              #   @param unit_price [Float] Unit price for the charge. Will be multiplied by quantity to determine the amoun

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule#amount_distribution
              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                DIVIDED = :DIVIDED
                DIVIDED_ROUNDED = :DIVIDED_ROUNDED
                EACH = :EACH

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule#frequency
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
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem}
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
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier>]
          required :applicable_spend_specifiers,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier] }

          # @!attribute credit_type_id
          #
          #   @return [String]
          required :credit_type_id, String

          # @!attribute reset_frequency
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ResetFrequency]
          required :reset_frequency,
                   enum: -> { MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ResetFrequency }

          # @!method initialize(alias_:, applicable_spend_specifiers:, credit_type_id:, reset_frequency:)
          #   @param alias_ [String] Human-readable identifier, unique per contract.
          #
          #   @param applicable_spend_specifiers [Array<MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier>]
          #
          #   @param credit_type_id [String]
          #
          #   @param reset_frequency [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ResetFrequency]

          class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute sources
            #
            #   @return [Array<Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source>]
            required :sources,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[enum: MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source] }

            # @!attribute spend_type
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType]
            required :spend_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType }

            # @!attribute discounted
            #   Filter by whether the spend was discounted. Defaults to ANY if omitted.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted, nil]
            optional :discounted,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted }

            # @!method initialize(sources:, spend_type:, discounted: nil)
            #   @param sources [Array<Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source>]
            #
            #   @param spend_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType]
            #
            #   @param discounted [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted] Filter by whether the spend was discounted. Defaults to ANY if omitted.

            module Source
              extend MetronomeSDK::Internal::Type::Enum

              THRESHOLD_RECHARGE = :THRESHOLD_RECHARGE
              MANUAL = :MANUAL

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier#spend_type
            module SpendType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_PURCHASE = :COMMIT_PURCHASE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Filter by whether the spend was discounted. Defaults to ANY if omitted.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier#discounted
            module Discounted
              extend MetronomeSDK::Internal::Type::Enum

              ANY = :ANY
              DISCOUNTED_ONLY = :DISCOUNTED_ONLY
              UNDISCOUNTED_ONLY = :UNDISCOUNTED_ONLY

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddSpendTracker#reset_frequency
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
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::CollectionSchedule]
          required :collection_schedule,
                   enum: -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::CollectionSchedule }

          # @!attribute proration
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration]
          required :proration, -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration }

          # @!attribute subscription_rate
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SubscriptionRate]
          required :subscription_rate,
                   -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate }

          # @!attribute billing_cycle_config
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::BillingCycleConfig, nil]
          optional :billing_cycle_config,
                   -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig }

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
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig, nil]
          optional :payment_gate_config,
                   -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig }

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
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::QuantityManagementMode, nil]
          optional :quantity_management_mode,
                   enum: -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode }

          # @!attribute seat_config
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SeatConfig, nil]
          optional :seat_config, -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::SeatConfig }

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
          #   {MetronomeSDK::Models::V2::ContractEditParams::AddSubscription} for more
          #   details.
          #
          #   @param collection_schedule [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::CollectionSchedule]
          #
          #   @param proration [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration]
          #
          #   @param subscription_rate [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SubscriptionRate]
          #
          #   @param billing_cycle_config [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::BillingCycleConfig]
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
          #   @param payment_gate_config [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig]
          #
          #   @param quantity_management_mode [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::QuantityManagementMode] Determines how the subscription's quantity is controlled. Defaults to QUANTITY_O
          #
          #   @param seat_config [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SeatConfig]
          #
          #   @param starting_at [Time] Inclusive start time for the subscription. If not provided, defaults to contract
          #
          #   @param temporary_id [String] A temporary ID used to reference the subscription in recurring commit/credit sub

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription#collection_schedule
          module CollectionSchedule
            extend MetronomeSDK::Internal::Type::Enum

            ADVANCE = :ADVANCE
            ARREARS = :ARREARS

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription#proration
          class Proration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute invoice_behavior
            #   Indicates how mid-period quantity adjustments are invoiced.
            #   **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
            #   quantity increase will be billed immediately on the scheduled date.
            #   **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
            #   in-arrears at the end of the period.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior, nil]
            optional :invoice_behavior,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior }

            # @!attribute is_prorated
            #   Indicates if the partial period will be prorated or charged a full amount.
            #
            #   @return [Boolean, nil]
            optional :is_prorated, MetronomeSDK::Internal::Type::Boolean

            # @!attribute rounding
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration::Rounding, nil]
            optional :rounding, -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding }

            # @!method initialize(invoice_behavior: nil, is_prorated: nil, rounding: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration} for
            #   more details.
            #
            #   @param invoice_behavior [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior] Indicates how mid-period quantity adjustments are invoiced.
            #
            #   @param is_prorated [Boolean] Indicates if the partial period will be prorated or charged a full amount.
            #
            #   @param rounding [MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration::Rounding]

            # Indicates how mid-period quantity adjustments are invoiced.
            # **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
            # quantity increase will be billed immediately on the scheduled date.
            # **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
            # in-arrears at the end of the period.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration#invoice_behavior
            module InvoiceBehavior
              extend MetronomeSDK::Internal::Type::Enum

              BILL_IMMEDIATELY = :BILL_IMMEDIATELY
              BILL_ON_NEXT_COLLECTION_DATE = :BILL_ON_NEXT_COLLECTION_DATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration#rounding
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
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration::Rounding}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod]

              # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::Proration::Rounding#rounding_method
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

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription#subscription_rate
          class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute billing_frequency
            #   Frequency to bill subscription with. Together with product_id, must match
            #   existing rate on the rate card.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency]
            required :billing_frequency,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency }

            # @!attribute product_id
            #   Must be subscription type product
            #
            #   @return [String]
            required :product_id, String

            # @!method initialize(billing_frequency:, product_id:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SubscriptionRate}
            #   for more details.
            #
            #   @param billing_frequency [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency] Frequency to bill subscription with. Together with product_id, must match existi
            #
            #   @param product_id [String] Must be subscription type product

            # Frequency to bill subscription with. Together with product_id, must match
            # existing rate on the rate card.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SubscriptionRate#billing_frequency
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

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription#billing_cycle_config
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
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement, nil]
            optional :invoice_placement,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement }

            # @!method initialize(anchor_date: nil, invoice_placement: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::BillingCycleConfig}
            #   for more details.
            #
            #   @param anchor_date [Time] The date to anchor the billing cycle to. If omitted, defaults to the contract's
            #
            #   @param invoice_placement [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement] Controls whether this subscription consolidates onto usage invoices or gets its

            # Controls whether this subscription consolidates onto usage invoices or gets its
            # own scheduled invoice. Defaults to ON_USAGE_INVOICE if omitted.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::BillingCycleConfig#invoice_placement
            module InvoicePlacement
              extend MetronomeSDK::Internal::Type::Enum

              ON_SCHEDULED_INVOICE = :ON_SCHEDULED_INVOICE
              ON_USAGE_INVOICE = :ON_USAGE_INVOICE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription#payment_gate_config
          class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute payment_gate_type
            #   Gate access to the subscription based on successful collection of payment.
            #   Select STRIPE for Metronome to facilitate payment via Stripe.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType]
            required :payment_gate_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType }

            # @!attribute tax_type
            #   Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            #   not wish Metronome to calculate tax on your behalf. Leaving this field blank
            #   will default to NONE.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType, nil]
            optional :tax_type,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType }

            # @!method initialize(payment_gate_type:, tax_type: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig}
            #   for more details.
            #
            #   @param payment_gate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType] Gate access to the subscription based on successful collection of payment. Selec
            #
            #   @param tax_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType] Stripe tax is only supported for Stripe payment gateway. Select NONE if you do n

            # Gate access to the subscription based on successful collection of payment.
            # Select STRIPE for Metronome to facilitate payment via Stripe.
            #
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig#payment_gate_type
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
            # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::PaymentGateConfig#tax_type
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
          # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription#quantity_management_mode
          module QuantityManagementMode
            extend MetronomeSDK::Internal::Type::Enum

            SEAT_BASED = :SEAT_BASED
            QUANTITY_ONLY = :QUANTITY_ONLY

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::AddSubscription#seat_config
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
            #   {MetronomeSDK::Models::V2::ContractEditParams::AddSubscription::SeatConfig} for
            #   more details.
            #
            #   @param initial_seat_ids [Array<String>] The initial assigned seats on this subscription.
            #
            #   @param seat_group_key [String] The property name, sent on usage events, that identifies the seat ID associated
            #
            #   @param initial_unassigned_seats [Float] The initial amount of unassigned seats on this subscription.
          end
        end

        class ArchiveCommit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        class ArchiveCredit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        class ArchiveScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        class RemoveOverride < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   @param id [String]
        end

        class UpdateCommit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute commit_id
          #
          #   @return [String]
          required :commit_id, String

          # @!attribute access_schedule
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::AccessSchedule, nil]
          optional :access_schedule, -> { MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule }

          # @!attribute applicable_product_ids
          #   Which products the commit applies to. If applicable_product_ids,
          #   applicable_product_tags or specifiers are not provided, the commit applies to
          #   all products.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute applicable_product_tags
          #   Which tags the commit applies to. If applicable_product_ids,
          #   applicable_product_tags or specifiers are not provided, the commit applies to
          #   all products.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute hierarchy_configuration
          #   Optional configuration for commit hierarchy access control
          #
          #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
          optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

          # @!attribute invoice_schedule
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule, nil]
          optional :invoice_schedule, -> { MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule }

          # @!attribute name
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute netsuite_sales_order_id
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String, nil?: true

          # @!attribute priority
          #
          #   @return [Float, nil]
          optional :priority, Float, nil?: true

          # @!attribute product_id
          #
          #   @return [String, nil]
          optional :product_id, String

          # @!attribute rate_type
          #   If provided, updates the commit to use the specified rate type for current and
          #   future invoices. Previously finalized invoices will need to be voided and
          #   regenerated to reflect the rate type change.
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType }

          # @!attribute rollover_fraction
          #
          #   @return [Float, nil]
          optional :rollover_fraction, Float, nil?: true

          # @!method initialize(commit_id:, access_schedule: nil, applicable_product_ids: nil, applicable_product_tags: nil, description: nil, hierarchy_configuration: nil, invoice_schedule: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, product_id: nil, rate_type: nil, rollover_fraction: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit} for more details.
          #
          #   @param commit_id [String]
          #
          #   @param access_schedule [MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::AccessSchedule]
          #
          #   @param applicable_product_ids [Array<String>, nil] Which products the commit applies to. If applicable_product_ids, applicable_prod
          #
          #   @param applicable_product_tags [Array<String>, nil] Which tags the commit applies to. If applicable*product_ids, applicable_product*
          #
          #   @param description [String]
          #
          #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for commit hierarchy access control
          #
          #   @param invoice_schedule [MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule]
          #
          #   @param name [String]
          #
          #   @param netsuite_sales_order_id [String, nil]
          #
          #   @param priority [Float, nil]
          #
          #   @param product_id [String]
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::RateType] If provided, updates the commit to use the specified rate type for current and f
          #
          #   @param rollover_fraction [Float, nil]

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit#access_schedule
          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute add_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::AccessSchedule::AddScheduleItem>, nil]
            optional :add_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::AddScheduleItem] }

            # @!attribute remove_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::AccessSchedule::RemoveScheduleItem>, nil]
            optional :remove_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::RemoveScheduleItem] }

            # @!attribute update_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::AccessSchedule::UpdateScheduleItem>, nil]
            optional :update_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::UpdateScheduleItem] }

            # @!method initialize(add_schedule_items: nil, remove_schedule_items: nil, update_schedule_items: nil)
            #   @param add_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::AccessSchedule::AddScheduleItem>]
            #   @param remove_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::AccessSchedule::RemoveScheduleItem>]
            #   @param update_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::AccessSchedule::UpdateScheduleItem>]

            class AddScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount
              #
              #   @return [Float]
              required :amount, Float

              # @!attribute ending_before
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute starting_at
              #
              #   @return [Time]
              required :starting_at, Time

              # @!method initialize(amount:, ending_before:, starting_at:)
              #   @param amount [Float]
              #   @param ending_before [Time]
              #   @param starting_at [Time]
            end

            class RemoveScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute id
              #
              #   @return [String]
              required :id, String

              # @!method initialize(id:)
              #   @param id [String]
            end

            class UpdateScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute id
              #
              #   @return [String]
              required :id, String

              # @!attribute amount
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute ending_before
              #
              #   @return [Time, nil]
              optional :ending_before, Time

              # @!attribute starting_at
              #
              #   @return [Time, nil]
              optional :starting_at, Time

              # @!method initialize(id:, amount: nil, ending_before: nil, starting_at: nil)
              #   @param id [String]
              #   @param amount [Float]
              #   @param ending_before [Time]
              #   @param starting_at [Time]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit#invoice_schedule
          class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute add_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::AddScheduleItem>, nil]
            optional :add_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::AddScheduleItem] }

            # @!attribute quantity_to_fiat_conversion_rate
            #   Updated fiat minor units (for example, USD cents) charged per unused native
            #   unit. Omit to retain the current rate when editing quantity or dates. Only
            #   supported for quantity postpaid commits; omit invoice item amounts, quantities,
            #   and unit prices.
            #
            #   @return [Float, nil]
            optional :quantity_to_fiat_conversion_rate, Float

            # @!attribute remove_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::RemoveScheduleItem>, nil]
            optional :remove_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::RemoveScheduleItem] }

            # @!attribute update_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::UpdateScheduleItem>, nil]
            optional :update_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::UpdateScheduleItem] }

            # @!method initialize(add_schedule_items: nil, quantity_to_fiat_conversion_rate: nil, remove_schedule_items: nil, update_schedule_items: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule}
            #   for more details.
            #
            #   @param add_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::AddScheduleItem>]
            #
            #   @param quantity_to_fiat_conversion_rate [Float] Updated fiat minor units (for example, USD cents) charged per unused native unit
            #
            #   @param remove_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::RemoveScheduleItem>]
            #
            #   @param update_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::UpdateScheduleItem>]

            class AddScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute timestamp
              #
              #   @return [Time]
              required :timestamp, Time

              # @!attribute amount
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute unit_price
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(timestamp:, amount: nil, quantity: nil, unit_price: nil)
              #   @param timestamp [Time]
              #   @param amount [Float]
              #   @param quantity [Float]
              #   @param unit_price [Float]
            end

            class RemoveScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute id
              #
              #   @return [String]
              required :id, String

              # @!method initialize(id:)
              #   @param id [String]
            end

            class UpdateScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute id
              #
              #   @return [String]
              required :id, String

              # @!attribute amount
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute timestamp
              #
              #   @return [Time, nil]
              optional :timestamp, Time

              # @!attribute unit_price
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(id:, amount: nil, quantity: nil, timestamp: nil, unit_price: nil)
              #   @param id [String]
              #   @param amount [Float]
              #   @param quantity [Float]
              #   @param timestamp [Time]
              #   @param unit_price [Float]
            end
          end

          # If provided, updates the commit to use the specified rate type for current and
          # future invoices. Previously finalized invoices will need to be voided and
          # regenerated to reflect the rate type change.
          #
          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateCommit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            LIST_RATE = :LIST_RATE
            COMMIT_RATE = :COMMIT_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class UpdateCredit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute credit_id
          #
          #   @return [String]
          required :credit_id, String

          # @!attribute access_schedule
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::AccessSchedule, nil]
          optional :access_schedule, -> { MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule }

          # @!attribute applicable_product_ids
          #   Which products the credit applies to. If applicable_product_ids,
          #   applicable_product_tags or specifiers are not provided, the credit applies to
          #   all products.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute applicable_product_tags
          #   Which tags the credit applies to. If applicable_product_ids,
          #   applicable_product_tags or specifiers are not provided, the credit applies to
          #   all products.
          #
          #   @return [Array<String>, nil]
          optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute hierarchy_configuration
          #   Optional configuration for commit hierarchy access control
          #
          #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
          optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

          # @!attribute name
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute netsuite_sales_order_id
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String, nil?: true

          # @!attribute priority
          #
          #   @return [Float, nil]
          optional :priority, Float, nil?: true

          # @!attribute product_id
          #
          #   @return [String, nil]
          optional :product_id, String

          # @!attribute rate_type
          #   If provided, updates the credit to use the specified rate type for current and
          #   future invoices. Previously finalized invoices will need to be voided and
          #   regenerated to reflect the rate type change.
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType }

          # @!attribute rollover_fraction
          #
          #   @return [Float, nil]
          optional :rollover_fraction, Float, nil?: true

          # @!method initialize(credit_id:, access_schedule: nil, applicable_product_ids: nil, applicable_product_tags: nil, description: nil, hierarchy_configuration: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, product_id: nil, rate_type: nil, rollover_fraction: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit} for more details.
          #
          #   @param credit_id [String]
          #
          #   @param access_schedule [MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::AccessSchedule]
          #
          #   @param applicable_product_ids [Array<String>, nil] Which products the credit applies to. If applicable_product_ids, applicable_prod
          #
          #   @param applicable_product_tags [Array<String>, nil] Which tags the credit applies to. If applicable*product_ids, applicable_product*
          #
          #   @param description [String]
          #
          #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for commit hierarchy access control
          #
          #   @param name [String]
          #
          #   @param netsuite_sales_order_id [String, nil]
          #
          #   @param priority [Float, nil]
          #
          #   @param product_id [String]
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::RateType] If provided, updates the credit to use the specified rate type for current and f
          #
          #   @param rollover_fraction [Float, nil]

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit#access_schedule
          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute add_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::AccessSchedule::AddScheduleItem>, nil]
            optional :add_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::AddScheduleItem] }

            # @!attribute remove_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::AccessSchedule::RemoveScheduleItem>, nil]
            optional :remove_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::RemoveScheduleItem] }

            # @!attribute update_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::AccessSchedule::UpdateScheduleItem>, nil]
            optional :update_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::UpdateScheduleItem] }

            # @!method initialize(add_schedule_items: nil, remove_schedule_items: nil, update_schedule_items: nil)
            #   @param add_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::AccessSchedule::AddScheduleItem>]
            #   @param remove_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::AccessSchedule::RemoveScheduleItem>]
            #   @param update_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit::AccessSchedule::UpdateScheduleItem>]

            class AddScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount
              #
              #   @return [Float]
              required :amount, Float

              # @!attribute ending_before
              #
              #   @return [Time]
              required :ending_before, Time

              # @!attribute starting_at
              #
              #   @return [Time]
              required :starting_at, Time

              # @!method initialize(amount:, ending_before:, starting_at:)
              #   @param amount [Float]
              #   @param ending_before [Time]
              #   @param starting_at [Time]
            end

            class RemoveScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute id
              #
              #   @return [String]
              required :id, String

              # @!method initialize(id:)
              #   @param id [String]
            end

            class UpdateScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute id
              #
              #   @return [String]
              required :id, String

              # @!attribute amount
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute ending_before
              #
              #   @return [Time, nil]
              optional :ending_before, Time

              # @!attribute starting_at
              #
              #   @return [Time, nil]
              optional :starting_at, Time

              # @!method initialize(id:, amount: nil, ending_before: nil, starting_at: nil)
              #   @param id [String]
              #   @param amount [Float]
              #   @param ending_before [Time]
              #   @param starting_at [Time]
            end
          end

          # If provided, updates the credit to use the specified rate type for current and
          # future invoices. Previously finalized invoices will need to be voided and
          # regenerated to reflect the rate type change.
          #
          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateCredit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            LIST_RATE = :LIST_RATE
            COMMIT_RATE = :COMMIT_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class UpdatePrepaidBalanceThresholdConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute commit
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit, nil]
          optional :commit,
                   -> { MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit }

          # @!attribute custom_credit_type_id
          #   If provided, the threshold, recharge-to amount, and the resulting threshold
          #   commit amount will be in terms of this credit type instead of the fiat currency.
          #
          #   @return [String, nil]
          optional :custom_credit_type_id, String, nil?: true

          # @!attribute discount_configuration
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration, nil]
          optional :discount_configuration,
                   -> {
                     MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration
                   },
                   nil?: true

          # @!attribute is_enabled
          #   When set to false, the contract will not be evaluated against the
          #   threshold_amount. Toggling to true will result an immediate evaluation,
          #   regardless of prior state.
          #
          #   @return [Boolean, nil]
          optional :is_enabled, MetronomeSDK::Internal::Type::Boolean

          # @!attribute payment_gate_config
          #
          #   @return [MetronomeSDK::Models::PaymentGateConfigV2, nil]
          optional :payment_gate_config, -> { MetronomeSDK::PaymentGateConfigV2 }

          # @!attribute recharge_to_amount
          #   Specify the amount the balance should be recharged to.
          #
          #   @return [Float, nil]
          optional :recharge_to_amount, Float

          # @!attribute threshold_amount
          #   Specify the threshold amount for the contract. Each time the contract's balance
          #   lowers to this amount, a threshold charge will be initiated.
          #
          #   @return [Float, nil]
          optional :threshold_amount, Float

          # @!attribute threshold_balance_specifiers
          #   Determines which balances are excluded from remaining balance calculation for
          #   threshold billing.
          #
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier>, nil]
          optional :threshold_balance_specifiers,
                   -> do
                     MetronomeSDK::Internal::Type::ArrayOf[
                       MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier
                     ]
                   end,
                   nil?: true

          # @!method initialize(commit: nil, custom_credit_type_id: nil, discount_configuration: nil, is_enabled: nil, payment_gate_config: nil, recharge_to_amount: nil, threshold_amount: nil, threshold_balance_specifiers: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration}
          #   for more details.
          #
          #   @param commit [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit]
          #
          #   @param custom_credit_type_id [String, nil] If provided, the threshold, recharge-to amount, and the resulting threshold comm
          #
          #   @param discount_configuration [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration, nil]
          #
          #   @param is_enabled [Boolean] When set to false, the contract will not be evaluated against the threshold_amou
          #
          #   @param payment_gate_config [MetronomeSDK::Models::PaymentGateConfigV2]
          #
          #   @param recharge_to_amount [Float] Specify the amount the balance should be recharged to.
          #
          #   @param threshold_amount [Float] Specify the threshold amount for the contract. Each time the contract's balance
          #
          #   @param threshold_balance_specifiers [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier>, nil] Determines which balances are excluded from remaining balance calculation for th

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration#commit
          class Commit < MetronomeSDK::Models::UpdateBaseThresholdCommit
            # @!attribute applicable_product_ids
            #   Which products the threshold commit applies to. If both applicable_product_ids
            #   and applicable_product_tags are not provided, the commit applies to all
            #   products.
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute applicable_product_tags
            #   Which tags the threshold commit applies to. If both applicable_product_ids and
            #   applicable_product_tags are not provided, the commit applies to all products.
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute duration
            #   The length of time the created commit will be valid, starting from the end of
            #   the invoice's service period. Set to null to clear a previously configured
            #   duration.
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration, nil]
            optional :duration,
                     -> {
                       MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration
                     },
                     nil?: true

            # @!attribute rate_type
            #   Whether the created commits will be charged at commit rate or list rate. Set to
            #   null to clear a previously configured rate type.
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType, nil]
            optional :rate_type,
                     enum: -> {
                       MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType
                     },
                     nil?: true

            # @!attribute rollover_fraction
            #   Fraction of the created commit's unused balance that will roll over. Must be
            #   between 0 and 1. Set to null to clear a previously configured rollover fraction.
            #
            #   @return [Float, nil]
            optional :rollover_fraction, Float, nil?: true

            # @!attribute specifiers
            #   List of filters that determine what kind of customer usage draws down a commit
            #   or credit. A customer's usage needs to meet the condition of at least one of the
            #   specifiers to contribute to a commit's or credit's drawdown. This field cannot
            #   be used together with `applicable_product_ids` or `applicable_product_tags`.
            #   Instead, to target usage by product or product tag, pass those values in the
            #   body of `specifiers`.
            #
            #   @return [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil]
            optional :specifiers,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifierInput] },
                     nil?: true

            # @!method initialize(applicable_product_ids: nil, applicable_product_tags: nil, duration: nil, rate_type: nil, rollover_fraction: nil, specifiers: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit}
            #   for more details.
            #
            #   @param applicable_product_ids [Array<String>, nil] Which products the threshold commit applies to. If both applicable_product_ids a
            #
            #   @param applicable_product_tags [Array<String>, nil] Which tags the threshold commit applies to. If both applicable_product_ids and a
            #
            #   @param duration [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration, nil] The length of time the created commit will be valid, starting from the end of th
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType, nil] Whether the created commits will be charged at commit rate or list rate. Set to
            #
            #   @param rollover_fraction [Float, nil] Fraction of the created commit's unused balance that will roll over. Must be bet
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil] List of filters that determine what kind of customer usage draws down a commit o

            class Duration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   The length of time the created commit will be valid, starting from the end of
              #   the invoice's service period. Set to null to clear a previously configured
              #   duration.
              #
              #   @param unit [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration#unit
              module Unit
                extend MetronomeSDK::Internal::Type::Enum

                DAYS = :DAYS
                WEEKS = :WEEKS
                MONTHS = :MONTHS
                YEARS = :YEARS

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # Whether the created commits will be charged at commit rate or list rate. Set to
            # null to clear a previously configured rate type.
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration#discount_configuration
          class DiscountConfiguration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute cap
            #   Update the discount cap. Set to null to remove an existing cap.
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::Cap, nil]
            optional :cap,
                     -> {
                       MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::Cap
                     },
                     nil?: true

            # @!attribute payment_fraction
            #   The fraction of the original amount that the customer pays after applying the
            #   discount. Set to null to remove the discount fraction. For example, 0.85 means
            #   the customer pays 85% of the original amount (a 15% discount).
            #
            #   @return [Float, nil]
            optional :payment_fraction, Float, nil?: true

            # @!method initialize(cap: nil, payment_fraction: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration}
            #   for more details.
            #
            #   @param cap [MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::Cap, nil] Update the discount cap. Set to null to remove an existing cap.
            #
            #   @param payment_fraction [Float, nil] The fraction of the original amount that the customer pays after applying the di

            # @see MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration#cap
            class Cap < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount
              #   Accumulated spend ceiling above which the discount stops applying.
              #
              #   @return [Float]
              required :amount, Float

              # @!attribute spend_tracker_alias
              #   Alias of the spend tracker this cap is measured against.
              #
              #   @return [String]
              required :spend_tracker_alias, String

              # @!method initialize(amount:, spend_tracker_alias:)
              #   Update the discount cap. Set to null to remove an existing cap.
              #
              #   @param amount [Float] Accumulated spend ceiling above which the discount stops applying.
              #
              #   @param spend_tracker_alias [String] Alias of the spend tracker this cap is measured against.
            end
          end

          class ThresholdBalanceSpecifier < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute exclude
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude>]
            required :exclude,
                     -> do
                       MetronomeSDK::Internal::Type::ArrayOf[
                         MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude
                       ]
                     end

            # @!method initialize(exclude:)
            #   @param exclude [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude>]

            class Exclude < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute custom_field_filters
              #
              #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter>]
              required :custom_field_filters,
                       -> do
                         MetronomeSDK::Internal::Type::ArrayOf[
                           MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter
                         ]
                       end

              # @!method initialize(custom_field_filters:)
              #   @param custom_field_filters [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter>]

              class CustomFieldFilter < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute entity
                #
                #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity]
                required :entity,
                         enum: -> { MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity }

                # @!attribute key
                #
                #   @return [String]
                required :key, String

                # @!attribute value
                #
                #   @return [String]
                required :value, String

                # @!method initialize(entity:, key:, value:)
                #   @param entity [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity]
                #   @param key [String]
                #   @param value [String]

                # @see MetronomeSDK::Models::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter#entity
                module Entity
                  extend MetronomeSDK::Internal::Type::Enum

                  COMMIT = :Commit
                  CONTRACT_CREDIT = :ContractCredit
                  CONTRACT_CREDIT_OR_COMMIT = :ContractCreditOrCommit

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end
            end
          end
        end

        class UpdateRecurringCommit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute recurring_commit_id
          #
          #   @return [String]
          required :recurring_commit_id, String

          # @!attribute access_amount
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::AccessAmount, nil]
          optional :access_amount, -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::AccessAmount }

          # @!attribute ending_before
          #
          #   @return [Time, nil]
          optional :ending_before, Time, nil?: true

          # @!attribute invoice_amount
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::InvoiceAmount, nil]
          optional :invoice_amount,
                   -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::InvoiceAmount }

          # @!attribute proration_rounding
          #   If provided, updates the rounding config on the recurring commit. Set to null to
          #   clear rounding. Omit to leave unchanged.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding, nil]
          optional :proration_rounding,
                   -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding },
                   nil?: true

          # @!attribute rate_type
          #   If provided, updates the recurring commit to use the specified rate type when
          #   generating future commits.
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType }

          # @!method initialize(recurring_commit_id:, access_amount: nil, ending_before: nil, invoice_amount: nil, proration_rounding: nil, rate_type: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit} for more
          #   details.
          #
          #   @param recurring_commit_id [String]
          #
          #   @param access_amount [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::AccessAmount]
          #
          #   @param ending_before [Time, nil]
          #
          #   @param invoice_amount [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::InvoiceAmount]
          #
          #   @param proration_rounding [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding, nil] If provided, updates the rounding config on the recurring commit. Set to null to
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::RateType] If provided, updates the recurring commit to use the specified rate type when ge

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit#access_amount
          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute quantity
            #
            #   @return [Float, nil]
            optional :quantity, Float

            # @!attribute unit_price
            #
            #   @return [Float, nil]
            optional :unit_price, Float

            # @!method initialize(quantity: nil, unit_price: nil)
            #   @param quantity [Float]
            #   @param unit_price [Float]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit#invoice_amount
          class InvoiceAmount < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute quantity
            #
            #   @return [Float, nil]
            optional :quantity, Float

            # @!attribute unit_price
            #
            #   @return [Float, nil]
            optional :unit_price, Float

            # @!method initialize(quantity: nil, unit_price: nil)
            #   @param quantity [Float]
            #   @param unit_price [Float]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit#proration_rounding
          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access, nil]
            optional :access,
                     -> {
                       MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access
                     },
                     nil?: true

            # @!attribute invoice
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice, nil]
            optional :invoice,
                     -> {
                       MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice
                     },
                     nil?: true

            # @!method initialize(access: nil, invoice: nil)
            #   If provided, updates the rounding config on the recurring commit. Set to null to
            #   clear rounding. Omit to leave unchanged.
            #
            #   @param access [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access, nil]
            #   @param invoice [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice, nil]

            # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding#access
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
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod]

              # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access#rounding_method
              module RoundingMethod
                extend MetronomeSDK::Internal::Type::Enum

                HALF_UP = :HALF_UP
                FLOOR = :FLOOR
                CEILING = :CEILING

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding#invoice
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
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod]

              # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice#rounding_method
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

          # If provided, updates the recurring commit to use the specified rate type when
          # generating future commits.
          #
          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCommit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            LIST_RATE = :LIST_RATE
            COMMIT_RATE = :COMMIT_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class UpdateRecurringCredit < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute recurring_credit_id
          #
          #   @return [String]
          required :recurring_credit_id, String

          # @!attribute access_amount
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::AccessAmount, nil]
          optional :access_amount, -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::AccessAmount }

          # @!attribute ending_before
          #
          #   @return [Time, nil]
          optional :ending_before, Time, nil?: true

          # @!attribute proration_rounding
          #   If provided, updates the rounding config on the recurring credit. Set to null to
          #   clear rounding. Omit to leave unchanged.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding, nil]
          optional :proration_rounding,
                   -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding },
                   nil?: true

          # @!attribute rate_type
          #   If provided, updates the recurring credit to use the specified rate type when
          #   generating future credits.
          #
          #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::RateType, nil]
          optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType }

          # @!method initialize(recurring_credit_id:, access_amount: nil, ending_before: nil, proration_rounding: nil, rate_type: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit} for more
          #   details.
          #
          #   @param recurring_credit_id [String]
          #
          #   @param access_amount [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::AccessAmount]
          #
          #   @param ending_before [Time, nil]
          #
          #   @param proration_rounding [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding, nil] If provided, updates the rounding config on the recurring credit. Set to null to
          #
          #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::RateType] If provided, updates the recurring credit to use the specified rate type when ge

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit#access_amount
          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute quantity
            #
            #   @return [Float, nil]
            optional :quantity, Float

            # @!attribute unit_price
            #
            #   @return [Float, nil]
            optional :unit_price, Float

            # @!method initialize(quantity: nil, unit_price: nil)
            #   @param quantity [Float]
            #   @param unit_price [Float]
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit#proration_rounding
          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute access
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access, nil]
            optional :access,
                     -> {
                       MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access
                     },
                     nil?: true

            # @!method initialize(access: nil)
            #   If provided, updates the rounding config on the recurring credit. Set to null to
            #   clear rounding. Omit to leave unchanged.
            #
            #   @param access [MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access, nil]

            # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding#access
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
              #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod]
              required :rounding_method,
                       enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod }

              # @!method initialize(decimal_places:, rounding_method:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access}
              #   for more details.
              #
              #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
              #
              #   @param rounding_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod]

              # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access#rounding_method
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

          # If provided, updates the recurring credit to use the specified rate type when
          # generating future credits.
          #
          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateRecurringCredit#rate_type
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            LIST_RATE = :LIST_RATE
            COMMIT_RATE = :COMMIT_RATE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class UpdateScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute scheduled_charge_id
          #
          #   @return [String]
          required :scheduled_charge_id, String

          # @!attribute invoice_schedule
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule, nil]
          optional :invoice_schedule,
                   -> { MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule }

          # @!attribute netsuite_sales_order_id
          #
          #   @return [String, nil]
          optional :netsuite_sales_order_id, String, nil?: true

          # @!method initialize(scheduled_charge_id:, invoice_schedule: nil, netsuite_sales_order_id: nil)
          #   @param scheduled_charge_id [String]
          #   @param invoice_schedule [MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule]
          #   @param netsuite_sales_order_id [String, nil]

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge#invoice_schedule
          class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute add_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::AddScheduleItem>, nil]
            optional :add_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::AddScheduleItem] }

            # @!attribute quantity_to_fiat_conversion_rate
            #   Updated fiat minor units (for example, USD cents) charged per unused native
            #   unit. Omit to retain the current rate when editing quantity or dates. Only
            #   supported for quantity postpaid commits; omit invoice item amounts, quantities,
            #   and unit prices.
            #
            #   @return [Float, nil]
            optional :quantity_to_fiat_conversion_rate, Float

            # @!attribute remove_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::RemoveScheduleItem>, nil]
            optional :remove_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::RemoveScheduleItem] }

            # @!attribute update_schedule_items
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::UpdateScheduleItem>, nil]
            optional :update_schedule_items,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::UpdateScheduleItem] }

            # @!method initialize(add_schedule_items: nil, quantity_to_fiat_conversion_rate: nil, remove_schedule_items: nil, update_schedule_items: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule}
            #   for more details.
            #
            #   @param add_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::AddScheduleItem>]
            #
            #   @param quantity_to_fiat_conversion_rate [Float] Updated fiat minor units (for example, USD cents) charged per unused native unit
            #
            #   @param remove_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::RemoveScheduleItem>]
            #
            #   @param update_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::UpdateScheduleItem>]

            class AddScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute timestamp
              #
              #   @return [Time]
              required :timestamp, Time

              # @!attribute amount
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute unit_price
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(timestamp:, amount: nil, quantity: nil, unit_price: nil)
              #   @param timestamp [Time]
              #   @param amount [Float]
              #   @param quantity [Float]
              #   @param unit_price [Float]
            end

            class RemoveScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute id
              #
              #   @return [String]
              required :id, String

              # @!method initialize(id:)
              #   @param id [String]
            end

            class UpdateScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute id
              #
              #   @return [String]
              required :id, String

              # @!attribute amount
              #
              #   @return [Float, nil]
              optional :amount, Float

              # @!attribute quantity
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!attribute timestamp
              #
              #   @return [Time, nil]
              optional :timestamp, Time

              # @!attribute unit_price
              #
              #   @return [Float, nil]
              optional :unit_price, Float

              # @!method initialize(id:, amount: nil, quantity: nil, timestamp: nil, unit_price: nil)
              #   @param id [String]
              #   @param amount [Float]
              #   @param quantity [Float]
              #   @param timestamp [Time]
              #   @param unit_price [Float]
            end
          end
        end

        class UpdateSpendThresholdConfiguration < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute commit
          #
          #   @return [MetronomeSDK::Models::UpdateBaseThresholdCommit, nil]
          optional :commit, -> { MetronomeSDK::UpdateBaseThresholdCommit }

          # @!attribute discount_configuration
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration, nil]
          optional :discount_configuration,
                   -> {
                     MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration
                   },
                   nil?: true

          # @!attribute is_enabled
          #   When set to false, the contract will not be evaluated against the
          #   threshold_amount. Toggling to true will result an immediate evaluation,
          #   regardless of prior state.
          #
          #   @return [Boolean, nil]
          optional :is_enabled, MetronomeSDK::Internal::Type::Boolean

          # @!attribute payment_gate_config
          #
          #   @return [MetronomeSDK::Models::PaymentGateConfigV2, nil]
          optional :payment_gate_config, -> { MetronomeSDK::PaymentGateConfigV2 }

          # @!attribute threshold_amount
          #   Specify the threshold amount for the contract. Each time the contract's usage
          #   hits this amount, a threshold charge will be initiated.
          #
          #   @return [Float, nil]
          optional :threshold_amount, Float

          # @!method initialize(commit: nil, discount_configuration: nil, is_enabled: nil, payment_gate_config: nil, threshold_amount: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration}
          #   for more details.
          #
          #   @param commit [MetronomeSDK::Models::UpdateBaseThresholdCommit]
          #
          #   @param discount_configuration [MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration, nil]
          #
          #   @param is_enabled [Boolean] When set to false, the contract will not be evaluated against the threshold_amou
          #
          #   @param payment_gate_config [MetronomeSDK::Models::PaymentGateConfigV2]
          #
          #   @param threshold_amount [Float] Specify the threshold amount for the contract. Each time the contract's usage hi

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration#discount_configuration
          class DiscountConfiguration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute cap
            #   Update the discount cap. Set to null to remove an existing cap.
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::Cap, nil]
            optional :cap,
                     -> {
                       MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::Cap
                     },
                     nil?: true

            # @!attribute payment_fraction
            #   The fraction of the original amount that the customer pays after applying the
            #   discount. Set to null to remove the discount fraction. For example, 0.85 means
            #   the customer pays 85% of the original amount (a 15% discount).
            #
            #   @return [Float, nil]
            optional :payment_fraction, Float, nil?: true

            # @!method initialize(cap: nil, payment_fraction: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration}
            #   for more details.
            #
            #   @param cap [MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::Cap, nil] Update the discount cap. Set to null to remove an existing cap.
            #
            #   @param payment_fraction [Float, nil] The fraction of the original amount that the customer pays after applying the di

            # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration#cap
            class Cap < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute amount
              #   Accumulated spend ceiling above which the discount stops applying.
              #
              #   @return [Float]
              required :amount, Float

              # @!attribute spend_tracker_alias
              #   Alias of the spend tracker this cap is measured against.
              #
              #   @return [String]
              required :spend_tracker_alias, String

              # @!method initialize(amount:, spend_tracker_alias:)
              #   Update the discount cap. Set to null to remove an existing cap.
              #
              #   @param amount [Float] Accumulated spend ceiling above which the discount stops applying.
              #
              #   @param spend_tracker_alias [String] Alias of the spend tracker this cap is measured against.
            end
          end
        end

        class UpdateSubscription < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute subscription_id
          #
          #   @return [String]
          required :subscription_id, String

          # @!attribute ending_before
          #
          #   @return [Time, nil]
          optional :ending_before, Time, nil?: true

          # @!attribute name
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute proration_rounding
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::ProrationRounding, nil]
          optional :proration_rounding,
                   -> { MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding },
                   nil?: true

          # @!attribute quantity_management_mode_update
          #   Update the subscription's quantity management mode from QUANTITY_ONLY to
          #   SEAT_BASED with the provided seat_group_key.
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate, nil]
          optional :quantity_management_mode_update,
                   -> { MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate }

          # @!attribute quantity_updates
          #   Quantity changes are applied on the effective date based on the order which they
          #   are sent. For example, if I scheduled the quantity to be 12 on May 21 and then
          #   scheduled a quantity delta change of -1, the result from that day would be 11.
          #
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityUpdate>, nil]
          optional :quantity_updates,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityUpdate] }

          # @!attribute seat_updates
          #
          #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates, nil]
          optional :seat_updates, -> { MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates }

          # @!method initialize(subscription_id:, ending_before: nil, name: nil, proration_rounding: nil, quantity_management_mode_update: nil, quantity_updates: nil, seat_updates: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription} for more
          #   details.
          #
          #   @param subscription_id [String]
          #
          #   @param ending_before [Time, nil]
          #
          #   @param name [String]
          #
          #   @param proration_rounding [MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::ProrationRounding, nil]
          #
          #   @param quantity_management_mode_update [MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate] Update the subscription's quantity management mode from QUANTITY_ONLY to SEAT_BA
          #
          #   @param quantity_updates [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityUpdate>] Quantity changes are applied on the effective date based on the order which they
          #
          #   @param seat_updates [MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates]

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription#proration_rounding
          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute decimal_places
            #   Number of decimal places to round to. Applied directly to the stored monetary
            #   representation. Negative values round to powers of 10 (e.g., -2 rounds to
            #   nearest 100 in the stored unit).
            #
            #   @return [Float]
            required :decimal_places, Float

            # @!attribute rounding_method
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod]
            required :rounding_method,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod }

            # @!method initialize(decimal_places:, rounding_method:)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::ProrationRounding}
            #   for more details.
            #
            #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
            #
            #   @param rounding_method [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod]

            # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::ProrationRounding#rounding_method
            module RoundingMethod
              extend MetronomeSDK::Internal::Type::Enum

              HALF_UP = :HALF_UP
              FLOOR = :FLOOR
              CEILING = :CEILING

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription#quantity_management_mode_update
          class QuantityManagementModeUpdate < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute quantity_management_mode
            #
            #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode]
            required :quantity_management_mode,
                     enum: -> { MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode }

            # @!attribute seat_config
            #
            #   @return [MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::SeatConfig]
            required :seat_config,
                     -> { MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::SeatConfig }

            # @!method initialize(quantity_management_mode:, seat_config:)
            #   Update the subscription's quantity management mode from QUANTITY_ONLY to
            #   SEAT_BASED with the provided seat_group_key.
            #
            #   @param quantity_management_mode [Symbol, MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode]
            #   @param seat_config [MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::SeatConfig]

            # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate#quantity_management_mode
            module QuantityManagementMode
              extend MetronomeSDK::Internal::Type::Enum

              SEAT_BASED = :SEAT_BASED

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate#seat_config
            class SeatConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute seat_group_key
              #
              #   @return [String]
              required :seat_group_key, String

              # @!method initialize(seat_group_key:)
              #   @param seat_group_key [String]
            end
          end

          class QuantityUpdate < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute starting_at
            #
            #   @return [Time]
            required :starting_at, Time

            # @!attribute quantity
            #   The new quantity for the subscription. Must be provided if quantity_delta is not
            #   provided. Must be non-negative.
            #
            #   @return [Float, nil]
            optional :quantity, Float

            # @!attribute quantity_delta
            #   The delta to add to the subscription's quantity. Must be provided if quantity is
            #   not provided. Can't be zero. It also can't result in a negative quantity on the
            #   subscription.
            #
            #   @return [Float, nil]
            optional :quantity_delta, Float

            # @!method initialize(starting_at:, quantity: nil, quantity_delta: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::QuantityUpdate}
            #   for more details.
            #
            #   @param starting_at [Time]
            #
            #   @param quantity [Float] The new quantity for the subscription. Must be provided if quantity_delta is not
            #
            #   @param quantity_delta [Float] The delta to add to the subscription's quantity. Must be provided if quantity is
          end

          # @see MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription#seat_updates
          class SeatUpdates < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute add_seat_ids
            #   Adds seat IDs to the subscription. If there are unassigned seats, the new seat
            #   IDs will fill these unassigned seats and not increase the total subscription
            #   quantity. Otherwise, if there are more new seat IDs than unassigned seats, the
            #   total subscription quantity will increase.
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddSeatID>, nil]
            optional :add_seat_ids,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddSeatID] }

            # @!attribute add_unassigned_seats
            #   Adds unassigned seats to the subscription. This will increase the total
            #   subscription quantity.
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat>, nil]
            optional :add_unassigned_seats,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat] }

            # @!attribute remove_seat_ids
            #   Removes seat IDs from the subscription, if possible. If a seat ID is removed,
            #   the total subscription quantity will decrease. Otherwise, if the seat ID is not
            #   found on the subscription, this is a no-op.
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveSeatID>, nil]
            optional :remove_seat_ids,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveSeatID] }

            # @!attribute remove_unassigned_seats
            #   Removes unassigned seats from the subscription. This will decrease the total
            #   subscription quantity if there are are unassigned seats.
            #
            #   @return [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat>, nil]
            optional :remove_unassigned_seats,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat] }

            # @!method initialize(add_seat_ids: nil, add_unassigned_seats: nil, remove_seat_ids: nil, remove_unassigned_seats: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates}
            #   for more details.
            #
            #   @param add_seat_ids [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddSeatID>] Adds seat IDs to the subscription. If there are unassigned seats, the new seat
            #
            #   @param add_unassigned_seats [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat>] Adds unassigned seats to the subscription. This will increase the total subscrip
            #
            #   @param remove_seat_ids [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveSeatID>] Removes seat IDs from the subscription, if possible. If a seat ID is removed, t
            #
            #   @param remove_unassigned_seats [Array<MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat>] Removes unassigned seats from the subscription. This will decrease the total sub

            class AddSeatID < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute seat_ids
              #
              #   @return [Array<String>]
              required :seat_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute starting_at
              #   Assigned seats will be added/removed starting at this date.
              #
              #   @return [Time]
              required :starting_at, Time

              # @!method initialize(seat_ids:, starting_at:)
              #   @param seat_ids [Array<String>]
              #
              #   @param starting_at [Time] Assigned seats will be added/removed starting at this date.
            end

            class AddUnassignedSeat < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute quantity
              #   The number of unassigned seats on the subscription will increase/decrease by
              #   this delta. Must be greater than 0.
              #
              #   @return [Float]
              required :quantity, Float

              # @!attribute starting_at
              #   Unassigned seats will be updated starting at this date.
              #
              #   @return [Time]
              required :starting_at, Time

              # @!method initialize(quantity:, starting_at:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat}
              #   for more details.
              #
              #   @param quantity [Float] The number of unassigned seats on the subscription will increase/decrease by thi
              #
              #   @param starting_at [Time] Unassigned seats will be updated starting at this date.
            end

            class RemoveSeatID < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute seat_ids
              #
              #   @return [Array<String>]
              required :seat_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute starting_at
              #   Assigned seats will be added/removed starting at this date.
              #
              #   @return [Time]
              required :starting_at, Time

              # @!method initialize(seat_ids:, starting_at:)
              #   @param seat_ids [Array<String>]
              #
              #   @param starting_at [Time] Assigned seats will be added/removed starting at this date.
            end

            class RemoveUnassignedSeat < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute quantity
              #   The number of unassigned seats on the subscription will increase/decrease by
              #   this delta. Must be greater than 0.
              #
              #   @return [Float]
              required :quantity, Float

              # @!attribute starting_at
              #   Unassigned seats will be updated starting at this date.
              #
              #   @return [Time]
              required :starting_at, Time

              # @!method initialize(quantity:, starting_at:)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat}
              #   for more details.
              #
              #   @param quantity [Float] The number of unassigned seats on the subscription will increase/decrease by thi
              #
              #   @param starting_at [Time] Unassigned seats will be updated starting at this date.
            end
          end
        end
      end
    end
  end
end
