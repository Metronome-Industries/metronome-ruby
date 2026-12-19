# typed: strong

module MetronomeSDK
  module Models
    module V2
      class ContractEditParams < MetronomeSDK::Internal::Type::BaseModel
        extend MetronomeSDK::Internal::Type::RequestParameters::Converter
        include MetronomeSDK::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::V2::ContractEditParams,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # ID of the contract being edited
        sig { returns(String) }
        attr_accessor :contract_id

        # ID of the customer whose contract is being edited
        sig { returns(String) }
        attr_accessor :customer_id

        # Update the billing provider configuration on the contract.
        sig do
          returns(
            T.nilable(
              MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate
            )
          )
        end
        attr_reader :add_billing_provider_configuration_update

        sig do
          params(
            add_billing_provider_configuration_update:
              MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::OrHash
          ).void
        end
        attr_writer :add_billing_provider_configuration_update

        sig do
          returns(
            T.nilable(T::Array[MetronomeSDK::V2::ContractEditParams::AddCommit])
          )
        end
        attr_reader :add_commits

        sig do
          params(
            add_commits:
              T::Array[MetronomeSDK::V2::ContractEditParams::AddCommit::OrHash]
          ).void
        end
        attr_writer :add_commits

        sig do
          returns(
            T.nilable(T::Array[MetronomeSDK::V2::ContractEditParams::AddCredit])
          )
        end
        attr_reader :add_credits

        sig do
          params(
            add_credits:
              T::Array[MetronomeSDK::V2::ContractEditParams::AddCredit::OrHash]
          ).void
        end
        attr_writer :add_credits

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::AddDiscount]
            )
          )
        end
        attr_reader :add_discounts

        sig do
          params(
            add_discounts:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddDiscount::OrHash
              ]
          ).void
        end
        attr_writer :add_discounts

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::AddOverride]
            )
          )
        end
        attr_reader :add_overrides

        sig do
          params(
            add_overrides:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddOverride::OrHash
              ]
          ).void
        end
        attr_writer :add_overrides

        sig do
          returns(
            T.nilable(MetronomeSDK::PrepaidBalanceThresholdConfigurationV2)
          )
        end
        attr_reader :add_prepaid_balance_threshold_configuration

        sig do
          params(
            add_prepaid_balance_threshold_configuration:
              MetronomeSDK::PrepaidBalanceThresholdConfigurationV2::OrHash
          ).void
        end
        attr_writer :add_prepaid_balance_threshold_configuration

        # This field's availability is dependent on your client's configuration.
        sig do
          returns(
            T.nilable(
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddProfessionalService
              ]
            )
          )
        end
        attr_reader :add_professional_services

        sig do
          params(
            add_professional_services:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddProfessionalService::OrHash
              ]
          ).void
        end
        attr_writer :add_professional_services

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::AddRecurringCommit]
            )
          )
        end
        attr_reader :add_recurring_commits

        sig do
          params(
            add_recurring_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::OrHash
              ]
          ).void
        end
        attr_writer :add_recurring_commits

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::AddRecurringCredit]
            )
          )
        end
        attr_reader :add_recurring_credits

        sig do
          params(
            add_recurring_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::OrHash
              ]
          ).void
        end
        attr_writer :add_recurring_credits

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty]
            )
          )
        end
        attr_reader :add_reseller_royalties

        sig do
          params(
            add_reseller_royalties:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::OrHash
              ]
          ).void
        end
        attr_writer :add_reseller_royalties

        # Update the revenue system configuration on the contract. Currently only supports
        # adding a revenue system configuration to a contract that does not already have
        # one.
        sig do
          returns(
            T.nilable(
              MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate
            )
          )
        end
        attr_reader :add_revenue_system_configuration_update

        sig do
          params(
            add_revenue_system_configuration_update:
              MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::OrHash
          ).void
        end
        attr_writer :add_revenue_system_configuration_update

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::AddScheduledCharge]
            )
          )
        end
        attr_reader :add_scheduled_charges

        sig do
          params(
            add_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::OrHash
              ]
          ).void
        end
        attr_writer :add_scheduled_charges

        sig { returns(T.nilable(MetronomeSDK::SpendThresholdConfigurationV2)) }
        attr_reader :add_spend_threshold_configuration

        sig do
          params(
            add_spend_threshold_configuration:
              MetronomeSDK::SpendThresholdConfigurationV2::OrHash
          ).void
        end
        attr_writer :add_spend_threshold_configuration

        # Spend trackers to add to this contract. Aliases must be unique within a
        # contract.
        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::AddSpendTracker]
            )
          )
        end
        attr_reader :add_spend_trackers

        sig do
          params(
            add_spend_trackers:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddSpendTracker::OrHash
              ]
          ).void
        end
        attr_writer :add_spend_trackers

        # Optional list of
        # [subscriptions](https://docs.metronome.com/manage-product-access/create-subscription/)
        # to add to the contract.
        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::AddSubscription]
            )
          )
        end
        attr_reader :add_subscriptions

        sig do
          params(
            add_subscriptions:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddSubscription::OrHash
              ]
          ).void
        end
        attr_writer :add_subscriptions

        # If true, allows setting the contract end date earlier than the end_timestamp of
        # existing finalized invoices. Finalized invoices will be unchanged; if you want
        # to incorporate the new end date, you can void and regenerate finalized usage
        # invoices. Defaults to true.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :allow_contract_ending_before_finalized_invoice

        sig do
          params(
            allow_contract_ending_before_finalized_invoice: T::Boolean
          ).void
        end
        attr_writer :allow_contract_ending_before_finalized_invoice

        # If true, `update_contract_end_date` may fall off an hour boundary (e.g. 1:30
        # instead of 1:00). Defaults to false, which requires it to be on an hour
        # boundary.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :allow_subhour_alignment

        sig { params(allow_subhour_alignment: T::Boolean).void }
        attr_writer :allow_subhour_alignment

        # IDs of commits to archive
        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::ArchiveCommit]
            )
          )
        end
        attr_reader :archive_commits

        sig do
          params(
            archive_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveCommit::OrHash
              ]
          ).void
        end
        attr_writer :archive_commits

        # IDs of credits to archive
        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::ArchiveCredit]
            )
          )
        end
        attr_reader :archive_credits

        sig do
          params(
            archive_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveCredit::OrHash
              ]
          ).void
        end
        attr_writer :archive_credits

        # IDs of scheduled charges to archive
        sig do
          returns(
            T.nilable(
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveScheduledCharge
              ]
            )
          )
        end
        attr_reader :archive_scheduled_charges

        sig do
          params(
            archive_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveScheduledCharge::OrHash
              ]
          ).void
        end
        attr_writer :archive_scheduled_charges

        # Aliases of spend trackers to archive.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :archive_spend_trackers

        sig { params(archive_spend_trackers: T::Array[String]).void }
        attr_writer :archive_spend_trackers

        # IDs of overrides to remove
        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::RemoveOverride]
            )
          )
        end
        attr_reader :remove_overrides

        sig do
          params(
            remove_overrides:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::RemoveOverride::OrHash
              ]
          ).void
        end
        attr_writer :remove_overrides

        # Optional uniqueness key to prevent duplicate contract edits.
        sig { returns(T.nilable(String)) }
        attr_reader :uniqueness_key

        sig { params(uniqueness_key: String).void }
        attr_writer :uniqueness_key

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::UpdateCommit]
            )
          )
        end
        attr_reader :update_commits

        sig do
          params(
            update_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::OrHash
              ]
          ).void
        end
        attr_writer :update_commits

        # RFC 3339 timestamp indicating when the contract will end (exclusive).
        sig { returns(T.nilable(Time)) }
        attr_accessor :update_contract_end_date

        # Value to update the contract name to. If not provided, the contract name will
        # remain unchanged.
        sig { returns(T.nilable(String)) }
        attr_accessor :update_contract_name

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::UpdateCredit]
            )
          )
        end
        attr_reader :update_credits

        sig do
          params(
            update_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::OrHash
              ]
          ).void
        end
        attr_writer :update_credits

        # Number of days after issuance of invoice after which the invoice is due (e.g.
        # Net 30).
        sig { returns(T.nilable(Float)) }
        attr_accessor :update_net_payment_terms_days

        sig do
          returns(
            T.nilable(
              MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration
            )
          )
        end
        attr_reader :update_prepaid_balance_threshold_configuration

        sig do
          params(
            update_prepaid_balance_threshold_configuration:
              MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::OrHash
          ).void
        end
        attr_writer :update_prepaid_balance_threshold_configuration

        # Edits to these recurring commits will only affect commits whose access schedules
        # has not started. Expired commits, and commits with an active access schedule
        # will remain unchanged.
        sig do
          returns(
            T.nilable(
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit
              ]
            )
          )
        end
        attr_reader :update_recurring_commits

        sig do
          params(
            update_recurring_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::OrHash
              ]
          ).void
        end
        attr_writer :update_recurring_commits

        # Edits to these recurring credits will only affect credits whose access schedules
        # has not started. Expired credits, and credits with an active access schedule
        # will remain unchanged.
        sig do
          returns(
            T.nilable(
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit
              ]
            )
          )
        end
        attr_reader :update_recurring_credits

        sig do
          params(
            update_recurring_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::OrHash
              ]
          ).void
        end
        attr_writer :update_recurring_credits

        sig do
          returns(
            T.nilable(
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge
              ]
            )
          )
        end
        attr_reader :update_scheduled_charges

        sig do
          params(
            update_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::OrHash
              ]
          ).void
        end
        attr_writer :update_scheduled_charges

        sig do
          returns(
            T.nilable(
              MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration
            )
          )
        end
        attr_reader :update_spend_threshold_configuration

        sig do
          params(
            update_spend_threshold_configuration:
              MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::OrHash
          ).void
        end
        attr_writer :update_spend_threshold_configuration

        # Optional list of subscriptions to update.
        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V2::ContractEditParams::UpdateSubscription]
            )
          )
        end
        attr_reader :update_subscriptions

        sig do
          params(
            update_subscriptions:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::OrHash
              ]
          ).void
        end
        attr_writer :update_subscriptions

        sig do
          params(
            contract_id: String,
            customer_id: String,
            add_billing_provider_configuration_update:
              MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::OrHash,
            add_commits:
              T::Array[MetronomeSDK::V2::ContractEditParams::AddCommit::OrHash],
            add_credits:
              T::Array[MetronomeSDK::V2::ContractEditParams::AddCredit::OrHash],
            add_discounts:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddDiscount::OrHash
              ],
            add_overrides:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddOverride::OrHash
              ],
            add_prepaid_balance_threshold_configuration:
              MetronomeSDK::PrepaidBalanceThresholdConfigurationV2::OrHash,
            add_professional_services:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddProfessionalService::OrHash
              ],
            add_recurring_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::OrHash
              ],
            add_recurring_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::OrHash
              ],
            add_reseller_royalties:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::OrHash
              ],
            add_revenue_system_configuration_update:
              MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::OrHash,
            add_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::OrHash
              ],
            add_spend_threshold_configuration:
              MetronomeSDK::SpendThresholdConfigurationV2::OrHash,
            add_spend_trackers:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddSpendTracker::OrHash
              ],
            add_subscriptions:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddSubscription::OrHash
              ],
            allow_contract_ending_before_finalized_invoice: T::Boolean,
            allow_subhour_alignment: T::Boolean,
            archive_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveCommit::OrHash
              ],
            archive_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveCredit::OrHash
              ],
            archive_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveScheduledCharge::OrHash
              ],
            archive_spend_trackers: T::Array[String],
            remove_overrides:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::RemoveOverride::OrHash
              ],
            uniqueness_key: String,
            update_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::OrHash
              ],
            update_contract_end_date: T.nilable(Time),
            update_contract_name: T.nilable(String),
            update_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::OrHash
              ],
            update_net_payment_terms_days: T.nilable(Float),
            update_prepaid_balance_threshold_configuration:
              MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::OrHash,
            update_recurring_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::OrHash
              ],
            update_recurring_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::OrHash
              ],
            update_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::OrHash
              ],
            update_spend_threshold_configuration:
              MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::OrHash,
            update_subscriptions:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::OrHash
              ],
            request_options: MetronomeSDK::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the contract being edited
          contract_id:,
          # ID of the customer whose contract is being edited
          customer_id:,
          # Update the billing provider configuration on the contract.
          add_billing_provider_configuration_update: nil,
          add_commits: nil,
          add_credits: nil,
          add_discounts: nil,
          add_overrides: nil,
          add_prepaid_balance_threshold_configuration: nil,
          # This field's availability is dependent on your client's configuration.
          add_professional_services: nil,
          add_recurring_commits: nil,
          add_recurring_credits: nil,
          add_reseller_royalties: nil,
          # Update the revenue system configuration on the contract. Currently only supports
          # adding a revenue system configuration to a contract that does not already have
          # one.
          add_revenue_system_configuration_update: nil,
          add_scheduled_charges: nil,
          add_spend_threshold_configuration: nil,
          # Spend trackers to add to this contract. Aliases must be unique within a
          # contract.
          add_spend_trackers: nil,
          # Optional list of
          # [subscriptions](https://docs.metronome.com/manage-product-access/create-subscription/)
          # to add to the contract.
          add_subscriptions: nil,
          # If true, allows setting the contract end date earlier than the end_timestamp of
          # existing finalized invoices. Finalized invoices will be unchanged; if you want
          # to incorporate the new end date, you can void and regenerate finalized usage
          # invoices. Defaults to true.
          allow_contract_ending_before_finalized_invoice: nil,
          # If true, `update_contract_end_date` may fall off an hour boundary (e.g. 1:30
          # instead of 1:00). Defaults to false, which requires it to be on an hour
          # boundary.
          allow_subhour_alignment: nil,
          # IDs of commits to archive
          archive_commits: nil,
          # IDs of credits to archive
          archive_credits: nil,
          # IDs of scheduled charges to archive
          archive_scheduled_charges: nil,
          # Aliases of spend trackers to archive.
          archive_spend_trackers: nil,
          # IDs of overrides to remove
          remove_overrides: nil,
          # Optional uniqueness key to prevent duplicate contract edits.
          uniqueness_key: nil,
          update_commits: nil,
          # RFC 3339 timestamp indicating when the contract will end (exclusive).
          update_contract_end_date: nil,
          # Value to update the contract name to. If not provided, the contract name will
          # remain unchanged.
          update_contract_name: nil,
          update_credits: nil,
          # Number of days after issuance of invoice after which the invoice is due (e.g.
          # Net 30).
          update_net_payment_terms_days: nil,
          update_prepaid_balance_threshold_configuration: nil,
          # Edits to these recurring commits will only affect commits whose access schedules
          # has not started. Expired commits, and commits with an active access schedule
          # will remain unchanged.
          update_recurring_commits: nil,
          # Edits to these recurring credits will only affect credits whose access schedules
          # has not started. Expired credits, and credits with an active access schedule
          # will remain unchanged.
          update_recurring_credits: nil,
          update_scheduled_charges: nil,
          update_spend_threshold_configuration: nil,
          # Optional list of subscriptions to update.
          update_subscriptions: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              contract_id: String,
              customer_id: String,
              add_billing_provider_configuration_update:
                MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate,
              add_commits:
                T::Array[MetronomeSDK::V2::ContractEditParams::AddCommit],
              add_credits:
                T::Array[MetronomeSDK::V2::ContractEditParams::AddCredit],
              add_discounts:
                T::Array[MetronomeSDK::V2::ContractEditParams::AddDiscount],
              add_overrides:
                T::Array[MetronomeSDK::V2::ContractEditParams::AddOverride],
              add_prepaid_balance_threshold_configuration:
                MetronomeSDK::PrepaidBalanceThresholdConfigurationV2,
              add_professional_services:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddProfessionalService
                ],
              add_recurring_commits:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit
                ],
              add_recurring_credits:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit
                ],
              add_reseller_royalties:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty
                ],
              add_revenue_system_configuration_update:
                MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate,
              add_scheduled_charges:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddScheduledCharge
                ],
              add_spend_threshold_configuration:
                MetronomeSDK::SpendThresholdConfigurationV2,
              add_spend_trackers:
                T::Array[MetronomeSDK::V2::ContractEditParams::AddSpendTracker],
              add_subscriptions:
                T::Array[MetronomeSDK::V2::ContractEditParams::AddSubscription],
              allow_contract_ending_before_finalized_invoice: T::Boolean,
              allow_subhour_alignment: T::Boolean,
              archive_commits:
                T::Array[MetronomeSDK::V2::ContractEditParams::ArchiveCommit],
              archive_credits:
                T::Array[MetronomeSDK::V2::ContractEditParams::ArchiveCredit],
              archive_scheduled_charges:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::ArchiveScheduledCharge
                ],
              archive_spend_trackers: T::Array[String],
              remove_overrides:
                T::Array[MetronomeSDK::V2::ContractEditParams::RemoveOverride],
              uniqueness_key: String,
              update_commits:
                T::Array[MetronomeSDK::V2::ContractEditParams::UpdateCommit],
              update_contract_end_date: T.nilable(Time),
              update_contract_name: T.nilable(String),
              update_credits:
                T::Array[MetronomeSDK::V2::ContractEditParams::UpdateCredit],
              update_net_payment_terms_days: T.nilable(Float),
              update_prepaid_balance_threshold_configuration:
                MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration,
              update_recurring_commits:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit
                ],
              update_recurring_credits:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit
                ],
              update_scheduled_charges:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge
                ],
              update_spend_threshold_configuration:
                MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration,
              update_subscriptions:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription
                ],
              request_options: MetronomeSDK::RequestOptions
            }
          )
        end
        def to_hash
        end

        class AddBillingProviderConfigurationUpdate < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration
            )
          end
          attr_reader :billing_provider_configuration

          sig do
            params(
              billing_provider_configuration:
                MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::OrHash
            ).void
          end
          attr_writer :billing_provider_configuration

          # Indicates when the billing provider will be active on the contract. Any charges
          # accrued during the schedule will be billed to the indicated billing provider.
          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule
            )
          end
          attr_reader :schedule

          sig do
            params(
              schedule:
                MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::OrHash
            ).void
          end
          attr_writer :schedule

          # Update the billing provider configuration on the contract.
          sig do
            params(
              billing_provider_configuration:
                MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::OrHash,
              schedule:
                MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            billing_provider_configuration:,
            # Indicates when the billing provider will be active on the contract. Any charges
            # accrued during the schedule will be billed to the indicated billing provider.
            schedule:
          )
          end

          sig do
            override.returns(
              {
                billing_provider_configuration:
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration,
                schedule:
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule
              }
            )
          end
          def to_hash
          end

          class BillingProviderConfiguration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::OrSymbol
                )
              )
            end
            attr_reader :billing_provider

            sig do
              params(
                billing_provider:
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::OrSymbol
              ).void
            end
            attr_writer :billing_provider

            sig { returns(T.nilable(String)) }
            attr_accessor :billing_provider_configuration_id

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod::OrSymbol
                )
              )
            end
            attr_reader :delivery_method

            sig do
              params(
                delivery_method:
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod::OrSymbol
              ).void
            end
            attr_writer :delivery_method

            sig do
              params(
                billing_provider:
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::OrSymbol,
                billing_provider_configuration_id: T.nilable(String),
                delivery_method:
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              billing_provider: nil,
              billing_provider_configuration_id: nil,
              delivery_method: nil
            )
            end

            sig do
              override.returns(
                {
                  billing_provider:
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::OrSymbol,
                  billing_provider_configuration_id: T.nilable(String),
                  delivery_method:
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod::OrSymbol
                }
              )
            end
            def to_hash
            end

            module BillingProvider
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AWS_MARKETPLACE =
                T.let(
                  :aws_marketplace,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )
              STRIPE =
                T.let(
                  :stripe,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )
              NETSUITE =
                T.let(
                  :netsuite,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )
              CUSTOM =
                T.let(
                  :custom,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )
              AZURE_MARKETPLACE =
                T.let(
                  :azure_marketplace,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )
              QUICKBOOKS_ONLINE =
                T.let(
                  :quickbooks_online,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )
              WORKDAY =
                T.let(
                  :workday,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )
              GCP_MARKETPLACE =
                T.let(
                  :gcp_marketplace,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )
              METRONOME =
                T.let(
                  :metronome,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::BillingProvider::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            module DeliveryMethod
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DIRECT_TO_BILLING_PROVIDER =
                T.let(
                  :direct_to_billing_provider,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
                )
              AWS_SQS =
                T.let(
                  :aws_sqs,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
                )
              AWS_SNS =
                T.let(
                  :aws_sns,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::BillingProviderConfiguration::DeliveryMethod::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # When the billing provider update will take effect.
            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt::OrSymbol
              )
            end
            attr_accessor :effective_at

            # Indicates when the billing provider will be active on the contract. Any charges
            # accrued during the schedule will be billed to the indicated billing provider.
            sig do
              params(
                effective_at:
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # When the billing provider update will take effect.
              effective_at:
            )
            end

            sig do
              override.returns(
                {
                  effective_at:
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt::OrSymbol
                }
              )
            end
            def to_hash
            end

            # When the billing provider update will take effect.
            module EffectiveAt
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              START_OF_CURRENT_PERIOD =
                T.let(
                  :START_OF_CURRENT_PERIOD,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt::TaggedSymbol
                )
              START_OF_NEXT_PERIOD =
                T.let(
                  :START_OF_NEXT_PERIOD,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt::TaggedSymbol
                )
              TODAY =
                T.let(
                  :TODAY,
                  MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::Schedule::EffectiveAt::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class AddCommit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddCommit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :product_id

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddCommit::Type::OrSymbol
            )
          end
          attr_accessor :type

          # Required: Schedule for distributing the commit to the customer. For "POSTPAID"
          # commits only one schedule item is allowed. Spend access must match the invoice
          # total; quantity access specifies the committed quantity units.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule
              )
            )
          end
          attr_reader :access_schedule

          sig do
            params(
              access_schedule:
                MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::OrHash
            ).void
          end
          attr_writer :access_schedule

          # (DEPRECATED) Use access_schedule and invoice_schedule instead.
          sig { returns(T.nilable(Float)) }
          attr_reader :amount

          sig { params(amount: Float).void }
          attr_writer :amount

          # Which products the commit applies to. If applicable_product_ids,
          # applicable_product_tags or specifiers are not provided, the commit applies to
          # all products.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_ids

          sig { params(applicable_product_ids: T::Array[String]).void }
          attr_writer :applicable_product_ids

          # Which tags the commit applies to. If applicable_product_ids,
          # applicable_product_tags or specifiers are not provided, the commit applies to
          # all products.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_tags

          sig { params(applicable_product_tags: T::Array[String]).void }
          attr_writer :applicable_product_tags

          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :custom_fields

          sig { params(custom_fields: T::Hash[Symbol, String]).void }
          attr_writer :custom_fields

          # Used only in UI/API. It is not exposed to end customers.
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

          # Required for "POSTPAID" commits: one true-up invoice date at or after access
          # ends. Spend totals must match access; quantity commits require
          # quantity_to_fiat_conversion_rate and an explicit fiat invoice total equal to
          # access quantity times the conversion rate. Optional for "PREPAID" commits: if
          # not provided, this will be a "complimentary" commit with no invoice.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule
              )
            )
          end
          attr_reader :invoice_schedule

          sig do
            params(
              invoice_schedule:
                MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::OrHash
            ).void
          end
          attr_writer :invoice_schedule

          # displayed on invoices
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # This field's availability is dependent on your client's configuration.
          sig { returns(T.nilable(String)) }
          attr_reader :netsuite_sales_order_id

          sig { params(netsuite_sales_order_id: String).void }
          attr_writer :netsuite_sales_order_id

          # optionally payment gate this commit
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig
              )
            )
          end
          attr_reader :payment_gate_config

          sig do
            params(
              payment_gate_config:
                MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::OrHash
            ).void
          end
          attr_writer :payment_gate_config

          # If multiple commits are applicable, the one with the lower priority will apply
          # first. Defaults to 100 if not specified. To consume credits and commits in
          # earliest-expiration-first order, see
          # [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
          sig { returns(T.nilable(Float)) }
          attr_reader :priority

          sig { params(priority: Float).void }
          attr_writer :priority

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddCommit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V2::ContractEditParams::AddCommit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          # Fraction of unused segments that will be rolled over. Must be between 0 and 1.
          sig { returns(T.nilable(Float)) }
          attr_reader :rollover_fraction

          sig { params(rollover_fraction: Float).void }
          attr_writer :rollover_fraction

          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown. This field cannot
          # be used together with `applicable_product_ids` or `applicable_product_tags`.
          # Instead, to target usage by product or product tag, pass those values in the
          # body of `specifiers`.
          sig do
            returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifierInput]))
          end
          attr_reader :specifiers

          sig do
            params(
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash]
            ).void
          end
          attr_writer :specifiers

          # Optional attributes for spend tracker integration. Immutable after creation.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddCommit::SpendTrackerAttributes
              )
            )
          end
          attr_reader :spend_tracker_attributes

          sig do
            params(
              spend_tracker_attributes:
                MetronomeSDK::V2::ContractEditParams::AddCommit::SpendTrackerAttributes::OrHash
            ).void
          end
          attr_writer :spend_tracker_attributes

          # A temporary ID for the commit that can be used to reference the commit for
          # commit specific overrides.
          sig { returns(T.nilable(String)) }
          attr_reader :temporary_id

          sig { params(temporary_id: String).void }
          attr_writer :temporary_id

          sig do
            params(
              product_id: String,
              type:
                MetronomeSDK::V2::ContractEditParams::AddCommit::Type::OrSymbol,
              access_schedule:
                MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::OrHash,
              amount: Float,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration::OrHash,
              invoice_schedule:
                MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::OrHash,
              name: String,
              netsuite_sales_order_id: String,
              payment_gate_config:
                MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::OrHash,
              priority: Float,
              rate_type:
                MetronomeSDK::V2::ContractEditParams::AddCommit::RateType::OrSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash],
              spend_tracker_attributes:
                MetronomeSDK::V2::ContractEditParams::AddCommit::SpendTrackerAttributes::OrHash,
              temporary_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            product_id:,
            type:,
            # Required: Schedule for distributing the commit to the customer. For "POSTPAID"
            # commits only one schedule item is allowed. Spend access must match the invoice
            # total; quantity access specifies the committed quantity units.
            access_schedule: nil,
            # (DEPRECATED) Use access_schedule and invoice_schedule instead.
            amount: nil,
            # Which products the commit applies to. If applicable_product_ids,
            # applicable_product_tags or specifiers are not provided, the commit applies to
            # all products.
            applicable_product_ids: nil,
            # Which tags the commit applies to. If applicable_product_ids,
            # applicable_product_tags or specifiers are not provided, the commit applies to
            # all products.
            applicable_product_tags: nil,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # Used only in UI/API. It is not exposed to end customers.
            description: nil,
            # Optional configuration for commit hierarchy access control
            hierarchy_configuration: nil,
            # Required for "POSTPAID" commits: one true-up invoice date at or after access
            # ends. Spend totals must match access; quantity commits require
            # quantity_to_fiat_conversion_rate and an explicit fiat invoice total equal to
            # access quantity times the conversion rate. Optional for "PREPAID" commits: if
            # not provided, this will be a "complimentary" commit with no invoice.
            invoice_schedule: nil,
            # displayed on invoices
            name: nil,
            # This field's availability is dependent on your client's configuration.
            netsuite_sales_order_id: nil,
            # optionally payment gate this commit
            payment_gate_config: nil,
            # If multiple commits are applicable, the one with the lower priority will apply
            # first. Defaults to 100 if not specified. To consume credits and commits in
            # earliest-expiration-first order, see
            # [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
            priority: nil,
            rate_type: nil,
            # Fraction of unused segments that will be rolled over. Must be between 0 and 1.
            rollover_fraction: nil,
            # List of filters that determine what kind of customer usage draws down a commit
            # or credit. A customer's usage needs to meet the condition of at least one of the
            # specifiers to contribute to a commit's or credit's drawdown. This field cannot
            # be used together with `applicable_product_ids` or `applicable_product_tags`.
            # Instead, to target usage by product or product tag, pass those values in the
            # body of `specifiers`.
            specifiers: nil,
            # Optional attributes for spend tracker integration. Immutable after creation.
            spend_tracker_attributes: nil,
            # A temporary ID for the commit that can be used to reference the commit for
            # commit specific overrides.
            temporary_id: nil
          )
          end

          sig do
            override.returns(
              {
                product_id: String,
                type:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::Type::OrSymbol,
                access_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule,
                amount: Float,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                hierarchy_configuration:
                  MetronomeSDK::CommitHierarchyConfiguration,
                invoice_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule,
                name: String,
                netsuite_sales_order_id: String,
                payment_gate_config:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig,
                priority: Float,
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::RateType::OrSymbol,
                rollover_fraction: Float,
                specifiers: T::Array[MetronomeSDK::CommitSpecifierInput],
                spend_tracker_attributes:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::SpendTrackerAttributes,
                temporary_id: String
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
                  MetronomeSDK::V2::ContractEditParams::AddCommit::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PREPAID =
              T.let(
                :PREPAID,
                MetronomeSDK::V2::ContractEditParams::AddCommit::Type::TaggedSymbol
              )
            POSTPAID =
              T.let(
                :POSTPAID,
                MetronomeSDK::V2::ContractEditParams::AddCommit::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddCommit::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::ScheduleItem
                ]
              )
            end
            attr_accessor :schedule_items

            # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            # omitted.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType::OrSymbol
              ).void
            end
            attr_writer :access_type

            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # Required: Schedule for distributing the commit to the customer. For "POSTPAID"
            # commits only one schedule item is allowed. Spend access must match the invoice
            # total; quantity access specifies the committed quantity units.
            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::ScheduleItem::OrHash
                  ],
                access_type:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType::OrSymbol,
                credit_type_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              schedule_items:,
              # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
              # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
              # omitted.
              access_type: nil,
              credit_type_id: nil
            )
            end

            sig do
              override.returns(
                {
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::ScheduleItem
                    ],
                  access_type:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType::OrSymbol,
                  credit_type_id: String
                }
              )
            end
            def to_hash
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(Float) }
              attr_accessor :amount

              # RFC 3339 timestamp (exclusive)
              sig { returns(Time) }
              attr_accessor :ending_before

              # RFC 3339 timestamp (inclusive)
              sig { returns(Time) }
              attr_accessor :starting_at

              sig do
                params(
                  amount: Float,
                  ending_before: Time,
                  starting_at: Time
                ).returns(T.attached_class)
              end
              def self.new(
                amount:,
                # RFC 3339 timestamp (exclusive)
                ending_before:,
                # RFC 3339 timestamp (inclusive)
                starting_at:
              )
              end

              sig do
                override.returns(
                  { amount: Float, ending_before: Time, starting_at: Time }
                )
              end
              def to_hash
              end
            end

            # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            # omitted.
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCommit::AccessSchedule::AccessType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Defaults to USD (cents) if not passed.
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # This field is only applicable to commit invoice schedules. If true, this
            # schedule will not generate an invoice.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :do_not_invoice

            sig { params(do_not_invoice: T::Boolean).void }
            attr_writer :do_not_invoice

            # Positive conversion rate from unused quantity units to the invoice currency.
            # Required when adding quantity postpaid commits. Specify invoice amount or both
            # unit_price and quantity; the invoice total must equal access quantity times this
            # rate.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity_to_fiat_conversion_rate

            sig { params(quantity_to_fiat_conversion_rate: Float).void }
            attr_writer :quantity_to_fiat_conversion_rate

            # Enter the unit price and quantity for the charge or instead only send the
            # amount. If amount is sent, the unit price is assumed to be the amount and
            # quantity is inferred to be 1.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule
                )
              )
            end
            attr_reader :recurring_schedule

            sig do
              params(
                recurring_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::OrHash
              ).void
            end
            attr_writer :recurring_schedule

            # Either provide amount or provide both unit_price and quantity.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem
                  ]
                )
              )
            end
            attr_reader :schedule_items

            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :schedule_items

            # Required for "POSTPAID" commits: one true-up invoice date at or after access
            # ends. Spend totals must match access; quantity commits require
            # quantity_to_fiat_conversion_rate and an explicit fiat invoice total equal to
            # access quantity times the conversion rate. Optional for "PREPAID" commits: if
            # not provided, this will be a "complimentary" commit with no invoice.
            sig do
              params(
                credit_type_id: String,
                do_not_invoice: T::Boolean,
                quantity_to_fiat_conversion_rate: Float,
                recurring_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::OrHash,
                schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # Defaults to USD (cents) if not passed.
              credit_type_id: nil,
              # This field is only applicable to commit invoice schedules. If true, this
              # schedule will not generate an invoice.
              do_not_invoice: nil,
              # Positive conversion rate from unused quantity units to the invoice currency.
              # Required when adding quantity postpaid commits. Specify invoice amount or both
              # unit_price and quantity; the invoice total must equal access quantity times this
              # rate.
              quantity_to_fiat_conversion_rate: nil,
              # Enter the unit price and quantity for the charge or instead only send the
              # amount. If amount is sent, the unit price is assumed to be the amount and
              # quantity is inferred to be 1.
              recurring_schedule: nil,
              # Either provide amount or provide both unit_price and quantity.
              schedule_items: nil
            )
            end

            sig do
              override.returns(
                {
                  credit_type_id: String,
                  do_not_invoice: T::Boolean,
                  quantity_to_fiat_conversion_rate: Float,
                  recurring_schedule:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule,
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem
                    ]
                }
              )
            end
            def to_hash
            end

            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution::OrSymbol
                )
              end
              attr_accessor :amount_distribution

              # RFC 3339 timestamp (exclusive).
              sig { returns(Time) }
              attr_accessor :ending_before

              sig do
                returns(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::OrSymbol
                )
              end
              attr_accessor :frequency

              # RFC 3339 timestamp (inclusive).
              sig { returns(Time) }
              attr_accessor :starting_at

              # Amount for the charge. Can be provided instead of unit_price and quantity. If
              # amount is sent, the unit_price is assumed to be the amount and quantity is
              # inferred to be 1.
              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              # Quantity for the charge. Will be multiplied by unit_price to determine the
              # amount and must be specified with unit_price. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              # Unit price for the charge. Will be multiplied by quantity to determine the
              # amount and must be specified with quantity. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              # Enter the unit price and quantity for the charge or instead only send the
              # amount. If amount is sent, the unit price is assumed to be the amount and
              # quantity is inferred to be 1.
              sig do
                params(
                  amount_distribution:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution::OrSymbol,
                  ending_before: Time,
                  frequency:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::OrSymbol,
                  starting_at: Time,
                  amount: Float,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                amount_distribution:,
                # RFC 3339 timestamp (exclusive).
                ending_before:,
                frequency:,
                # RFC 3339 timestamp (inclusive).
                starting_at:,
                # Amount for the charge. Can be provided instead of unit_price and quantity. If
                # amount is sent, the unit_price is assumed to be the amount and quantity is
                # inferred to be 1.
                amount: nil,
                # Quantity for the charge. Will be multiplied by unit_price to determine the
                # amount and must be specified with unit_price. If specified amount cannot be
                # provided.
                quantity: nil,
                # Unit price for the charge. Will be multiplied by quantity to determine the
                # amount and must be specified with quantity. If specified amount cannot be
                # provided.
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    amount_distribution:
                      MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution::OrSymbol,
                    ending_before: Time,
                    frequency:
                      MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::OrSymbol,
                    starting_at: Time,
                    amount: Float,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end

              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DIVIDED =
                  T.let(
                    :DIVIDED,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )
                DIVIDED_ROUNDED =
                  T.let(
                    :DIVIDED_ROUNDED,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )
                EACH =
                  T.let(
                    :EACH,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              module Frequency
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MONTHLY =
                  T.let(
                    :MONTHLY,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                QUARTERLY =
                  T.let(
                    :QUARTERLY,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                SEMI_ANNUAL =
                  T.let(
                    :SEMI_ANNUAL,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                ANNUAL =
                  T.let(
                    :ANNUAL,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                WEEKLY =
                  T.let(
                    :WEEKLY,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::RecurringSchedule::Frequency::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddCommit::InvoiceSchedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # timestamp of the scheduled event
              sig { returns(Time) }
              attr_accessor :timestamp

              # Amount for the charge. Can be provided instead of unit_price and quantity. If
              # amount is sent, the unit_price is assumed to be the amount and quantity is
              # inferred to be 1.
              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              # Quantity for the charge. Will be multiplied by unit_price to determine the
              # amount and must be specified with unit_price. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              # Unit price for the charge. Will be multiplied by quantity to determine the
              # amount and must be specified with quantity. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  timestamp: Time,
                  amount: Float,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                # timestamp of the scheduled event
                timestamp:,
                # Amount for the charge. Can be provided instead of unit_price and quantity. If
                # amount is sent, the unit_price is assumed to be the amount and quantity is
                # inferred to be 1.
                amount: nil,
                # Quantity for the charge. Will be multiplied by unit_price to determine the
                # amount and must be specified with unit_price. If specified amount cannot be
                # provided.
                quantity: nil,
                # Unit price for the charge. Will be multiplied by quantity to determine the
                # amount and must be specified with quantity. If specified amount cannot be
                # provided.
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    timestamp: Time,
                    amount: Float,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end
            end
          end

          class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Gate access to the commit balance based on successful collection of payment.
            # Select STRIPE for Metronome to facilitate payment via Stripe. Select EXTERNAL to
            # facilitate payment using your own payment integration. Select NONE if you do not
            # wish to payment gate the commit balance.
            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType::OrSymbol
              )
            end
            attr_accessor :payment_gate_type

            # Only applicable if using PRECALCULATED as your tax type.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig
                )
              )
            end
            attr_reader :precalculated_tax_config

            sig do
              params(
                precalculated_tax_config:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig::OrHash
              ).void
            end
            attr_writer :precalculated_tax_config

            # Only applicable if using STRIPE as your payment gateway type.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig
                )
              )
            end
            attr_reader :stripe_config

            sig do
              params(
                stripe_config:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::OrHash
              ).void
            end
            attr_writer :stripe_config

            # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            # not wish Metronome to calculate tax on your behalf. Leaving this field blank
            # will default to NONE.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::OrSymbol
                )
              )
            end
            attr_reader :tax_type

            sig do
              params(
                tax_type:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::OrSymbol
              ).void
            end
            attr_writer :tax_type

            # optionally payment gate this commit
            sig do
              params(
                payment_gate_type:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType::OrSymbol,
                precalculated_tax_config:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig::OrHash,
                stripe_config:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::OrHash,
                tax_type:
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Gate access to the commit balance based on successful collection of payment.
              # Select STRIPE for Metronome to facilitate payment via Stripe. Select EXTERNAL to
              # facilitate payment using your own payment integration. Select NONE if you do not
              # wish to payment gate the commit balance.
              payment_gate_type:,
              # Only applicable if using PRECALCULATED as your tax type.
              precalculated_tax_config: nil,
              # Only applicable if using STRIPE as your payment gateway type.
              stripe_config: nil,
              # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
              # not wish Metronome to calculate tax on your behalf. Leaving this field blank
              # will default to NONE.
              tax_type: nil
            )
            end

            sig do
              override.returns(
                {
                  payment_gate_type:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType::OrSymbol,
                  precalculated_tax_config:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig,
                  stripe_config:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig,
                  tax_type:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::OrSymbol
                }
              )
            end
            def to_hash
            end

            # Gate access to the commit balance based on successful collection of payment.
            # Select STRIPE for Metronome to facilitate payment via Stripe. Select EXTERNAL to
            # facilitate payment using your own payment integration. Select NONE if you do not
            # wish to payment gate the commit balance.
            module PaymentGateType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              NONE =
                T.let(
                  :NONE,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType::TaggedSymbol
                )
              STRIPE =
                T.let(
                  :STRIPE,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType::TaggedSymbol
                )
              EXTERNAL =
                T.let(
                  :EXTERNAL,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PaymentGateType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class PrecalculatedTaxConfig < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::PrecalculatedTaxConfig,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Amount of tax to be applied. This should be in the same currency and
              # denomination as the commit's invoice schedule
              sig { returns(Float) }
              attr_accessor :tax_amount

              # Name of the tax to be applied. This may be used in an invoice line item
              # description.
              sig { returns(T.nilable(String)) }
              attr_reader :tax_name

              sig { params(tax_name: String).void }
              attr_writer :tax_name

              # Only applicable if using PRECALCULATED as your tax type.
              sig do
                params(tax_amount: Float, tax_name: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # Amount of tax to be applied. This should be in the same currency and
                # denomination as the commit's invoice schedule
                tax_amount:,
                # Name of the tax to be applied. This may be used in an invoice line item
                # description.
                tax_name: nil
              )
              end

              sig { override.returns({ tax_amount: Float, tax_name: String }) }
              def to_hash
              end
            end

            class StripeConfig < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # If left blank, will default to INVOICE
              sig do
                returns(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType::OrSymbol
                )
              end
              attr_accessor :payment_type

              # Metadata to be added to the Stripe invoice. Only applicable if using INVOICE as
              # your payment type.
              sig { returns(T.nilable(T::Hash[Symbol, String])) }
              attr_reader :invoice_metadata

              sig { params(invoice_metadata: T::Hash[Symbol, String]).void }
              attr_writer :invoice_metadata

              # If true, the payment will be made assuming the customer is present (i.e. on
              # session).
              #
              # If false, the payment will be made assuming the customer is not present (i.e.
              # off session). For cardholders from a country with an e-mandate requirement (e.g.
              # India), the payment may be declined.
              #
              # If left blank, will default to false.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :on_session_payment

              sig { params(on_session_payment: T::Boolean).void }
              attr_writer :on_session_payment

              # Only applicable if using STRIPE as your payment gateway type.
              sig do
                params(
                  payment_type:
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType::OrSymbol,
                  invoice_metadata: T::Hash[Symbol, String],
                  on_session_payment: T::Boolean
                ).returns(T.attached_class)
              end
              def self.new(
                # If left blank, will default to INVOICE
                payment_type:,
                # Metadata to be added to the Stripe invoice. Only applicable if using INVOICE as
                # your payment type.
                invoice_metadata: nil,
                # If true, the payment will be made assuming the customer is present (i.e. on
                # session).
                #
                # If false, the payment will be made assuming the customer is not present (i.e.
                # off session). For cardholders from a country with an e-mandate requirement (e.g.
                # India), the payment may be declined.
                #
                # If left blank, will default to false.
                on_session_payment: nil
              )
              end

              sig do
                override.returns(
                  {
                    payment_type:
                      MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType::OrSymbol,
                    invoice_metadata: T::Hash[Symbol, String],
                    on_session_payment: T::Boolean
                  }
                )
              end
              def to_hash
              end

              # If left blank, will default to INVOICE
              module PaymentType
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INVOICE =
                  T.let(
                    :INVOICE,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType::TaggedSymbol
                  )
                PAYMENT_INTENT =
                  T.let(
                    :PAYMENT_INTENT,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::StripeConfig::PaymentType::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            # not wish Metronome to calculate tax on your behalf. Leaving this field blank
            # will default to NONE.
            module TaxType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              NONE =
                T.let(
                  :NONE,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::TaggedSymbol
                )
              STRIPE =
                T.let(
                  :STRIPE,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::TaggedSymbol
                )
              ANROK =
                T.let(
                  :ANROK,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::TaggedSymbol
                )
              PRECALCULATED =
                T.let(
                  :PRECALCULATED,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCommit::PaymentGateConfig::TaxType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::AddCommit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::AddCommit::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::AddCommit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddCommit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class SpendTrackerAttributes < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddCommit::SpendTrackerAttributes,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # If true, this commit will be included in spend trackers with discounted set to
            # DISCOUNTED_ONLY
            sig { returns(T::Boolean) }
            attr_accessor :counts_as_discounted

            # Optional attributes for spend tracker integration. Immutable after creation.
            sig do
              params(counts_as_discounted: T::Boolean).returns(T.attached_class)
            end
            def self.new(
              # If true, this commit will be included in spend trackers with discounted set to
              # DISCOUNTED_ONLY
              counts_as_discounted:
            )
            end

            sig { override.returns({ counts_as_discounted: T::Boolean }) }
            def to_hash
            end
          end
        end

        class AddCredit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddCredit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Schedule for distributing the credit to the customer.
          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule
            )
          end
          attr_reader :access_schedule

          sig do
            params(
              access_schedule:
                MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::OrHash
            ).void
          end
          attr_writer :access_schedule

          sig { returns(String) }
          attr_accessor :product_id

          # Which products the credit applies to. If both applicable_product_ids and
          # applicable_product_tags are not provided, the credit applies to all products.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_ids

          sig { params(applicable_product_ids: T::Array[String]).void }
          attr_writer :applicable_product_ids

          # Which tags the credit applies to. If both applicable_product_ids and
          # applicable_product_tags are not provided, the credit applies to all products.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_tags

          sig { params(applicable_product_tags: T::Array[String]).void }
          attr_writer :applicable_product_tags

          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :custom_fields

          sig { params(custom_fields: T::Hash[Symbol, String]).void }
          attr_writer :custom_fields

          # Used only in UI/API. It is not exposed to end customers.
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

          # displayed on invoices
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # This field's availability is dependent on your client's configuration.
          sig { returns(T.nilable(String)) }
          attr_reader :netsuite_sales_order_id

          sig { params(netsuite_sales_order_id: String).void }
          attr_writer :netsuite_sales_order_id

          # If multiple credits are applicable, the one with the lower priority will apply
          # first. Defaults to 100 if not specified. To consume credits and commits in
          # earliest-expiration-first order, see
          # [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
          sig { returns(T.nilable(Float)) }
          attr_reader :priority

          sig { params(priority: Float).void }
          attr_writer :priority

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddCredit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V2::ContractEditParams::AddCredit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          # Fraction of unused segments that will be rolled over. Must be between 0 and 1.
          sig { returns(T.nilable(Float)) }
          attr_reader :rollover_fraction

          sig { params(rollover_fraction: Float).void }
          attr_writer :rollover_fraction

          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown. This field cannot
          # be used together with `applicable_product_ids` or `applicable_product_tags`.
          # Instead, to target usage by product or product tag, pass those values in the
          # body of `specifiers`.
          sig do
            returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifierInput]))
          end
          attr_reader :specifiers

          sig do
            params(
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash]
            ).void
          end
          attr_writer :specifiers

          sig do
            params(
              access_schedule:
                MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::OrHash,
              product_id: String,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration::OrHash,
              name: String,
              netsuite_sales_order_id: String,
              priority: Float,
              rate_type:
                MetronomeSDK::V2::ContractEditParams::AddCredit::RateType::OrSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash]
            ).returns(T.attached_class)
          end
          def self.new(
            # Schedule for distributing the credit to the customer.
            access_schedule:,
            product_id:,
            # Which products the credit applies to. If both applicable_product_ids and
            # applicable_product_tags are not provided, the credit applies to all products.
            applicable_product_ids: nil,
            # Which tags the credit applies to. If both applicable_product_ids and
            # applicable_product_tags are not provided, the credit applies to all products.
            applicable_product_tags: nil,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # Used only in UI/API. It is not exposed to end customers.
            description: nil,
            # Optional configuration for credit hierarchy access control
            hierarchy_configuration: nil,
            # displayed on invoices
            name: nil,
            # This field's availability is dependent on your client's configuration.
            netsuite_sales_order_id: nil,
            # If multiple credits are applicable, the one with the lower priority will apply
            # first. Defaults to 100 if not specified. To consume credits and commits in
            # earliest-expiration-first order, see
            # [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
            priority: nil,
            rate_type: nil,
            # Fraction of unused segments that will be rolled over. Must be between 0 and 1.
            rollover_fraction: nil,
            # List of filters that determine what kind of customer usage draws down a commit
            # or credit. A customer's usage needs to meet the condition of at least one of the
            # specifiers to contribute to a commit's or credit's drawdown. This field cannot
            # be used together with `applicable_product_ids` or `applicable_product_tags`.
            # Instead, to target usage by product or product tag, pass those values in the
            # body of `specifiers`.
            specifiers: nil
          )
          end

          sig do
            override.returns(
              {
                access_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule,
                product_id: String,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                hierarchy_configuration:
                  MetronomeSDK::CommitHierarchyConfiguration,
                name: String,
                netsuite_sales_order_id: String,
                priority: Float,
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::AddCredit::RateType::OrSymbol,
                rollover_fraction: Float,
                specifiers: T::Array[MetronomeSDK::CommitSpecifierInput]
              }
            )
          end
          def to_hash
          end

          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::ScheduleItem
                ]
              )
            end
            attr_accessor :schedule_items

            # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            # omitted.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType::OrSymbol
              ).void
            end
            attr_writer :access_type

            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # Schedule for distributing the credit to the customer.
            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::ScheduleItem::OrHash
                  ],
                access_type:
                  MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType::OrSymbol,
                credit_type_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              schedule_items:,
              # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
              # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
              # omitted.
              access_type: nil,
              credit_type_id: nil
            )
            end

            sig do
              override.returns(
                {
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::ScheduleItem
                    ],
                  access_type:
                    MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType::OrSymbol,
                  credit_type_id: String
                }
              )
            end
            def to_hash
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(Float) }
              attr_accessor :amount

              # RFC 3339 timestamp (exclusive)
              sig { returns(Time) }
              attr_accessor :ending_before

              # RFC 3339 timestamp (inclusive)
              sig { returns(Time) }
              attr_accessor :starting_at

              sig do
                params(
                  amount: Float,
                  ending_before: Time,
                  starting_at: Time
                ).returns(T.attached_class)
              end
              def self.new(
                amount:,
                # RFC 3339 timestamp (exclusive)
                ending_before:,
                # RFC 3339 timestamp (inclusive)
                starting_at:
              )
              end

              sig do
                override.returns(
                  { amount: Float, ending_before: Time, starting_at: Time }
                )
              end
              def to_hash
              end
            end

            # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
            # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
            # omitted.
            module AccessType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddCredit::AccessSchedule::AccessType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::AddCredit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::AddCredit::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::AddCredit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddCredit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class AddDiscount < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddDiscount,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :product_id

          # Must provide either schedule_items or recurring_schedule.
          sig do
            returns(MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule)
          end
          attr_reader :schedule

          sig do
            params(
              schedule:
                MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::OrHash
            ).void
          end
          attr_writer :schedule

          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :custom_fields

          sig { params(custom_fields: T::Hash[Symbol, String]).void }
          attr_writer :custom_fields

          # displayed on invoices
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # This field's availability is dependent on your client's configuration.
          sig { returns(T.nilable(String)) }
          attr_reader :netsuite_sales_order_id

          sig { params(netsuite_sales_order_id: String).void }
          attr_writer :netsuite_sales_order_id

          sig do
            params(
              product_id: String,
              schedule:
                MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::OrHash,
              custom_fields: T::Hash[Symbol, String],
              name: String,
              netsuite_sales_order_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            product_id:,
            # Must provide either schedule_items or recurring_schedule.
            schedule:,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # displayed on invoices
            name: nil,
            # This field's availability is dependent on your client's configuration.
            netsuite_sales_order_id: nil
          )
          end

          sig do
            override.returns(
              {
                product_id: String,
                schedule:
                  MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule,
                custom_fields: T::Hash[Symbol, String],
                name: String,
                netsuite_sales_order_id: String
              }
            )
          end
          def to_hash
          end

          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Defaults to USD (cents) if not passed.
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # This field is only applicable to commit invoice schedules. If true, this
            # schedule will not generate an invoice.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :do_not_invoice

            sig { params(do_not_invoice: T::Boolean).void }
            attr_writer :do_not_invoice

            # Positive conversion rate from unused quantity units to the invoice currency.
            # Required when adding quantity postpaid commits. Specify invoice amount or both
            # unit_price and quantity; the invoice total must equal access quantity times this
            # rate.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity_to_fiat_conversion_rate

            sig { params(quantity_to_fiat_conversion_rate: Float).void }
            attr_writer :quantity_to_fiat_conversion_rate

            # Enter the unit price and quantity for the charge or instead only send the
            # amount. If amount is sent, the unit price is assumed to be the amount and
            # quantity is inferred to be 1.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule
                )
              )
            end
            attr_reader :recurring_schedule

            sig do
              params(
                recurring_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::OrHash
              ).void
            end
            attr_writer :recurring_schedule

            # Either provide amount or provide both unit_price and quantity.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem
                  ]
                )
              )
            end
            attr_reader :schedule_items

            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :schedule_items

            # Must provide either schedule_items or recurring_schedule.
            sig do
              params(
                credit_type_id: String,
                do_not_invoice: T::Boolean,
                quantity_to_fiat_conversion_rate: Float,
                recurring_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::OrHash,
                schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # Defaults to USD (cents) if not passed.
              credit_type_id: nil,
              # This field is only applicable to commit invoice schedules. If true, this
              # schedule will not generate an invoice.
              do_not_invoice: nil,
              # Positive conversion rate from unused quantity units to the invoice currency.
              # Required when adding quantity postpaid commits. Specify invoice amount or both
              # unit_price and quantity; the invoice total must equal access quantity times this
              # rate.
              quantity_to_fiat_conversion_rate: nil,
              # Enter the unit price and quantity for the charge or instead only send the
              # amount. If amount is sent, the unit price is assumed to be the amount and
              # quantity is inferred to be 1.
              recurring_schedule: nil,
              # Either provide amount or provide both unit_price and quantity.
              schedule_items: nil
            )
            end

            sig do
              override.returns(
                {
                  credit_type_id: String,
                  do_not_invoice: T::Boolean,
                  quantity_to_fiat_conversion_rate: Float,
                  recurring_schedule:
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule,
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem
                    ]
                }
              )
            end
            def to_hash
            end

            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution::OrSymbol
                )
              end
              attr_accessor :amount_distribution

              # RFC 3339 timestamp (exclusive).
              sig { returns(Time) }
              attr_accessor :ending_before

              sig do
                returns(
                  MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::OrSymbol
                )
              end
              attr_accessor :frequency

              # RFC 3339 timestamp (inclusive).
              sig { returns(Time) }
              attr_accessor :starting_at

              # Amount for the charge. Can be provided instead of unit_price and quantity. If
              # amount is sent, the unit_price is assumed to be the amount and quantity is
              # inferred to be 1.
              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              # Quantity for the charge. Will be multiplied by unit_price to determine the
              # amount and must be specified with unit_price. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              # Unit price for the charge. Will be multiplied by quantity to determine the
              # amount and must be specified with quantity. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              # Enter the unit price and quantity for the charge or instead only send the
              # amount. If amount is sent, the unit price is assumed to be the amount and
              # quantity is inferred to be 1.
              sig do
                params(
                  amount_distribution:
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution::OrSymbol,
                  ending_before: Time,
                  frequency:
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::OrSymbol,
                  starting_at: Time,
                  amount: Float,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                amount_distribution:,
                # RFC 3339 timestamp (exclusive).
                ending_before:,
                frequency:,
                # RFC 3339 timestamp (inclusive).
                starting_at:,
                # Amount for the charge. Can be provided instead of unit_price and quantity. If
                # amount is sent, the unit_price is assumed to be the amount and quantity is
                # inferred to be 1.
                amount: nil,
                # Quantity for the charge. Will be multiplied by unit_price to determine the
                # amount and must be specified with unit_price. If specified amount cannot be
                # provided.
                quantity: nil,
                # Unit price for the charge. Will be multiplied by quantity to determine the
                # amount and must be specified with quantity. If specified amount cannot be
                # provided.
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    amount_distribution:
                      MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution::OrSymbol,
                    ending_before: Time,
                    frequency:
                      MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::OrSymbol,
                    starting_at: Time,
                    amount: Float,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end

              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DIVIDED =
                  T.let(
                    :DIVIDED,
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )
                DIVIDED_ROUNDED =
                  T.let(
                    :DIVIDED_ROUNDED,
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )
                EACH =
                  T.let(
                    :EACH,
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              module Frequency
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MONTHLY =
                  T.let(
                    :MONTHLY,
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                QUARTERLY =
                  T.let(
                    :QUARTERLY,
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                SEMI_ANNUAL =
                  T.let(
                    :SEMI_ANNUAL,
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                ANNUAL =
                  T.let(
                    :ANNUAL,
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                WEEKLY =
                  T.let(
                    :WEEKLY,
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddDiscount::Schedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # timestamp of the scheduled event
              sig { returns(Time) }
              attr_accessor :timestamp

              # Amount for the charge. Can be provided instead of unit_price and quantity. If
              # amount is sent, the unit_price is assumed to be the amount and quantity is
              # inferred to be 1.
              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              # Quantity for the charge. Will be multiplied by unit_price to determine the
              # amount and must be specified with unit_price. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              # Unit price for the charge. Will be multiplied by quantity to determine the
              # amount and must be specified with quantity. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  timestamp: Time,
                  amount: Float,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                # timestamp of the scheduled event
                timestamp:,
                # Amount for the charge. Can be provided instead of unit_price and quantity. If
                # amount is sent, the unit_price is assumed to be the amount and quantity is
                # inferred to be 1.
                amount: nil,
                # Quantity for the charge. Will be multiplied by unit_price to determine the
                # amount and must be specified with unit_price. If specified amount cannot be
                # provided.
                quantity: nil,
                # Unit price for the charge. Will be multiplied by quantity to determine the
                # amount and must be specified with quantity. If specified amount cannot be
                # provided.
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    timestamp: Time,
                    amount: Float,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end
            end
          end
        end

        class AddOverride < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddOverride,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # RFC 3339 timestamp indicating when the override will start applying (inclusive)
          sig { returns(Time) }
          attr_accessor :starting_at

          # tags identifying products whose rates are being overridden
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_tags

          sig { params(applicable_product_tags: T::Array[String]).void }
          attr_writer :applicable_product_tags

          # RFC 3339 timestamp indicating when the override will stop applying (exclusive)
          sig { returns(T.nilable(Time)) }
          attr_reader :ending_before

          sig { params(ending_before: Time).void }
          attr_writer :ending_before

          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :entitled

          sig { params(entitled: T::Boolean).void }
          attr_writer :entitled

          # Indicates whether the override should only apply to commits. Defaults to
          # `false`. If `true`, you can specify relevant commits in `override_specifiers` by
          # passing `commit_ids`.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :is_commit_specific

          sig { params(is_commit_specific: T::Boolean).void }
          attr_writer :is_commit_specific

          # Required for MULTIPLIER type. Must be >=0.
          sig { returns(T.nilable(Float)) }
          attr_reader :multiplier

          sig { params(multiplier: Float).void }
          attr_writer :multiplier

          # Cannot be used in conjunction with product_id or applicable_product_tags. If
          # provided, the override will apply to all products with the specified specifiers.
          sig do
            returns(
              T.nilable(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier
                ]
              )
            )
          end
          attr_reader :override_specifiers

          sig do
            params(
              override_specifiers:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::OrHash
                ]
            ).void
          end
          attr_writer :override_specifiers

          # Required for OVERWRITE type.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate
              )
            )
          end
          attr_reader :overwrite_rate

          sig do
            params(
              overwrite_rate:
                MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::OrHash
            ).void
          end
          attr_writer :overwrite_rate

          # Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
          # Under EXPLICIT prioritization, overwrites are prioritized first, and then tiered
          # and multiplier overrides are prioritized by their priority value (lowest first).
          # Must be > 0.
          sig { returns(T.nilable(Float)) }
          attr_reader :priority

          sig { params(priority: Float).void }
          attr_writer :priority

          # ID of the product whose rate is being overridden
          sig { returns(T.nilable(String)) }
          attr_reader :product_id

          sig { params(product_id: String).void }
          attr_writer :product_id

          # Indicates whether the override applies to commit rates or list rates. Can only
          # be used for overrides that have `is_commit_specific` set to `true`. Defaults to
          # `"LIST_RATE"`.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddOverride::Target::OrSymbol
              )
            )
          end
          attr_reader :target

          sig do
            params(
              target:
                MetronomeSDK::V2::ContractEditParams::AddOverride::Target::OrSymbol
            ).void
          end
          attr_writer :target

          # Required for TIERED type. Must have at least one tier.
          sig do
            returns(
              T.nilable(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Tier
                ]
              )
            )
          end
          attr_reader :tiers

          sig do
            params(
              tiers:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Tier::OrHash
                ]
            ).void
          end
          attr_writer :tiers

          # Overwrites are prioritized over multipliers and tiered overrides.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddOverride::Type::OrSymbol
              )
            )
          end
          attr_reader :type

          sig do
            params(
              type:
                MetronomeSDK::V2::ContractEditParams::AddOverride::Type::OrSymbol
            ).void
          end
          attr_writer :type

          sig do
            params(
              starting_at: Time,
              applicable_product_tags: T::Array[String],
              ending_before: Time,
              entitled: T::Boolean,
              is_commit_specific: T::Boolean,
              multiplier: Float,
              override_specifiers:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::OrHash
                ],
              overwrite_rate:
                MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::OrHash,
              priority: Float,
              product_id: String,
              target:
                MetronomeSDK::V2::ContractEditParams::AddOverride::Target::OrSymbol,
              tiers:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Tier::OrHash
                ],
              type:
                MetronomeSDK::V2::ContractEditParams::AddOverride::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # RFC 3339 timestamp indicating when the override will start applying (inclusive)
            starting_at:,
            # tags identifying products whose rates are being overridden
            applicable_product_tags: nil,
            # RFC 3339 timestamp indicating when the override will stop applying (exclusive)
            ending_before: nil,
            entitled: nil,
            # Indicates whether the override should only apply to commits. Defaults to
            # `false`. If `true`, you can specify relevant commits in `override_specifiers` by
            # passing `commit_ids`.
            is_commit_specific: nil,
            # Required for MULTIPLIER type. Must be >=0.
            multiplier: nil,
            # Cannot be used in conjunction with product_id or applicable_product_tags. If
            # provided, the override will apply to all products with the specified specifiers.
            override_specifiers: nil,
            # Required for OVERWRITE type.
            overwrite_rate: nil,
            # Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
            # Under EXPLICIT prioritization, overwrites are prioritized first, and then tiered
            # and multiplier overrides are prioritized by their priority value (lowest first).
            # Must be > 0.
            priority: nil,
            # ID of the product whose rate is being overridden
            product_id: nil,
            # Indicates whether the override applies to commit rates or list rates. Can only
            # be used for overrides that have `is_commit_specific` set to `true`. Defaults to
            # `"LIST_RATE"`.
            target: nil,
            # Required for TIERED type. Must have at least one tier.
            tiers: nil,
            # Overwrites are prioritized over multipliers and tiered overrides.
            type: nil
          )
          end

          sig do
            override.returns(
              {
                starting_at: Time,
                applicable_product_tags: T::Array[String],
                ending_before: Time,
                entitled: T::Boolean,
                is_commit_specific: T::Boolean,
                multiplier: Float,
                override_specifiers:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier
                  ],
                overwrite_rate:
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate,
                priority: Float,
                product_id: String,
                target:
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Target::OrSymbol,
                tiers:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddOverride::Tier
                  ],
                type:
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Type::OrSymbol
              }
            )
          end
          def to_hash
          end

          class OverrideSpecifier < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Can only be used for commit specific overrides. Must be used in conjunction with
            # one of `product_id`, `product_tags`, `pricing_group_values`, or
            # `presentation_group_values`. Must be used instead of both `commit_ids` and
            # `recurring_commit_ids` If provided, the override will apply to any specified
            # commit, credit, recurring commit or recurring credit IDs.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :any_commit_or_credit_ids

            sig { params(any_commit_or_credit_ids: T::Array[String]).void }
            attr_writer :any_commit_or_credit_ids

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::OrSymbol
                )
              )
            end
            attr_reader :billing_frequency

            sig do
              params(
                billing_frequency:
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::OrSymbol
              ).void
            end
            attr_writer :billing_frequency

            # If provided, the override will only apply to the specified commits. Can only be
            # used for commit specific overrides. If not provided, the override will apply to
            # all commits.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :commit_ids

            sig { params(commit_ids: T::Array[String]).void }
            attr_writer :commit_ids

            # A map of group names to values. The override will only apply to line items with
            # the specified presentation group values. Can only be used for multiplier
            # overrides.
            sig { returns(T.nilable(T::Hash[Symbol, String])) }
            attr_reader :presentation_group_values

            sig do
              params(presentation_group_values: T::Hash[Symbol, String]).void
            end
            attr_writer :presentation_group_values

            # A map of pricing group names to values. The override will only apply to products
            # with the specified pricing group values.
            sig { returns(T.nilable(T::Hash[Symbol, String])) }
            attr_reader :pricing_group_values

            sig { params(pricing_group_values: T::Hash[Symbol, String]).void }
            attr_writer :pricing_group_values

            # If provided, the override will only apply to the product with the specified ID.
            sig { returns(T.nilable(String)) }
            attr_reader :product_id

            sig { params(product_id: String).void }
            attr_writer :product_id

            # If provided, the override will only apply to products with all the specified
            # tags.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :product_tags

            sig { params(product_tags: T::Array[String]).void }
            attr_writer :product_tags

            # Can only be used for commit specific overrides. Must be used in conjunction with
            # one of product_id, product_tags, pricing_group_values, or
            # presentation_group_values. If provided, the override will only apply to commits
            # created by the specified recurring commit ids.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :recurring_commit_ids

            sig { params(recurring_commit_ids: T::Array[String]).void }
            attr_writer :recurring_commit_ids

            sig do
              params(
                any_commit_or_credit_ids: T::Array[String],
                billing_frequency:
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::OrSymbol,
                commit_ids: T::Array[String],
                presentation_group_values: T::Hash[Symbol, String],
                pricing_group_values: T::Hash[Symbol, String],
                product_id: String,
                product_tags: T::Array[String],
                recurring_commit_ids: T::Array[String]
              ).returns(T.attached_class)
            end
            def self.new(
              # Can only be used for commit specific overrides. Must be used in conjunction with
              # one of `product_id`, `product_tags`, `pricing_group_values`, or
              # `presentation_group_values`. Must be used instead of both `commit_ids` and
              # `recurring_commit_ids` If provided, the override will apply to any specified
              # commit, credit, recurring commit or recurring credit IDs.
              any_commit_or_credit_ids: nil,
              billing_frequency: nil,
              # If provided, the override will only apply to the specified commits. Can only be
              # used for commit specific overrides. If not provided, the override will apply to
              # all commits.
              commit_ids: nil,
              # A map of group names to values. The override will only apply to line items with
              # the specified presentation group values. Can only be used for multiplier
              # overrides.
              presentation_group_values: nil,
              # A map of pricing group names to values. The override will only apply to products
              # with the specified pricing group values.
              pricing_group_values: nil,
              # If provided, the override will only apply to the product with the specified ID.
              product_id: nil,
              # If provided, the override will only apply to products with all the specified
              # tags.
              product_tags: nil,
              # Can only be used for commit specific overrides. Must be used in conjunction with
              # one of product_id, product_tags, pricing_group_values, or
              # presentation_group_values. If provided, the override will only apply to commits
              # created by the specified recurring commit ids.
              recurring_commit_ids: nil
            )
            end

            sig do
              override.returns(
                {
                  any_commit_or_credit_ids: T::Array[String],
                  billing_frequency:
                    MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::OrSymbol,
                  commit_ids: T::Array[String],
                  presentation_group_values: T::Hash[Symbol, String],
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
                    MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              MONTHLY =
                T.let(
                  :MONTHLY,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )
              QUARTERLY =
                T.let(
                  :QUARTERLY,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )
              SEMI_ANNUAL =
                T.let(
                  :SEMI_ANNUAL,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )
              ANNUAL =
                T.let(
                  :ANNUAL,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )
              WEEKLY =
                T.let(
                  :WEEKLY,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddOverride::OverrideSpecifier::BillingFrequency::TaggedSymbol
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
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::OrSymbol
              )
            end
            attr_accessor :rate_type

            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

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

            # Required for OVERWRITE type.
            sig do
              params(
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::OrSymbol,
                credit_type_id: String,
                custom_rate: T::Hash[Symbol, T.anything],
                is_prorated: T::Boolean,
                price: Float,
                quantity: Float,
                tiers: T::Array[MetronomeSDK::Tier::OrHash]
              ).returns(T.attached_class)
            end
            def self.new(
              rate_type:,
              credit_type_id: nil,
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
                    MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::OrSymbol,
                  credit_type_id: String,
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
                    MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FLAT =
                T.let(
                  :FLAT,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::TaggedSymbol
                )
              PERCENTAGE =
                T.let(
                  :PERCENTAGE,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::TaggedSymbol
                )
              SUBSCRIPTION =
                T.let(
                  :SUBSCRIPTION,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::TaggedSymbol
                )
              TIERED =
                T.let(
                  :TIERED,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::TaggedSymbol
                )
              TIERED_PERCENTAGE =
                T.let(
                  :TIERED_PERCENTAGE,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::TaggedSymbol
                )
              CUSTOM =
                T.let(
                  :CUSTOM,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddOverride::OverwriteRate::RateType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # Indicates whether the override applies to commit rates or list rates. Can only
          # be used for overrides that have `is_commit_specific` set to `true`. Defaults to
          # `"LIST_RATE"`.
          module Target
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Target
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::AddOverride::Target::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::AddOverride::Target::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Target::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Tier < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Tier,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :multiplier

            sig { returns(T.nilable(Float)) }
            attr_reader :size

            sig { params(size: Float).void }
            attr_writer :size

            sig do
              params(multiplier: Float, size: Float).returns(T.attached_class)
            end
            def self.new(multiplier:, size: nil)
            end

            sig { override.returns({ multiplier: Float, size: Float }) }
            def to_hash
            end
          end

          # Overwrites are prioritized over multipliers and tiered overrides.
          module Type
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            OVERWRITE =
              T.let(
                :OVERWRITE,
                MetronomeSDK::V2::ContractEditParams::AddOverride::Type::TaggedSymbol
              )
            MULTIPLIER =
              T.let(
                :MULTIPLIER,
                MetronomeSDK::V2::ContractEditParams::AddOverride::Type::TaggedSymbol
              )
            TIERED =
              T.let(
                :TIERED,
                MetronomeSDK::V2::ContractEditParams::AddOverride::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddOverride::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class AddProfessionalService < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddProfessionalService,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Maximum amount for the term.
          sig { returns(Float) }
          attr_accessor :max_amount

          sig { returns(String) }
          attr_accessor :product_id

          # Quantity for the charge. Will be multiplied by unit_price to determine the
          # amount.
          sig { returns(Float) }
          attr_accessor :quantity

          # Unit price for the charge. Will be multiplied by quantity to determine the
          # amount and must be specified.
          sig { returns(Float) }
          attr_accessor :unit_price

          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :custom_fields

          sig { params(custom_fields: T::Hash[Symbol, String]).void }
          attr_writer :custom_fields

          sig { returns(T.nilable(String)) }
          attr_reader :description

          sig { params(description: String).void }
          attr_writer :description

          # This field's availability is dependent on your client's configuration.
          sig { returns(T.nilable(String)) }
          attr_reader :netsuite_sales_order_id

          sig { params(netsuite_sales_order_id: String).void }
          attr_writer :netsuite_sales_order_id

          sig do
            params(
              max_amount: Float,
              product_id: String,
              quantity: Float,
              unit_price: Float,
              custom_fields: T::Hash[Symbol, String],
              description: String,
              netsuite_sales_order_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Maximum amount for the term.
            max_amount:,
            product_id:,
            # Quantity for the charge. Will be multiplied by unit_price to determine the
            # amount.
            quantity:,
            # Unit price for the charge. Will be multiplied by quantity to determine the
            # amount and must be specified.
            unit_price:,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            description: nil,
            # This field's availability is dependent on your client's configuration.
            netsuite_sales_order_id: nil
          )
          end

          sig do
            override.returns(
              {
                max_amount: Float,
                product_id: String,
                quantity: Float,
                unit_price: Float,
                custom_fields: T::Hash[Symbol, String],
                description: String,
                netsuite_sales_order_id: String
              }
            )
          end
          def to_hash
          end
        end

        class AddRecurringCommit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # The amount of commit to grant.
          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount
            )
          end
          attr_reader :access_amount

          sig do
            params(
              access_amount:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::OrHash
            ).void
          end
          attr_writer :access_amount

          # Defines the length of the access schedule for each created commit/credit. The
          # value represents the number of units. Unit defaults to "PERIODS", where the
          # length of a period is determined by the recurrence_frequency.
          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration
            )
          end
          attr_reader :commit_duration

          sig do
            params(
              commit_duration:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::OrHash
            ).void
          end
          attr_writer :commit_duration

          # Will be passed down to the individual commits
          sig { returns(Float) }
          attr_accessor :priority

          sig { returns(String) }
          attr_accessor :product_id

          # determines the start time for the first commit
          sig { returns(Time) }
          attr_accessor :starting_at

          # The date this recurring commit's or credit's periods are anchored to. Must be on
          # or before `starting_at`. If omitted, periods are anchored to `starting_at` when
          # `recurrence_frequency` is set, and to the contract's usage statement billing
          # anchor otherwise.
          sig { returns(T.nilable(Time)) }
          attr_reader :anchor_date

          sig { params(anchor_date: Time).void }
          attr_writer :anchor_date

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

          # Determines when the contract will stop creating recurring commits. optional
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
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::InvoiceAmount
              )
            )
          end
          attr_reader :invoice_amount

          sig do
            params(
              invoice_amount:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::InvoiceAmount::OrHash
            ).void
          end
          attr_writer :invoice_amount

          # displayed on invoices. will be passed through to the individual commits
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
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::OrSymbol
              )
            )
          end
          attr_reader :proration

          sig do
            params(
              proration:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::OrSymbol
            ).void
          end
          attr_writer :proration

          # Optional rounding configuration for prorated recurring commit amounts.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding
              )
            )
          end
          attr_reader :proration_rounding

          sig do
            params(
              proration_rounding:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::OrHash
            ).void
          end
          attr_writer :proration_rounding

          # Whether the created commits will use the commit rate or list rate
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          # The frequency at which the recurring commits will be created. If not provided: -
          # The commits will be created on the usage invoice frequency. If provided: - The
          # period defined in the duration will correspond to this frequency. - Commits will
          # be created aligned with the recurring commit's starting_at rather than the usage
          # invoice dates. - Daily recurring commits have a limit of one per contract, and
          # are unable to be created with seat-based subscriptions
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::OrSymbol
              )
            )
          end
          attr_reader :recurrence_frequency

          sig do
            params(
              recurrence_frequency:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::OrSymbol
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
          # specifiers to contribute to a commit's or credit's drawdown. This field cannot
          # be used together with `applicable_product_ids` or `applicable_product_tags`.
          # Instead, to target usage by product or product tag, pass those values in the
          # body of `specifiers`.
          sig do
            returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifierInput]))
          end
          attr_reader :specifiers

          sig do
            params(
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash]
            ).void
          end
          attr_writer :specifiers

          # Attach a subscription to the recurring commit/credit.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig
              )
            )
          end
          attr_reader :subscription_config

          sig do
            params(
              subscription_config:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::OrHash
            ).void
          end
          attr_writer :subscription_config

          # A temporary ID that can be used to reference the recurring commit for commit
          # specific overrides.
          sig { returns(T.nilable(String)) }
          attr_reader :temporary_id

          sig { params(temporary_id: String).void }
          attr_writer :temporary_id

          sig do
            params(
              access_amount:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::OrHash,
              commit_duration:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::OrHash,
              priority: Float,
              product_id: String,
              starting_at: Time,
              anchor_date: Time,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              ending_before: Time,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration::OrHash,
              invoice_amount:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::InvoiceAmount::OrHash,
              name: String,
              netsuite_sales_order_id: String,
              proration:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::OrSymbol,
              proration_rounding:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::OrHash,
              rate_type:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType::OrSymbol,
              recurrence_frequency:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::OrSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash],
              subscription_config:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::OrHash,
              temporary_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount of commit to grant.
            access_amount:,
            # Defines the length of the access schedule for each created commit/credit. The
            # value represents the number of units. Unit defaults to "PERIODS", where the
            # length of a period is determined by the recurrence_frequency.
            commit_duration:,
            # Will be passed down to the individual commits
            priority:,
            product_id:,
            # determines the start time for the first commit
            starting_at:,
            # The date this recurring commit's or credit's periods are anchored to. Must be on
            # or before `starting_at`. If omitted, periods are anchored to `starting_at` when
            # `recurrence_frequency` is set, and to the contract's usage statement billing
            # anchor otherwise.
            anchor_date: nil,
            # Will be passed down to the individual commits
            applicable_product_ids: nil,
            # Will be passed down to the individual commits
            applicable_product_tags: nil,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # Will be passed down to the individual commits
            description: nil,
            # Determines when the contract will stop creating recurring commits. optional
            ending_before: nil,
            # Optional configuration for recurring credit hierarchy access control
            hierarchy_configuration: nil,
            # The amount the customer should be billed for the commit. Not required.
            invoice_amount: nil,
            # displayed on invoices. will be passed through to the individual commits
            name: nil,
            # Will be passed down to the individual commits
            netsuite_sales_order_id: nil,
            # Determines whether the first and last commit will be prorated. If not provided,
            # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            proration: nil,
            # Optional rounding configuration for prorated recurring commit amounts.
            proration_rounding: nil,
            # Whether the created commits will use the commit rate or list rate
            rate_type: nil,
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
            # specifiers to contribute to a commit's or credit's drawdown. This field cannot
            # be used together with `applicable_product_ids` or `applicable_product_tags`.
            # Instead, to target usage by product or product tag, pass those values in the
            # body of `specifiers`.
            specifiers: nil,
            # Attach a subscription to the recurring commit/credit.
            subscription_config: nil,
            # A temporary ID that can be used to reference the recurring commit for commit
            # specific overrides.
            temporary_id: nil
          )
          end

          sig do
            override.returns(
              {
                access_amount:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount,
                commit_duration:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration,
                priority: Float,
                product_id: String,
                starting_at: Time,
                anchor_date: Time,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                ending_before: Time,
                hierarchy_configuration:
                  MetronomeSDK::CommitHierarchyConfiguration,
                invoice_amount:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::InvoiceAmount,
                name: String,
                netsuite_sales_order_id: String,
                proration:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::OrSymbol,
                proration_rounding:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding,
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType::OrSymbol,
                recurrence_frequency:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::OrSymbol,
                rollover_fraction: Float,
                specifiers: T::Array[MetronomeSDK::CommitSpecifierInput],
                subscription_config:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig,
                temporary_id: String
              }
            )
          end
          def to_hash
          end

          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :unit_price

            # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            # dollar cost of usage. `QUANTITY` deducts the number of units used.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType::OrSymbol
              ).void
            end
            attr_writer :access_type

            # Defaults to USD (cents) if not passed
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # This field is required unless a subscription is attached via
            # `subscription_config`.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity

            sig { params(quantity: Float).void }
            attr_writer :quantity

            # The amount of commit to grant.
            sig do
              params(
                unit_price: Float,
                access_type:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType::OrSymbol,
                credit_type_id: String,
                quantity: Float
              ).returns(T.attached_class)
            end
            def self.new(
              unit_price:,
              # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
              # dollar cost of usage. `QUANTITY` deducts the number of units used.
              access_type: nil,
              # Defaults to USD (cents) if not passed
              credit_type_id: nil,
              # This field is required unless a subscription is attached via
              # `subscription_config`.
              quantity: nil
            )
            end

            sig do
              override.returns(
                {
                  unit_price: Float,
                  access_type:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType::OrSymbol,
                  credit_type_id: String,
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
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::AccessAmount::AccessType::TaggedSymbol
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :value

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit::OrSymbol
                )
              )
            end
            attr_reader :unit

            sig do
              params(
                unit:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit::OrSymbol
              ).void
            end
            attr_writer :unit

            # Defines the length of the access schedule for each created commit/credit. The
            # value represents the number of units. Unit defaults to "PERIODS", where the
            # length of a period is determined by the recurrence_frequency.
            sig do
              params(
                value: Float,
                unit:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(value:, unit: nil)
            end

            sig do
              override.returns(
                {
                  value: Float,
                  unit:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit::OrSymbol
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
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PERIODS =
                T.let(
                  :PERIODS,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::CommitDuration::Unit::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class InvoiceAmount < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::InvoiceAmount,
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NONE =
              T.let(
                :NONE,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::TaggedSymbol
              )
            FIRST =
              T.let(
                :FIRST,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::TaggedSymbol
              )
            LAST =
              T.let(
                :LAST,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::TaggedSymbol
              )
            FIRST_AND_LAST =
              T.let(
                :FIRST_AND_LAST,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::Proration::TaggedSymbol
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access
                )
              )
            end
            attr_reader :access

            sig do
              params(
                access:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::OrHash
              ).void
            end
            attr_writer :access

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice
                )
              )
            end
            attr_reader :invoice

            sig do
              params(
                invoice:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::OrHash
              ).void
            end
            attr_writer :invoice

            # Optional rounding configuration for prorated recurring commit amounts.
            sig do
              params(
                access:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::OrHash,
                invoice:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::OrHash
              ).returns(T.attached_class)
            end
            def self.new(access: nil, invoice: nil)
            end

            sig do
              override.returns(
                {
                  access:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access,
                  invoice:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice
                }
              )
            end
            def to_hash
            end

            class Access < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access,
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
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
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice,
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end

          # Whether the created commits will use the commit rate or list rate
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MONTHLY =
              T.let(
                :MONTHLY,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            QUARTERLY =
              T.let(
                :QUARTERLY,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            SEMI_ANNUAL =
              T.let(
                :SEMI_ANNUAL,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            ANNUAL =
              T.let(
                :ANNUAL,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            WEEKLY =
              T.let(
                :WEEKLY,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            DAILY =
              T.let(
                :DAILY,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::RecurrenceFrequency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig
              )
            end
            attr_reader :apply_seat_increase_config

            sig do
              params(
                apply_seat_increase_config:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig::OrHash
              ).void
            end
            attr_writer :apply_seat_increase_config

            # ID of the subscription to configure on the recurring commit/credit.
            sig { returns(String) }
            attr_accessor :subscription_id

            # Controls when a customer can access recurring commit or credit child balances
            # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
            # each balance after payment for its billing period.
            # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
            # payment.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy::OrSymbol
                )
              )
            end
            attr_reader :access_policy

            sig do
              params(
                access_policy:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy::OrSymbol
              ).void
            end
            attr_writer :access_policy

            # If set to POOLED, allocation added per seat is pooled across the account. If set
            # to INDIVIDUAL, each seat in the subscription will have its own allocation.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation::OrSymbol
                )
              )
            end
            attr_reader :allocation

            sig do
              params(
                allocation:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation::OrSymbol
              ).void
            end
            attr_writer :allocation

            # Attach a subscription to the recurring commit/credit.
            sig do
              params(
                apply_seat_increase_config:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig::OrHash,
                subscription_id: String,
                access_policy:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy::OrSymbol,
                allocation:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              apply_seat_increase_config:,
              # ID of the subscription to configure on the recurring commit/credit.
              subscription_id:,
              # Controls when a customer can access recurring commit or credit child balances
              # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
              # each balance after payment for its billing period.
              # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
              # payment.
              access_policy: nil,
              # If set to POOLED, allocation added per seat is pooled across the account. If set
              # to INDIVIDUAL, each seat in the subscription will have its own allocation.
              allocation: nil
            )
            end

            sig do
              override.returns(
                {
                  apply_seat_increase_config:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig,
                  subscription_id: String,
                  access_policy:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy::OrSymbol,
                  allocation:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation::OrSymbol
                }
              )
            end
            def to_hash
            end

            class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Indicates whether a mid-period seat increase should be prorated.
              sig { returns(T::Boolean) }
              attr_accessor :is_prorated

              sig { params(is_prorated: T::Boolean).returns(T.attached_class) }
              def self.new(
                # Indicates whether a mid-period seat increase should be prorated.
                is_prorated:
              )
              end

              sig { override.returns({ is_prorated: T::Boolean }) }
              def to_hash
              end
            end

            # Controls when a customer can access recurring commit or credit child balances
            # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
            # each balance after payment for its billing period.
            # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
            # payment.
            module AccessPolicy
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BILLING_PERIOD_PAID =
                T.let(
                  :BILLING_PERIOD_PAID,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                )
              INITIAL_BILLING_PERIOD_PAID_ONLY =
                T.let(
                  :INITIAL_BILLING_PERIOD_PAID_ONLY,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # If set to POOLED, allocation added per seat is pooled across the account. If set
            # to INDIVIDUAL, each seat in the subscription will have its own allocation.
            module Allocation
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              POOLED =
                T.let(
                  :POOLED,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation::TaggedSymbol
                )
              INDIVIDUAL =
                T.let(
                  :INDIVIDUAL,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::SubscriptionConfig::Allocation::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class AddRecurringCredit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # The amount of commit to grant.
          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount
            )
          end
          attr_reader :access_amount

          sig do
            params(
              access_amount:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::OrHash
            ).void
          end
          attr_writer :access_amount

          # Defines the length of the access schedule for each created commit/credit. The
          # value represents the number of units. Unit defaults to "PERIODS", where the
          # length of a period is determined by the recurrence_frequency.
          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration
            )
          end
          attr_reader :commit_duration

          sig do
            params(
              commit_duration:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::OrHash
            ).void
          end
          attr_writer :commit_duration

          # Will be passed down to the individual commits
          sig { returns(Float) }
          attr_accessor :priority

          sig { returns(String) }
          attr_accessor :product_id

          # determines the start time for the first commit
          sig { returns(Time) }
          attr_accessor :starting_at

          # The date this recurring commit's or credit's periods are anchored to. Must be on
          # or before `starting_at`. If omitted, periods are anchored to `starting_at` when
          # `recurrence_frequency` is set, and to the contract's usage statement billing
          # anchor otherwise.
          sig { returns(T.nilable(Time)) }
          attr_reader :anchor_date

          sig { params(anchor_date: Time).void }
          attr_writer :anchor_date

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

          # Determines when the contract will stop creating recurring commits. optional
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

          # displayed on invoices. will be passed through to the individual commits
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
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::OrSymbol
              )
            )
          end
          attr_reader :proration

          sig do
            params(
              proration:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::OrSymbol
            ).void
          end
          attr_writer :proration

          # Optional rounding configuration for prorated recurring credit amounts.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding
              )
            )
          end
          attr_reader :proration_rounding

          sig do
            params(
              proration_rounding:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::OrHash
            ).void
          end
          attr_writer :proration_rounding

          # Whether the created commits will use the commit rate or list rate
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          # The frequency at which the recurring commits will be created. If not provided: -
          # The commits will be created on the usage invoice frequency. If provided: - The
          # period defined in the duration will correspond to this frequency. - Commits will
          # be created aligned with the recurring commit's starting_at rather than the usage
          # invoice dates. - Daily recurring commits have a limit of one per contract, and
          # are unable to be created with seat-based subscriptions
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::OrSymbol
              )
            )
          end
          attr_reader :recurrence_frequency

          sig do
            params(
              recurrence_frequency:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::OrSymbol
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
          # specifiers to contribute to a commit's or credit's drawdown. This field cannot
          # be used together with `applicable_product_ids` or `applicable_product_tags`.
          # Instead, to target usage by product or product tag, pass those values in the
          # body of `specifiers`.
          sig do
            returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifierInput]))
          end
          attr_reader :specifiers

          sig do
            params(
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash]
            ).void
          end
          attr_writer :specifiers

          # Attach a subscription to the recurring commit/credit.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig
              )
            )
          end
          attr_reader :subscription_config

          sig do
            params(
              subscription_config:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::OrHash
            ).void
          end
          attr_writer :subscription_config

          # A temporary ID that can be used to reference the recurring commit for commit
          # specific overrides.
          sig { returns(T.nilable(String)) }
          attr_reader :temporary_id

          sig { params(temporary_id: String).void }
          attr_writer :temporary_id

          sig do
            params(
              access_amount:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::OrHash,
              commit_duration:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::OrHash,
              priority: Float,
              product_id: String,
              starting_at: Time,
              anchor_date: Time,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              ending_before: Time,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration::OrHash,
              name: String,
              netsuite_sales_order_id: String,
              proration:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::OrSymbol,
              proration_rounding:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::OrHash,
              rate_type:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType::OrSymbol,
              recurrence_frequency:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::OrSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash],
              subscription_config:
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::OrHash,
              temporary_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # The amount of commit to grant.
            access_amount:,
            # Defines the length of the access schedule for each created commit/credit. The
            # value represents the number of units. Unit defaults to "PERIODS", where the
            # length of a period is determined by the recurrence_frequency.
            commit_duration:,
            # Will be passed down to the individual commits
            priority:,
            product_id:,
            # determines the start time for the first commit
            starting_at:,
            # The date this recurring commit's or credit's periods are anchored to. Must be on
            # or before `starting_at`. If omitted, periods are anchored to `starting_at` when
            # `recurrence_frequency` is set, and to the contract's usage statement billing
            # anchor otherwise.
            anchor_date: nil,
            # Will be passed down to the individual commits
            applicable_product_ids: nil,
            # Will be passed down to the individual commits
            applicable_product_tags: nil,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # Will be passed down to the individual commits
            description: nil,
            # Determines when the contract will stop creating recurring commits. optional
            ending_before: nil,
            # Optional configuration for recurring credit hierarchy access control
            hierarchy_configuration: nil,
            # displayed on invoices. will be passed through to the individual commits
            name: nil,
            # Will be passed down to the individual commits
            netsuite_sales_order_id: nil,
            # Determines whether the first and last commit will be prorated. If not provided,
            # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            proration: nil,
            # Optional rounding configuration for prorated recurring credit amounts.
            proration_rounding: nil,
            # Whether the created commits will use the commit rate or list rate
            rate_type: nil,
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
            # specifiers to contribute to a commit's or credit's drawdown. This field cannot
            # be used together with `applicable_product_ids` or `applicable_product_tags`.
            # Instead, to target usage by product or product tag, pass those values in the
            # body of `specifiers`.
            specifiers: nil,
            # Attach a subscription to the recurring commit/credit.
            subscription_config: nil,
            # A temporary ID that can be used to reference the recurring commit for commit
            # specific overrides.
            temporary_id: nil
          )
          end

          sig do
            override.returns(
              {
                access_amount:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount,
                commit_duration:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration,
                priority: Float,
                product_id: String,
                starting_at: Time,
                anchor_date: Time,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                ending_before: Time,
                hierarchy_configuration:
                  MetronomeSDK::CommitHierarchyConfiguration,
                name: String,
                netsuite_sales_order_id: String,
                proration:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::OrSymbol,
                proration_rounding:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding,
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType::OrSymbol,
                recurrence_frequency:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::OrSymbol,
                rollover_fraction: Float,
                specifiers: T::Array[MetronomeSDK::CommitSpecifierInput],
                subscription_config:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig,
                temporary_id: String
              }
            )
          end
          def to_hash
          end

          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :unit_price

            # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
            # dollar cost of usage. `QUANTITY` deducts the number of units used.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType::OrSymbol
              ).void
            end
            attr_writer :access_type

            # Defaults to USD (cents) if not passed
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # This field is required unless a subscription is attached via
            # `subscription_config`.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity

            sig { params(quantity: Float).void }
            attr_writer :quantity

            # The amount of commit to grant.
            sig do
              params(
                unit_price: Float,
                access_type:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType::OrSymbol,
                credit_type_id: String,
                quantity: Float
              ).returns(T.attached_class)
            end
            def self.new(
              unit_price:,
              # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
              # dollar cost of usage. `QUANTITY` deducts the number of units used.
              access_type: nil,
              # Defaults to USD (cents) if not passed
              credit_type_id: nil,
              # This field is required unless a subscription is attached via
              # `subscription_config`.
              quantity: nil
            )
            end

            sig do
              override.returns(
                {
                  unit_price: Float,
                  access_type:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType::OrSymbol,
                  credit_type_id: String,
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
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::AccessAmount::AccessType::TaggedSymbol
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :value

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit::OrSymbol
                )
              )
            end
            attr_reader :unit

            sig do
              params(
                unit:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit::OrSymbol
              ).void
            end
            attr_writer :unit

            # Defines the length of the access schedule for each created commit/credit. The
            # value represents the number of units. Unit defaults to "PERIODS", where the
            # length of a period is determined by the recurrence_frequency.
            sig do
              params(
                value: Float,
                unit:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(value:, unit: nil)
            end

            sig do
              override.returns(
                {
                  value: Float,
                  unit:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit::OrSymbol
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
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PERIODS =
                T.let(
                  :PERIODS,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::CommitDuration::Unit::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NONE =
              T.let(
                :NONE,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::TaggedSymbol
              )
            FIRST =
              T.let(
                :FIRST,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::TaggedSymbol
              )
            LAST =
              T.let(
                :LAST,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::TaggedSymbol
              )
            FIRST_AND_LAST =
              T.let(
                :FIRST_AND_LAST,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::Proration::TaggedSymbol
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access
                )
              )
            end
            attr_reader :access

            sig do
              params(
                access:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::OrHash
              ).void
            end
            attr_writer :access

            # Optional rounding configuration for prorated recurring credit amounts.
            sig do
              params(
                access:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::OrHash
              ).returns(T.attached_class)
            end
            def self.new(access: nil)
            end

            sig do
              override.returns(
                {
                  access:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access
                }
              )
            end
            def to_hash
            end

            class Access < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access,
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end

          # Whether the created commits will use the commit rate or list rate
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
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
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MONTHLY =
              T.let(
                :MONTHLY,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            QUARTERLY =
              T.let(
                :QUARTERLY,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            SEMI_ANNUAL =
              T.let(
                :SEMI_ANNUAL,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            ANNUAL =
              T.let(
                :ANNUAL,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            WEEKLY =
              T.let(
                :WEEKLY,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            DAILY =
              T.let(
                :DAILY,
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::RecurrenceFrequency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig
              )
            end
            attr_reader :apply_seat_increase_config

            sig do
              params(
                apply_seat_increase_config:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig::OrHash
              ).void
            end
            attr_writer :apply_seat_increase_config

            # ID of the subscription to configure on the recurring commit/credit.
            sig { returns(String) }
            attr_accessor :subscription_id

            # Controls when a customer can access recurring commit or credit child balances
            # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
            # each balance after payment for its billing period.
            # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
            # payment.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy::OrSymbol
                )
              )
            end
            attr_reader :access_policy

            sig do
              params(
                access_policy:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy::OrSymbol
              ).void
            end
            attr_writer :access_policy

            # If set to POOLED, allocation added per seat is pooled across the account. If set
            # to INDIVIDUAL, each seat in the subscription will have its own allocation.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation::OrSymbol
                )
              )
            end
            attr_reader :allocation

            sig do
              params(
                allocation:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation::OrSymbol
              ).void
            end
            attr_writer :allocation

            # Attach a subscription to the recurring commit/credit.
            sig do
              params(
                apply_seat_increase_config:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig::OrHash,
                subscription_id: String,
                access_policy:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy::OrSymbol,
                allocation:
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              apply_seat_increase_config:,
              # ID of the subscription to configure on the recurring commit/credit.
              subscription_id:,
              # Controls when a customer can access recurring commit or credit child balances
              # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
              # each balance after payment for its billing period.
              # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
              # payment.
              access_policy: nil,
              # If set to POOLED, allocation added per seat is pooled across the account. If set
              # to INDIVIDUAL, each seat in the subscription will have its own allocation.
              allocation: nil
            )
            end

            sig do
              override.returns(
                {
                  apply_seat_increase_config:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig,
                  subscription_id: String,
                  access_policy:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy::OrSymbol,
                  allocation:
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation::OrSymbol
                }
              )
            end
            def to_hash
            end

            class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Indicates whether a mid-period seat increase should be prorated.
              sig { returns(T::Boolean) }
              attr_accessor :is_prorated

              sig { params(is_prorated: T::Boolean).returns(T.attached_class) }
              def self.new(
                # Indicates whether a mid-period seat increase should be prorated.
                is_prorated:
              )
              end

              sig { override.returns({ is_prorated: T::Boolean }) }
              def to_hash
              end
            end

            # Controls when a customer can access recurring commit or credit child balances
            # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
            # each balance after payment for its billing period.
            # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
            # payment.
            module AccessPolicy
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BILLING_PERIOD_PAID =
                T.let(
                  :BILLING_PERIOD_PAID,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                )
              INITIAL_BILLING_PERIOD_PAID_ONLY =
                T.let(
                  :INITIAL_BILLING_PERIOD_PAID_ONLY,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # If set to POOLED, allocation added per seat is pooled across the account. If set
            # to INDIVIDUAL, each seat in the subscription will have its own allocation.
            module Allocation
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              POOLED =
                T.let(
                  :POOLED,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation::TaggedSymbol
                )
              INDIVIDUAL =
                T.let(
                  :INDIVIDUAL,
                  MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::SubscriptionConfig::Allocation::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class AddResellerRoyalty < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType::OrSymbol
            )
          end
          attr_accessor :reseller_type

          # Must provide at least one of applicable_product_ids or applicable_product_tags.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_ids

          sig { params(applicable_product_ids: T::Array[String]).void }
          attr_writer :applicable_product_ids

          # Must provide at least one of applicable_product_ids or applicable_product_tags.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_product_tags

          sig { params(applicable_product_tags: T::Array[String]).void }
          attr_writer :applicable_product_tags

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::AwsOptions
              )
            )
          end
          attr_reader :aws_options

          sig do
            params(
              aws_options:
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::AwsOptions::OrHash
            ).void
          end
          attr_writer :aws_options

          # Use null to indicate that the existing end timestamp should be removed.
          sig { returns(T.nilable(Time)) }
          attr_accessor :ending_before

          sig { returns(T.nilable(Float)) }
          attr_reader :fraction

          sig { params(fraction: Float).void }
          attr_writer :fraction

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::GcpOptions
              )
            )
          end
          attr_reader :gcp_options

          sig do
            params(
              gcp_options:
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::GcpOptions::OrHash
            ).void
          end
          attr_writer :gcp_options

          sig { returns(T.nilable(String)) }
          attr_reader :netsuite_reseller_id

          sig { params(netsuite_reseller_id: String).void }
          attr_writer :netsuite_reseller_id

          sig { returns(T.nilable(Float)) }
          attr_reader :reseller_contract_value

          sig { params(reseller_contract_value: Float).void }
          attr_writer :reseller_contract_value

          sig { returns(T.nilable(Time)) }
          attr_reader :starting_at

          sig { params(starting_at: Time).void }
          attr_writer :starting_at

          sig do
            params(
              reseller_type:
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType::OrSymbol,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              aws_options:
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::AwsOptions::OrHash,
              ending_before: T.nilable(Time),
              fraction: Float,
              gcp_options:
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::GcpOptions::OrHash,
              netsuite_reseller_id: String,
              reseller_contract_value: Float,
              starting_at: Time
            ).returns(T.attached_class)
          end
          def self.new(
            reseller_type:,
            # Must provide at least one of applicable_product_ids or applicable_product_tags.
            applicable_product_ids: nil,
            # Must provide at least one of applicable_product_ids or applicable_product_tags.
            applicable_product_tags: nil,
            aws_options: nil,
            # Use null to indicate that the existing end timestamp should be removed.
            ending_before: nil,
            fraction: nil,
            gcp_options: nil,
            netsuite_reseller_id: nil,
            reseller_contract_value: nil,
            starting_at: nil
          )
          end

          sig do
            override.returns(
              {
                reseller_type:
                  MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType::OrSymbol,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                aws_options:
                  MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::AwsOptions,
                ending_before: T.nilable(Time),
                fraction: Float,
                gcp_options:
                  MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::GcpOptions,
                netsuite_reseller_id: String,
                reseller_contract_value: Float,
                starting_at: Time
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
                  MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AWS =
              T.let(
                :AWS,
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType::TaggedSymbol
              )
            AWS_PRO_SERVICE =
              T.let(
                :AWS_PRO_SERVICE,
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType::TaggedSymbol
              )
            GCP =
              T.let(
                :GCP,
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType::TaggedSymbol
              )
            GCP_PRO_SERVICE =
              T.let(
                :GCP_PRO_SERVICE,
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::ResellerType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class AwsOptions < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::AwsOptions,
                  MetronomeSDK::Internal::AnyHash
                )
              end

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

            sig do
              params(
                aws_account_number: String,
                aws_offer_id: String,
                aws_payer_reference_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              aws_account_number: nil,
              aws_offer_id: nil,
              aws_payer_reference_id: nil
            )
            end

            sig do
              override.returns(
                {
                  aws_account_number: String,
                  aws_offer_id: String,
                  aws_payer_reference_id: String
                }
              )
            end
            def to_hash
            end
          end

          class GcpOptions < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::GcpOptions,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(T.nilable(String)) }
            attr_reader :gcp_account_id

            sig { params(gcp_account_id: String).void }
            attr_writer :gcp_account_id

            sig { returns(T.nilable(String)) }
            attr_reader :gcp_offer_id

            sig { params(gcp_offer_id: String).void }
            attr_writer :gcp_offer_id

            sig do
              params(gcp_account_id: String, gcp_offer_id: String).returns(
                T.attached_class
              )
            end
            def self.new(gcp_account_id: nil, gcp_offer_id: nil)
            end

            sig do
              override.returns({ gcp_account_id: String, gcp_offer_id: String })
            end
            def to_hash
            end
          end
        end

        class AddRevenueSystemConfigurationUpdate < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration
            )
          end
          attr_reader :revenue_system_configuration

          sig do
            params(
              revenue_system_configuration:
                MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::OrHash
            ).void
          end
          attr_writer :revenue_system_configuration

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule
            )
          end
          attr_reader :schedule

          sig do
            params(
              schedule:
                MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::OrHash
            ).void
          end
          attr_writer :schedule

          # Update the revenue system configuration on the contract. Currently only supports
          # adding a revenue system configuration to a contract that does not already have
          # one.
          sig do
            params(
              revenue_system_configuration:
                MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::OrHash,
              schedule:
                MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::OrHash
            ).returns(T.attached_class)
          end
          def self.new(revenue_system_configuration:, schedule:)
          end

          sig do
            override.returns(
              {
                revenue_system_configuration:
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration,
                schedule:
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule
              }
            )
          end
          def to_hash
          end

          class RevenueSystemConfiguration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod::OrSymbol
                )
              )
            end
            attr_reader :delivery_method

            sig do
              params(
                delivery_method:
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod::OrSymbol
              ).void
            end
            attr_writer :delivery_method

            # The revenue system provider type.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider::OrSymbol
                )
              )
            end
            attr_reader :provider

            sig do
              params(
                provider:
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider::OrSymbol
              ).void
            end
            attr_writer :provider

            sig { returns(T.nilable(String)) }
            attr_accessor :revenue_system_configuration_id

            sig do
              params(
                delivery_method:
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod::OrSymbol,
                provider:
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider::OrSymbol,
                revenue_system_configuration_id: T.nilable(String)
              ).returns(T.attached_class)
            end
            def self.new(
              delivery_method: nil,
              # The revenue system provider type.
              provider: nil,
              revenue_system_configuration_id: nil
            )
            end

            sig do
              override.returns(
                {
                  delivery_method:
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod::OrSymbol,
                  provider:
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider::OrSymbol,
                  revenue_system_configuration_id: T.nilable(String)
                }
              )
            end
            def to_hash
            end

            module DeliveryMethod
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DIRECT_TO_BILLING_PROVIDER =
                T.let(
                  :direct_to_billing_provider,
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
                )
              AWS_SQS =
                T.let(
                  :aws_sqs,
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
                )
              AWS_SNS =
                T.let(
                  :aws_sns,
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::DeliveryMethod::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # The revenue system provider type.
            module Provider
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              NETSUITE =
                T.let(
                  :netsuite,
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::RevenueSystemConfiguration::Provider::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # When the revenue system configuration update will take effect.
            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt::OrSymbol
              )
            end
            attr_accessor :effective_at

            sig do
              params(
                effective_at:
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # When the revenue system configuration update will take effect.
              effective_at:
            )
            end

            sig do
              override.returns(
                {
                  effective_at:
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt::OrSymbol
                }
              )
            end
            def to_hash
            end

            # When the revenue system configuration update will take effect.
            module EffectiveAt
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              START_OF_CURRENT_PERIOD =
                T.let(
                  :START_OF_CURRENT_PERIOD,
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt::TaggedSymbol
                )
              START_OF_NEXT_PERIOD =
                T.let(
                  :START_OF_NEXT_PERIOD,
                  MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::Schedule::EffectiveAt::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class AddScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddScheduledCharge,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :product_id

          # Must provide either schedule_items or recurring_schedule.
          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule
            )
          end
          attr_reader :schedule

          sig do
            params(
              schedule:
                MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::OrHash
            ).void
          end
          attr_writer :schedule

          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :custom_fields

          sig { params(custom_fields: T::Hash[Symbol, String]).void }
          attr_writer :custom_fields

          # displayed on invoices
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # This field's availability is dependent on your client's configuration.
          sig { returns(T.nilable(String)) }
          attr_reader :netsuite_sales_order_id

          sig { params(netsuite_sales_order_id: String).void }
          attr_writer :netsuite_sales_order_id

          sig do
            params(
              product_id: String,
              schedule:
                MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::OrHash,
              custom_fields: T::Hash[Symbol, String],
              name: String,
              netsuite_sales_order_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            product_id:,
            # Must provide either schedule_items or recurring_schedule.
            schedule:,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # displayed on invoices
            name: nil,
            # This field's availability is dependent on your client's configuration.
            netsuite_sales_order_id: nil
          )
          end

          sig do
            override.returns(
              {
                product_id: String,
                schedule:
                  MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule,
                custom_fields: T::Hash[Symbol, String],
                name: String,
                netsuite_sales_order_id: String
              }
            )
          end
          def to_hash
          end

          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Defaults to USD (cents) if not passed.
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # This field is only applicable to commit invoice schedules. If true, this
            # schedule will not generate an invoice.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :do_not_invoice

            sig { params(do_not_invoice: T::Boolean).void }
            attr_writer :do_not_invoice

            # Positive conversion rate from unused quantity units to the invoice currency.
            # Required when adding quantity postpaid commits. Specify invoice amount or both
            # unit_price and quantity; the invoice total must equal access quantity times this
            # rate.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity_to_fiat_conversion_rate

            sig { params(quantity_to_fiat_conversion_rate: Float).void }
            attr_writer :quantity_to_fiat_conversion_rate

            # Enter the unit price and quantity for the charge or instead only send the
            # amount. If amount is sent, the unit price is assumed to be the amount and
            # quantity is inferred to be 1.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule
                )
              )
            end
            attr_reader :recurring_schedule

            sig do
              params(
                recurring_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::OrHash
              ).void
            end
            attr_writer :recurring_schedule

            # Either provide amount or provide both unit_price and quantity.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem
                  ]
                )
              )
            end
            attr_reader :schedule_items

            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :schedule_items

            # Must provide either schedule_items or recurring_schedule.
            sig do
              params(
                credit_type_id: String,
                do_not_invoice: T::Boolean,
                quantity_to_fiat_conversion_rate: Float,
                recurring_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::OrHash,
                schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # Defaults to USD (cents) if not passed.
              credit_type_id: nil,
              # This field is only applicable to commit invoice schedules. If true, this
              # schedule will not generate an invoice.
              do_not_invoice: nil,
              # Positive conversion rate from unused quantity units to the invoice currency.
              # Required when adding quantity postpaid commits. Specify invoice amount or both
              # unit_price and quantity; the invoice total must equal access quantity times this
              # rate.
              quantity_to_fiat_conversion_rate: nil,
              # Enter the unit price and quantity for the charge or instead only send the
              # amount. If amount is sent, the unit price is assumed to be the amount and
              # quantity is inferred to be 1.
              recurring_schedule: nil,
              # Either provide amount or provide both unit_price and quantity.
              schedule_items: nil
            )
            end

            sig do
              override.returns(
                {
                  credit_type_id: String,
                  do_not_invoice: T::Boolean,
                  quantity_to_fiat_conversion_rate: Float,
                  recurring_schedule:
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule,
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem
                    ]
                }
              )
            end
            def to_hash
            end

            class RecurringSchedule < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution::OrSymbol
                )
              end
              attr_accessor :amount_distribution

              # RFC 3339 timestamp (exclusive).
              sig { returns(Time) }
              attr_accessor :ending_before

              sig do
                returns(
                  MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::OrSymbol
                )
              end
              attr_accessor :frequency

              # RFC 3339 timestamp (inclusive).
              sig { returns(Time) }
              attr_accessor :starting_at

              # Amount for the charge. Can be provided instead of unit_price and quantity. If
              # amount is sent, the unit_price is assumed to be the amount and quantity is
              # inferred to be 1.
              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              # Quantity for the charge. Will be multiplied by unit_price to determine the
              # amount and must be specified with unit_price. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              # Unit price for the charge. Will be multiplied by quantity to determine the
              # amount and must be specified with quantity. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              # Enter the unit price and quantity for the charge or instead only send the
              # amount. If amount is sent, the unit price is assumed to be the amount and
              # quantity is inferred to be 1.
              sig do
                params(
                  amount_distribution:
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution::OrSymbol,
                  ending_before: Time,
                  frequency:
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::OrSymbol,
                  starting_at: Time,
                  amount: Float,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                amount_distribution:,
                # RFC 3339 timestamp (exclusive).
                ending_before:,
                frequency:,
                # RFC 3339 timestamp (inclusive).
                starting_at:,
                # Amount for the charge. Can be provided instead of unit_price and quantity. If
                # amount is sent, the unit_price is assumed to be the amount and quantity is
                # inferred to be 1.
                amount: nil,
                # Quantity for the charge. Will be multiplied by unit_price to determine the
                # amount and must be specified with unit_price. If specified amount cannot be
                # provided.
                quantity: nil,
                # Unit price for the charge. Will be multiplied by quantity to determine the
                # amount and must be specified with quantity. If specified amount cannot be
                # provided.
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    amount_distribution:
                      MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution::OrSymbol,
                    ending_before: Time,
                    frequency:
                      MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::OrSymbol,
                    starting_at: Time,
                    amount: Float,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end

              module AmountDistribution
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DIVIDED =
                  T.let(
                    :DIVIDED,
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )
                DIVIDED_ROUNDED =
                  T.let(
                    :DIVIDED_ROUNDED,
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )
                EACH =
                  T.let(
                    :EACH,
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::AmountDistribution::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              module Frequency
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MONTHLY =
                  T.let(
                    :MONTHLY,
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                QUARTERLY =
                  T.let(
                    :QUARTERLY,
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                SEMI_ANNUAL =
                  T.let(
                    :SEMI_ANNUAL,
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                ANNUAL =
                  T.let(
                    :ANNUAL,
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )
                WEEKLY =
                  T.let(
                    :WEEKLY,
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::RecurringSchedule::Frequency::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::Schedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # timestamp of the scheduled event
              sig { returns(Time) }
              attr_accessor :timestamp

              # Amount for the charge. Can be provided instead of unit_price and quantity. If
              # amount is sent, the unit_price is assumed to be the amount and quantity is
              # inferred to be 1.
              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              # Quantity for the charge. Will be multiplied by unit_price to determine the
              # amount and must be specified with unit_price. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              # Unit price for the charge. Will be multiplied by quantity to determine the
              # amount and must be specified with quantity. If specified amount cannot be
              # provided.
              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  timestamp: Time,
                  amount: Float,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                # timestamp of the scheduled event
                timestamp:,
                # Amount for the charge. Can be provided instead of unit_price and quantity. If
                # amount is sent, the unit_price is assumed to be the amount and quantity is
                # inferred to be 1.
                amount: nil,
                # Quantity for the charge. Will be multiplied by unit_price to determine the
                # amount and must be specified with unit_price. If specified amount cannot be
                # provided.
                quantity: nil,
                # Unit price for the charge. Will be multiplied by quantity to determine the
                # amount and must be specified with quantity. If specified amount cannot be
                # provided.
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    timestamp: Time,
                    amount: Float,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end
            end
          end
        end

        class AddSpendTracker < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddSpendTracker,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Human-readable identifier, unique per contract.
          sig { returns(String) }
          attr_accessor :alias_

          sig do
            returns(
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier
              ]
            )
          end
          attr_accessor :applicable_spend_specifiers

          sig { returns(String) }
          attr_accessor :credit_type_id

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ResetFrequency::OrSymbol
            )
          end
          attr_accessor :reset_frequency

          sig do
            params(
              alias_: String,
              applicable_spend_specifiers:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::OrHash
                ],
              credit_type_id: String,
              reset_frequency:
                MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ResetFrequency::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Human-readable identifier, unique per contract.
            alias_:,
            applicable_spend_specifiers:,
            credit_type_id:,
            reset_frequency:
          )
          end

          sig do
            override.returns(
              {
                alias_: String,
                applicable_spend_specifiers:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier
                  ],
                credit_type_id: String,
                reset_frequency:
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ResetFrequency::OrSymbol
              }
            )
          end
          def to_hash
          end

          class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source::OrSymbol
                ]
              )
            end
            attr_accessor :sources

            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType::OrSymbol
              )
            end
            attr_accessor :spend_type

            # Filter by whether the spend was discounted. Defaults to ANY if omitted.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
                )
              )
            end
            attr_reader :discounted

            sig do
              params(
                discounted:
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
              ).void
            end
            attr_writer :discounted

            sig do
              params(
                sources:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source::OrSymbol
                  ],
                spend_type:
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType::OrSymbol,
                discounted:
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              sources:,
              spend_type:,
              # Filter by whether the spend was discounted. Defaults to ANY if omitted.
              discounted: nil
            )
            end

            sig do
              override.returns(
                {
                  sources:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source::OrSymbol
                    ],
                  spend_type:
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType::OrSymbol,
                  discounted:
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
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
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              THRESHOLD_RECHARGE =
                T.let(
                  :THRESHOLD_RECHARGE,
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
                )
              MANUAL =
                T.let(
                  :MANUAL,
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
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
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              COMMIT_PURCHASE =
                T.let(
                  :COMMIT_PURCHASE,
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::SpendType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Filter by whether the spend was discounted. Defaults to ANY if omitted.
            module Discounted
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ANY =
                T.let(
                  :ANY,
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
                )
              DISCOUNTED_ONLY =
                T.let(
                  :DISCOUNTED_ONLY,
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
                )
              UNDISCOUNTED_ONLY =
                T.let(
                  :UNDISCOUNTED_ONLY,
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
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
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ResetFrequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            BILLING_PERIOD =
              T.let(
                :BILLING_PERIOD,
                MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ResetFrequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddSpendTracker::ResetFrequency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class AddSubscription < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::AddSubscription,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddSubscription::CollectionSchedule::OrSymbol
            )
          end
          attr_accessor :collection_schedule

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration
            )
          end
          attr_reader :proration

          sig do
            params(
              proration:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::OrHash
            ).void
          end
          attr_writer :proration

          sig do
            returns(
              MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate
            )
          end
          attr_reader :subscription_rate

          sig do
            params(
              subscription_rate:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::OrHash
            ).void
          end
          attr_writer :subscription_rate

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig
              )
            )
          end
          attr_reader :billing_cycle_config

          sig do
            params(
              billing_cycle_config:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::OrHash
            ).void
          end
          attr_writer :billing_cycle_config

          # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :custom_fields

          sig { params(custom_fields: T::Hash[Symbol, String]).void }
          attr_writer :custom_fields

          sig { returns(T.nilable(String)) }
          attr_reader :description

          sig { params(description: String).void }
          attr_writer :description

          # Exclusive end time for the subscription. If not provided, subscription inherits
          # contract end date.
          sig { returns(T.nilable(Time)) }
          attr_reader :ending_before

          sig { params(ending_before: Time).void }
          attr_writer :ending_before

          # The initial quantity for the subscription. It must be non-negative value.
          # Required if quantity_management_mode is QUANTITY_ONLY.
          sig { returns(T.nilable(Float)) }
          attr_reader :initial_quantity

          sig { params(initial_quantity: Float).void }
          attr_writer :initial_quantity

          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig
              )
            )
          end
          attr_reader :payment_gate_config

          sig do
            params(
              payment_gate_config:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::OrHash
            ).void
          end
          attr_writer :payment_gate_config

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
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode::OrSymbol
              )
            )
          end
          attr_reader :quantity_management_mode

          sig do
            params(
              quantity_management_mode:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode::OrSymbol
            ).void
          end
          attr_writer :quantity_management_mode

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::AddSubscription::SeatConfig
              )
            )
          end
          attr_reader :seat_config

          sig do
            params(
              seat_config:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::SeatConfig::OrHash
            ).void
          end
          attr_writer :seat_config

          # Inclusive start time for the subscription. If not provided, defaults to contract
          # start date
          sig { returns(T.nilable(Time)) }
          attr_reader :starting_at

          sig { params(starting_at: Time).void }
          attr_writer :starting_at

          # A temporary ID used to reference the subscription in recurring commit/credit
          # subscription configs created within the same payload.
          sig { returns(T.nilable(String)) }
          attr_reader :temporary_id

          sig { params(temporary_id: String).void }
          attr_writer :temporary_id

          sig do
            params(
              collection_schedule:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::CollectionSchedule::OrSymbol,
              proration:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::OrHash,
              subscription_rate:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::OrHash,
              billing_cycle_config:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::OrHash,
              custom_fields: T::Hash[Symbol, String],
              description: String,
              ending_before: Time,
              initial_quantity: Float,
              name: String,
              payment_gate_config:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::OrHash,
              quantity_management_mode:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode::OrSymbol,
              seat_config:
                MetronomeSDK::V2::ContractEditParams::AddSubscription::SeatConfig::OrHash,
              starting_at: Time,
              temporary_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            collection_schedule:,
            proration:,
            subscription_rate:,
            billing_cycle_config: nil,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            description: nil,
            # Exclusive end time for the subscription. If not provided, subscription inherits
            # contract end date.
            ending_before: nil,
            # The initial quantity for the subscription. It must be non-negative value.
            # Required if quantity_management_mode is QUANTITY_ONLY.
            initial_quantity: nil,
            name: nil,
            payment_gate_config: nil,
            # Determines how the subscription's quantity is controlled. Defaults to
            # QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
            # directly on the subscription. `initial_quantity` must be provided with this
            # option. Compatible with recurring commits/credits that use POOLED allocation.
            # **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
            # user_123) to increment and decrement a subscription quantity, rather than
            # directly providing the quantity. You must use a **SEAT_BASED** subscription to
            # use a linked recurring credit with an allocation per seat. `seat_config` must be
            # provided with this option.
            quantity_management_mode: nil,
            seat_config: nil,
            # Inclusive start time for the subscription. If not provided, defaults to contract
            # start date
            starting_at: nil,
            # A temporary ID used to reference the subscription in recurring commit/credit
            # subscription configs created within the same payload.
            temporary_id: nil
          )
          end

          sig do
            override.returns(
              {
                collection_schedule:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::CollectionSchedule::OrSymbol,
                proration:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration,
                subscription_rate:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate,
                billing_cycle_config:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig,
                custom_fields: T::Hash[Symbol, String],
                description: String,
                ending_before: Time,
                initial_quantity: Float,
                name: String,
                payment_gate_config:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig,
                quantity_management_mode:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode::OrSymbol,
                seat_config:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SeatConfig,
                starting_at: Time,
                temporary_id: String
              }
            )
          end
          def to_hash
          end

          module CollectionSchedule
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::CollectionSchedule
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ADVANCE =
              T.let(
                :ADVANCE,
                MetronomeSDK::V2::ContractEditParams::AddSubscription::CollectionSchedule::TaggedSymbol
              )
            ARREARS =
              T.let(
                :ARREARS,
                MetronomeSDK::V2::ContractEditParams::AddSubscription::CollectionSchedule::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::CollectionSchedule::TaggedSymbol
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
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Indicates how mid-period quantity adjustments are invoiced.
            # **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
            # quantity increase will be billed immediately on the scheduled date.
            # **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
            # in-arrears at the end of the period.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior::OrSymbol
                )
              )
            end
            attr_reader :invoice_behavior

            sig do
              params(
                invoice_behavior:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior::OrSymbol
              ).void
            end
            attr_writer :invoice_behavior

            # Indicates if the partial period will be prorated or charged a full amount.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :is_prorated

            sig { params(is_prorated: T::Boolean).void }
            attr_writer :is_prorated

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding
                )
              )
            end
            attr_reader :rounding

            sig do
              params(
                rounding:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::OrHash
              ).void
            end
            attr_writer :rounding

            sig do
              params(
                invoice_behavior:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior::OrSymbol,
                is_prorated: T::Boolean,
                rounding:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # Indicates how mid-period quantity adjustments are invoiced.
              # **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
              # quantity increase will be billed immediately on the scheduled date.
              # **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
              # in-arrears at the end of the period.
              invoice_behavior: nil,
              # Indicates if the partial period will be prorated or charged a full amount.
              is_prorated: nil,
              rounding: nil
            )
            end

            sig do
              override.returns(
                {
                  invoice_behavior:
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior::OrSymbol,
                  is_prorated: T::Boolean,
                  rounding:
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding
                }
              )
            end
            def to_hash
            end

            # Indicates how mid-period quantity adjustments are invoiced.
            # **BILL_IMMEDIATELY**: Only available when collection schedule is `ADVANCE`. The
            # quantity increase will be billed immediately on the scheduled date.
            # **BILL_ON_NEXT_COLLECTION_DATE**: The quantity increase will be billed for
            # in-arrears at the end of the period.
            module InvoiceBehavior
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BILL_IMMEDIATELY =
                T.let(
                  :BILL_IMMEDIATELY,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior::TaggedSymbol
                )
              BILL_ON_NEXT_COLLECTION_DATE =
                T.let(
                  :BILL_ON_NEXT_COLLECTION_DATE,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::InvoiceBehavior::TaggedSymbol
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
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding,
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
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::AddSubscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end

          class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Frequency to bill subscription with. Together with product_id, must match
            # existing rate on the rate card.
            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::OrSymbol
              )
            end
            attr_accessor :billing_frequency

            # Must be subscription type product
            sig { returns(String) }
            attr_accessor :product_id

            sig do
              params(
                billing_frequency:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::OrSymbol,
                product_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              # Frequency to bill subscription with. Together with product_id, must match
              # existing rate on the rate card.
              billing_frequency:,
              # Must be subscription type product
              product_id:
            )
            end

            sig do
              override.returns(
                {
                  billing_frequency:
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::OrSymbol,
                  product_id: String
                }
              )
            end
            def to_hash
            end

            # Frequency to bill subscription with. Together with product_id, must match
            # existing rate on the rate card.
            module BillingFrequency
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              MONTHLY =
                T.let(
                  :MONTHLY,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )
              QUARTERLY =
                T.let(
                  :QUARTERLY,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )
              SEMI_ANNUAL =
                T.let(
                  :SEMI_ANNUAL,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )
              ANNUAL =
                T.let(
                  :ANNUAL,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )
              WEEKLY =
                T.let(
                  :WEEKLY,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class BillingCycleConfig < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # The date to anchor the billing cycle to. If omitted, defaults to the contract's
            # usage invoice billing cycle anchor date.
            sig { returns(T.nilable(Time)) }
            attr_reader :anchor_date

            sig { params(anchor_date: Time).void }
            attr_writer :anchor_date

            # Controls whether this subscription consolidates onto usage invoices or gets its
            # own scheduled invoice. Defaults to ON_USAGE_INVOICE if omitted.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement::OrSymbol
                )
              )
            end
            attr_reader :invoice_placement

            sig do
              params(
                invoice_placement:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement::OrSymbol
              ).void
            end
            attr_writer :invoice_placement

            sig do
              params(
                anchor_date: Time,
                invoice_placement:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The date to anchor the billing cycle to. If omitted, defaults to the contract's
              # usage invoice billing cycle anchor date.
              anchor_date: nil,
              # Controls whether this subscription consolidates onto usage invoices or gets its
              # own scheduled invoice. Defaults to ON_USAGE_INVOICE if omitted.
              invoice_placement: nil
            )
            end

            sig do
              override.returns(
                {
                  anchor_date: Time,
                  invoice_placement:
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement::OrSymbol
                }
              )
            end
            def to_hash
            end

            # Controls whether this subscription consolidates onto usage invoices or gets its
            # own scheduled invoice. Defaults to ON_USAGE_INVOICE if omitted.
            module InvoicePlacement
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ON_SCHEDULED_INVOICE =
                T.let(
                  :ON_SCHEDULED_INVOICE,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
                )
              ON_USAGE_INVOICE =
                T.let(
                  :ON_USAGE_INVOICE,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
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
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Gate access to the subscription based on successful collection of payment.
            # Select STRIPE for Metronome to facilitate payment via Stripe.
            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType::OrSymbol
              )
            end
            attr_accessor :payment_gate_type

            # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            # not wish Metronome to calculate tax on your behalf. Leaving this field blank
            # will default to NONE.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType::OrSymbol
                )
              )
            end
            attr_reader :tax_type

            sig do
              params(
                tax_type:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType::OrSymbol
              ).void
            end
            attr_writer :tax_type

            sig do
              params(
                payment_gate_type:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType::OrSymbol,
                tax_type:
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Gate access to the subscription based on successful collection of payment.
              # Select STRIPE for Metronome to facilitate payment via Stripe.
              payment_gate_type:,
              # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
              # not wish Metronome to calculate tax on your behalf. Leaving this field blank
              # will default to NONE.
              tax_type: nil
            )
            end

            sig do
              override.returns(
                {
                  payment_gate_type:
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType::OrSymbol,
                  tax_type:
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType::OrSymbol
                }
              )
            end
            def to_hash
            end

            # Gate access to the subscription based on successful collection of payment.
            # Select STRIPE for Metronome to facilitate payment via Stripe.
            module PaymentGateType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STRIPE =
                T.let(
                  :STRIPE,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            # not wish Metronome to calculate tax on your behalf. Leaving this field blank
            # will default to NONE.
            module TaxType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              NONE =
                T.let(
                  :NONE,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType::TaggedSymbol
                )
              STRIPE =
                T.let(
                  :STRIPE,
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::AddSubscription::PaymentGateConfig::TaxType::TaggedSymbol
                  ]
                )
              end
              def self.values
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
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SEAT_BASED =
              T.let(
                :SEAT_BASED,
                MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode::TaggedSymbol
              )
            QUANTITY_ONLY =
              T.let(
                :QUANTITY_ONLY,
                MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::QuantityManagementMode::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class SeatConfig < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::AddSubscription::SeatConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # The initial assigned seats on this subscription.
            sig { returns(T::Array[String]) }
            attr_accessor :initial_seat_ids

            # The property name, sent on usage events, that identifies the seat ID associated
            # with the usage event. For example, the property name might be seat_id or
            # user_id. The property must be set as a group key on billable metrics and a
            # presentation/pricing group key on contract products. This allows linked
            # recurring credits with an allocation per seat to be consumed by only one seat's
            # usage.
            sig { returns(String) }
            attr_accessor :seat_group_key

            # The initial amount of unassigned seats on this subscription.
            sig { returns(T.nilable(Float)) }
            attr_reader :initial_unassigned_seats

            sig { params(initial_unassigned_seats: Float).void }
            attr_writer :initial_unassigned_seats

            sig do
              params(
                initial_seat_ids: T::Array[String],
                seat_group_key: String,
                initial_unassigned_seats: Float
              ).returns(T.attached_class)
            end
            def self.new(
              # The initial assigned seats on this subscription.
              initial_seat_ids:,
              # The property name, sent on usage events, that identifies the seat ID associated
              # with the usage event. For example, the property name might be seat_id or
              # user_id. The property must be set as a group key on billable metrics and a
              # presentation/pricing group key on contract products. This allows linked
              # recurring credits with an allocation per seat to be consumed by only one seat's
              # usage.
              seat_group_key:,
              # The initial amount of unassigned seats on this subscription.
              initial_unassigned_seats: nil
            )
            end

            sig do
              override.returns(
                {
                  initial_seat_ids: T::Array[String],
                  seat_group_key: String,
                  initial_unassigned_seats: Float
                }
              )
            end
            def to_hash
            end
          end
        end

        class ArchiveCommit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::ArchiveCommit,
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

        class ArchiveCredit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::ArchiveCredit,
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

        class ArchiveScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::ArchiveScheduledCharge,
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

        class RemoveOverride < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::RemoveOverride,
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

        class UpdateCommit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::UpdateCommit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :commit_id

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule
              )
            )
          end
          attr_reader :access_schedule

          sig do
            params(
              access_schedule:
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::OrHash
            ).void
          end
          attr_writer :access_schedule

          # Which products the commit applies to. If applicable_product_ids,
          # applicable_product_tags or specifiers are not provided, the commit applies to
          # all products.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :applicable_product_ids

          # Which tags the commit applies to. If applicable_product_ids,
          # applicable_product_tags or specifiers are not provided, the commit applies to
          # all products.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :applicable_product_tags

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

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule
              )
            )
          end
          attr_reader :invoice_schedule

          sig do
            params(
              invoice_schedule:
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::OrHash
            ).void
          end
          attr_writer :invoice_schedule

          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          sig { returns(T.nilable(String)) }
          attr_accessor :netsuite_sales_order_id

          sig { returns(T.nilable(Float)) }
          attr_accessor :priority

          sig { returns(T.nilable(String)) }
          attr_reader :product_id

          sig { params(product_id: String).void }
          attr_writer :product_id

          # If provided, updates the commit to use the specified rate type for current and
          # future invoices. Previously finalized invoices will need to be voided and
          # regenerated to reflect the rate type change.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          sig { returns(T.nilable(Float)) }
          attr_accessor :rollover_fraction

          sig do
            params(
              commit_id: String,
              access_schedule:
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::OrHash,
              applicable_product_ids: T.nilable(T::Array[String]),
              applicable_product_tags: T.nilable(T::Array[String]),
              description: String,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration::OrHash,
              invoice_schedule:
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::OrHash,
              name: String,
              netsuite_sales_order_id: T.nilable(String),
              priority: T.nilable(Float),
              product_id: String,
              rate_type:
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType::OrSymbol,
              rollover_fraction: T.nilable(Float)
            ).returns(T.attached_class)
          end
          def self.new(
            commit_id:,
            access_schedule: nil,
            # Which products the commit applies to. If applicable_product_ids,
            # applicable_product_tags or specifiers are not provided, the commit applies to
            # all products.
            applicable_product_ids: nil,
            # Which tags the commit applies to. If applicable_product_ids,
            # applicable_product_tags or specifiers are not provided, the commit applies to
            # all products.
            applicable_product_tags: nil,
            description: nil,
            # Optional configuration for commit hierarchy access control
            hierarchy_configuration: nil,
            invoice_schedule: nil,
            name: nil,
            netsuite_sales_order_id: nil,
            priority: nil,
            product_id: nil,
            # If provided, updates the commit to use the specified rate type for current and
            # future invoices. Previously finalized invoices will need to be voided and
            # regenerated to reflect the rate type change.
            rate_type: nil,
            rollover_fraction: nil
          )
          end

          sig do
            override.returns(
              {
                commit_id: String,
                access_schedule:
                  MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule,
                applicable_product_ids: T.nilable(T::Array[String]),
                applicable_product_tags: T.nilable(T::Array[String]),
                description: String,
                hierarchy_configuration:
                  MetronomeSDK::CommitHierarchyConfiguration,
                invoice_schedule:
                  MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule,
                name: String,
                netsuite_sales_order_id: T.nilable(String),
                priority: T.nilable(Float),
                product_id: String,
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType::OrSymbol,
                rollover_fraction: T.nilable(Float)
              }
            )
          end
          def to_hash
          end

          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::AddScheduleItem
                  ]
                )
              )
            end
            attr_reader :add_schedule_items

            sig do
              params(
                add_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::AddScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :add_schedule_items

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::RemoveScheduleItem
                  ]
                )
              )
            end
            attr_reader :remove_schedule_items

            sig do
              params(
                remove_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::RemoveScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :remove_schedule_items

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::UpdateScheduleItem
                  ]
                )
              )
            end
            attr_reader :update_schedule_items

            sig do
              params(
                update_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::UpdateScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :update_schedule_items

            sig do
              params(
                add_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::AddScheduleItem::OrHash
                  ],
                remove_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::RemoveScheduleItem::OrHash
                  ],
                update_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::UpdateScheduleItem::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              add_schedule_items: nil,
              remove_schedule_items: nil,
              update_schedule_items: nil
            )
            end

            sig do
              override.returns(
                {
                  add_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::AddScheduleItem
                    ],
                  remove_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::RemoveScheduleItem
                    ],
                  update_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::UpdateScheduleItem
                    ]
                }
              )
            end
            def to_hash
            end

            class AddScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::AddScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(Float) }
              attr_accessor :amount

              sig { returns(Time) }
              attr_accessor :ending_before

              sig { returns(Time) }
              attr_accessor :starting_at

              sig do
                params(
                  amount: Float,
                  ending_before: Time,
                  starting_at: Time
                ).returns(T.attached_class)
              end
              def self.new(amount:, ending_before:, starting_at:)
              end

              sig do
                override.returns(
                  { amount: Float, ending_before: Time, starting_at: Time }
                )
              end
              def to_hash
              end
            end

            class RemoveScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::RemoveScheduleItem,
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

            class UpdateScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::AccessSchedule::UpdateScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(String) }
              attr_accessor :id

              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              sig { returns(T.nilable(Time)) }
              attr_reader :ending_before

              sig { params(ending_before: Time).void }
              attr_writer :ending_before

              sig { returns(T.nilable(Time)) }
              attr_reader :starting_at

              sig { params(starting_at: Time).void }
              attr_writer :starting_at

              sig do
                params(
                  id: String,
                  amount: Float,
                  ending_before: Time,
                  starting_at: Time
                ).returns(T.attached_class)
              end
              def self.new(
                id:,
                amount: nil,
                ending_before: nil,
                starting_at: nil
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    amount: Float,
                    ending_before: Time,
                    starting_at: Time
                  }
                )
              end
              def to_hash
              end
            end
          end

          class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::AddScheduleItem
                  ]
                )
              )
            end
            attr_reader :add_schedule_items

            sig do
              params(
                add_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::AddScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :add_schedule_items

            # Updated fiat minor units (for example, USD cents) charged per unused native
            # unit. Omit to retain the current rate when editing quantity or dates. Only
            # supported for quantity postpaid commits; omit invoice item amounts, quantities,
            # and unit prices.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity_to_fiat_conversion_rate

            sig { params(quantity_to_fiat_conversion_rate: Float).void }
            attr_writer :quantity_to_fiat_conversion_rate

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::RemoveScheduleItem
                  ]
                )
              )
            end
            attr_reader :remove_schedule_items

            sig do
              params(
                remove_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::RemoveScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :remove_schedule_items

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::UpdateScheduleItem
                  ]
                )
              )
            end
            attr_reader :update_schedule_items

            sig do
              params(
                update_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::UpdateScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :update_schedule_items

            sig do
              params(
                add_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::AddScheduleItem::OrHash
                  ],
                quantity_to_fiat_conversion_rate: Float,
                remove_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::RemoveScheduleItem::OrHash
                  ],
                update_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::UpdateScheduleItem::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              add_schedule_items: nil,
              # Updated fiat minor units (for example, USD cents) charged per unused native
              # unit. Omit to retain the current rate when editing quantity or dates. Only
              # supported for quantity postpaid commits; omit invoice item amounts, quantities,
              # and unit prices.
              quantity_to_fiat_conversion_rate: nil,
              remove_schedule_items: nil,
              update_schedule_items: nil
            )
            end

            sig do
              override.returns(
                {
                  add_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::AddScheduleItem
                    ],
                  quantity_to_fiat_conversion_rate: Float,
                  remove_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::RemoveScheduleItem
                    ],
                  update_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::UpdateScheduleItem
                    ]
                }
              )
            end
            def to_hash
            end

            class AddScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::AddScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(Time) }
              attr_accessor :timestamp

              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  timestamp: Time,
                  amount: Float,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                timestamp:,
                amount: nil,
                quantity: nil,
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    timestamp: Time,
                    amount: Float,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end
            end

            class RemoveScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::RemoveScheduleItem,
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

            class UpdateScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCommit::InvoiceSchedule::UpdateScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(String) }
              attr_accessor :id

              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              sig { returns(T.nilable(Time)) }
              attr_reader :timestamp

              sig { params(timestamp: Time).void }
              attr_writer :timestamp

              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  id: String,
                  amount: Float,
                  quantity: Float,
                  timestamp: Time,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                id:,
                amount: nil,
                quantity: nil,
                timestamp: nil,
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    amount: Float,
                    quantity: Float,
                    timestamp: Time,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end
            end
          end

          # If provided, updates the commit to use the specified rate type for current and
          # future invoices. Previously finalized invoices will need to be voided and
          # regenerated to reflect the rate type change.
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType::TaggedSymbol
              )
            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateCommit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class UpdateCredit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::UpdateCredit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :credit_id

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule
              )
            )
          end
          attr_reader :access_schedule

          sig do
            params(
              access_schedule:
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::OrHash
            ).void
          end
          attr_writer :access_schedule

          # Which products the credit applies to. If applicable_product_ids,
          # applicable_product_tags or specifiers are not provided, the credit applies to
          # all products.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :applicable_product_ids

          # Which tags the credit applies to. If applicable_product_ids,
          # applicable_product_tags or specifiers are not provided, the credit applies to
          # all products.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :applicable_product_tags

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

          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          sig { returns(T.nilable(String)) }
          attr_accessor :netsuite_sales_order_id

          sig { returns(T.nilable(Float)) }
          attr_accessor :priority

          sig { returns(T.nilable(String)) }
          attr_reader :product_id

          sig { params(product_id: String).void }
          attr_writer :product_id

          # If provided, updates the credit to use the specified rate type for current and
          # future invoices. Previously finalized invoices will need to be voided and
          # regenerated to reflect the rate type change.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          sig { returns(T.nilable(Float)) }
          attr_accessor :rollover_fraction

          sig do
            params(
              credit_id: String,
              access_schedule:
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::OrHash,
              applicable_product_ids: T.nilable(T::Array[String]),
              applicable_product_tags: T.nilable(T::Array[String]),
              description: String,
              hierarchy_configuration:
                MetronomeSDK::CommitHierarchyConfiguration::OrHash,
              name: String,
              netsuite_sales_order_id: T.nilable(String),
              priority: T.nilable(Float),
              product_id: String,
              rate_type:
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType::OrSymbol,
              rollover_fraction: T.nilable(Float)
            ).returns(T.attached_class)
          end
          def self.new(
            credit_id:,
            access_schedule: nil,
            # Which products the credit applies to. If applicable_product_ids,
            # applicable_product_tags or specifiers are not provided, the credit applies to
            # all products.
            applicable_product_ids: nil,
            # Which tags the credit applies to. If applicable_product_ids,
            # applicable_product_tags or specifiers are not provided, the credit applies to
            # all products.
            applicable_product_tags: nil,
            description: nil,
            # Optional configuration for commit hierarchy access control
            hierarchy_configuration: nil,
            name: nil,
            netsuite_sales_order_id: nil,
            priority: nil,
            product_id: nil,
            # If provided, updates the credit to use the specified rate type for current and
            # future invoices. Previously finalized invoices will need to be voided and
            # regenerated to reflect the rate type change.
            rate_type: nil,
            rollover_fraction: nil
          )
          end

          sig do
            override.returns(
              {
                credit_id: String,
                access_schedule:
                  MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule,
                applicable_product_ids: T.nilable(T::Array[String]),
                applicable_product_tags: T.nilable(T::Array[String]),
                description: String,
                hierarchy_configuration:
                  MetronomeSDK::CommitHierarchyConfiguration,
                name: String,
                netsuite_sales_order_id: T.nilable(String),
                priority: T.nilable(Float),
                product_id: String,
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType::OrSymbol,
                rollover_fraction: T.nilable(Float)
              }
            )
          end
          def to_hash
          end

          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::AddScheduleItem
                  ]
                )
              )
            end
            attr_reader :add_schedule_items

            sig do
              params(
                add_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::AddScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :add_schedule_items

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::RemoveScheduleItem
                  ]
                )
              )
            end
            attr_reader :remove_schedule_items

            sig do
              params(
                remove_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::RemoveScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :remove_schedule_items

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::UpdateScheduleItem
                  ]
                )
              )
            end
            attr_reader :update_schedule_items

            sig do
              params(
                update_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::UpdateScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :update_schedule_items

            sig do
              params(
                add_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::AddScheduleItem::OrHash
                  ],
                remove_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::RemoveScheduleItem::OrHash
                  ],
                update_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::UpdateScheduleItem::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              add_schedule_items: nil,
              remove_schedule_items: nil,
              update_schedule_items: nil
            )
            end

            sig do
              override.returns(
                {
                  add_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::AddScheduleItem
                    ],
                  remove_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::RemoveScheduleItem
                    ],
                  update_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::UpdateScheduleItem
                    ]
                }
              )
            end
            def to_hash
            end

            class AddScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::AddScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(Float) }
              attr_accessor :amount

              sig { returns(Time) }
              attr_accessor :ending_before

              sig { returns(Time) }
              attr_accessor :starting_at

              sig do
                params(
                  amount: Float,
                  ending_before: Time,
                  starting_at: Time
                ).returns(T.attached_class)
              end
              def self.new(amount:, ending_before:, starting_at:)
              end

              sig do
                override.returns(
                  { amount: Float, ending_before: Time, starting_at: Time }
                )
              end
              def to_hash
              end
            end

            class RemoveScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::RemoveScheduleItem,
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

            class UpdateScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateCredit::AccessSchedule::UpdateScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(String) }
              attr_accessor :id

              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              sig { returns(T.nilable(Time)) }
              attr_reader :ending_before

              sig { params(ending_before: Time).void }
              attr_writer :ending_before

              sig { returns(T.nilable(Time)) }
              attr_reader :starting_at

              sig { params(starting_at: Time).void }
              attr_writer :starting_at

              sig do
                params(
                  id: String,
                  amount: Float,
                  ending_before: Time,
                  starting_at: Time
                ).returns(T.attached_class)
              end
              def self.new(
                id:,
                amount: nil,
                ending_before: nil,
                starting_at: nil
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    amount: Float,
                    ending_before: Time,
                    starting_at: Time
                  }
                )
              end
              def to_hash
              end
            end
          end

          # If provided, updates the credit to use the specified rate type for current and
          # future invoices. Previously finalized invoices will need to be voided and
          # regenerated to reflect the rate type change.
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType::TaggedSymbol
              )
            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateCredit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class UpdatePrepaidBalanceThresholdConfiguration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit
              )
            )
          end
          attr_reader :commit

          sig do
            params(
              commit:
                MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::OrHash
            ).void
          end
          attr_writer :commit

          # If provided, the threshold, recharge-to amount, and the resulting threshold
          # commit amount will be in terms of this credit type instead of the fiat currency.
          sig { returns(T.nilable(String)) }
          attr_accessor :custom_credit_type_id

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration
              )
            )
          end
          attr_reader :discount_configuration

          sig do
            params(
              discount_configuration:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::OrHash
                )
            ).void
          end
          attr_writer :discount_configuration

          # When set to false, the contract will not be evaluated against the
          # threshold_amount. Toggling to true will result an immediate evaluation,
          # regardless of prior state.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :is_enabled

          sig { params(is_enabled: T::Boolean).void }
          attr_writer :is_enabled

          sig { returns(T.nilable(MetronomeSDK::PaymentGateConfigV2)) }
          attr_reader :payment_gate_config

          sig do
            params(
              payment_gate_config: MetronomeSDK::PaymentGateConfigV2::OrHash
            ).void
          end
          attr_writer :payment_gate_config

          # Specify the amount the balance should be recharged to.
          sig { returns(T.nilable(Float)) }
          attr_reader :recharge_to_amount

          sig { params(recharge_to_amount: Float).void }
          attr_writer :recharge_to_amount

          # Specify the threshold amount for the contract. Each time the contract's balance
          # lowers to this amount, a threshold charge will be initiated.
          sig { returns(T.nilable(Float)) }
          attr_reader :threshold_amount

          sig { params(threshold_amount: Float).void }
          attr_writer :threshold_amount

          # Determines which balances are excluded from remaining balance calculation for
          # threshold billing.
          sig do
            returns(
              T.nilable(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier
                ]
              )
            )
          end
          attr_accessor :threshold_balance_specifiers

          sig do
            params(
              commit:
                MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::OrHash,
              custom_credit_type_id: T.nilable(String),
              discount_configuration:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::OrHash
                ),
              is_enabled: T::Boolean,
              payment_gate_config: MetronomeSDK::PaymentGateConfigV2::OrHash,
              recharge_to_amount: Float,
              threshold_amount: Float,
              threshold_balance_specifiers:
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::OrHash
                  ]
                )
            ).returns(T.attached_class)
          end
          def self.new(
            commit: nil,
            # If provided, the threshold, recharge-to amount, and the resulting threshold
            # commit amount will be in terms of this credit type instead of the fiat currency.
            custom_credit_type_id: nil,
            discount_configuration: nil,
            # When set to false, the contract will not be evaluated against the
            # threshold_amount. Toggling to true will result an immediate evaluation,
            # regardless of prior state.
            is_enabled: nil,
            payment_gate_config: nil,
            # Specify the amount the balance should be recharged to.
            recharge_to_amount: nil,
            # Specify the threshold amount for the contract. Each time the contract's balance
            # lowers to this amount, a threshold charge will be initiated.
            threshold_amount: nil,
            # Determines which balances are excluded from remaining balance calculation for
            # threshold billing.
            threshold_balance_specifiers: nil
          )
          end

          sig do
            override.returns(
              {
                commit:
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit,
                custom_credit_type_id: T.nilable(String),
                discount_configuration:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration
                  ),
                is_enabled: T::Boolean,
                payment_gate_config: MetronomeSDK::PaymentGateConfigV2,
                recharge_to_amount: Float,
                threshold_amount: Float,
                threshold_balance_specifiers:
                  T.nilable(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier
                    ]
                  )
              }
            )
          end
          def to_hash
          end

          class Commit < MetronomeSDK::Models::UpdateBaseThresholdCommit
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Which products the threshold commit applies to. If both applicable_product_ids
            # and applicable_product_tags are not provided, the commit applies to all
            # products.
            sig { returns(T.nilable(T::Array[String])) }
            attr_accessor :applicable_product_ids

            # Which tags the threshold commit applies to. If both applicable_product_ids and
            # applicable_product_tags are not provided, the commit applies to all products.
            sig { returns(T.nilable(T::Array[String])) }
            attr_accessor :applicable_product_tags

            # The length of time the created commit will be valid, starting from the end of
            # the invoice's service period. Set to null to clear a previously configured
            # duration.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration
                )
              )
            end
            attr_reader :duration

            sig do
              params(
                duration:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::OrHash
                  )
              ).void
            end
            attr_writer :duration

            # Whether the created commits will be charged at commit rate or list rate. Set to
            # null to clear a previously configured rate type.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType::OrSymbol
                )
              )
            end
            attr_accessor :rate_type

            # Fraction of the created commit's unused balance that will roll over. Must be
            # between 0 and 1. Set to null to clear a previously configured rollover fraction.
            sig { returns(T.nilable(Float)) }
            attr_accessor :rollover_fraction

            # List of filters that determine what kind of customer usage draws down a commit
            # or credit. A customer's usage needs to meet the condition of at least one of the
            # specifiers to contribute to a commit's or credit's drawdown. This field cannot
            # be used together with `applicable_product_ids` or `applicable_product_tags`.
            # Instead, to target usage by product or product tag, pass those values in the
            # body of `specifiers`.
            sig do
              returns(T.nilable(T::Array[MetronomeSDK::CommitSpecifierInput]))
            end
            attr_accessor :specifiers

            sig do
              params(
                applicable_product_ids: T.nilable(T::Array[String]),
                applicable_product_tags: T.nilable(T::Array[String]),
                duration:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::OrHash
                  ),
                rate_type:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType::OrSymbol
                  ),
                rollover_fraction: T.nilable(Float),
                specifiers:
                  T.nilable(
                    T::Array[MetronomeSDK::CommitSpecifierInput::OrHash]
                  )
              ).returns(T.attached_class)
            end
            def self.new(
              # Which products the threshold commit applies to. If both applicable_product_ids
              # and applicable_product_tags are not provided, the commit applies to all
              # products.
              applicable_product_ids: nil,
              # Which tags the threshold commit applies to. If both applicable_product_ids and
              # applicable_product_tags are not provided, the commit applies to all products.
              applicable_product_tags: nil,
              # The length of time the created commit will be valid, starting from the end of
              # the invoice's service period. Set to null to clear a previously configured
              # duration.
              duration: nil,
              # Whether the created commits will be charged at commit rate or list rate. Set to
              # null to clear a previously configured rate type.
              rate_type: nil,
              # Fraction of the created commit's unused balance that will roll over. Must be
              # between 0 and 1. Set to null to clear a previously configured rollover fraction.
              rollover_fraction: nil,
              # List of filters that determine what kind of customer usage draws down a commit
              # or credit. A customer's usage needs to meet the condition of at least one of the
              # specifiers to contribute to a commit's or credit's drawdown. This field cannot
              # be used together with `applicable_product_ids` or `applicable_product_tags`.
              # Instead, to target usage by product or product tag, pass those values in the
              # body of `specifiers`.
              specifiers: nil
            )
            end

            sig do
              override.returns(
                {
                  applicable_product_ids: T.nilable(T::Array[String]),
                  applicable_product_tags: T.nilable(T::Array[String]),
                  duration:
                    T.nilable(
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration
                    ),
                  rate_type:
                    T.nilable(
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType::OrSymbol
                    ),
                  rollover_fraction: T.nilable(Float),
                  specifiers:
                    T.nilable(T::Array[MetronomeSDK::CommitSpecifierInput])
                }
              )
            end
            def to_hash
            end

            class Duration < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit::OrSymbol
                )
              end
              attr_accessor :unit

              sig { returns(Integer) }
              attr_accessor :value

              # The length of time the created commit will be valid, starting from the end of
              # the invoice's service period. Set to null to clear a previously configured
              # duration.
              sig do
                params(
                  unit:
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit::OrSymbol,
                  value: Integer
                ).returns(T.attached_class)
              end
              def self.new(unit:, value:)
              end

              sig do
                override.returns(
                  {
                    unit:
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit::OrSymbol,
                    value: Integer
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
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DAYS =
                  T.let(
                    :DAYS,
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit::TaggedSymbol
                  )
                WEEKS =
                  T.let(
                    :WEEKS,
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit::TaggedSymbol
                  )
                MONTHS =
                  T.let(
                    :MONTHS,
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit::TaggedSymbol
                  )
                YEARS =
                  T.let(
                    :YEARS,
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::Duration::Unit::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            # Whether the created commits will be charged at commit rate or list rate. Set to
            # null to clear a previously configured rate type.
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              COMMIT_RATE =
                T.let(
                  :COMMIT_RATE,
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType::TaggedSymbol
                )
              LIST_RATE =
                T.let(
                  :LIST_RATE,
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::Commit::RateType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class DiscountConfiguration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Update the discount cap. Set to null to remove an existing cap.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::Cap
                )
              )
            end
            attr_reader :cap

            sig do
              params(
                cap:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::Cap::OrHash
                  )
              ).void
            end
            attr_writer :cap

            # The fraction of the original amount that the customer pays after applying the
            # discount. Set to null to remove the discount fraction. For example, 0.85 means
            # the customer pays 85% of the original amount (a 15% discount).
            sig { returns(T.nilable(Float)) }
            attr_accessor :payment_fraction

            sig do
              params(
                cap:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::Cap::OrHash
                  ),
                payment_fraction: T.nilable(Float)
              ).returns(T.attached_class)
            end
            def self.new(
              # Update the discount cap. Set to null to remove an existing cap.
              cap: nil,
              # The fraction of the original amount that the customer pays after applying the
              # discount. Set to null to remove the discount fraction. For example, 0.85 means
              # the customer pays 85% of the original amount (a 15% discount).
              payment_fraction: nil
            )
            end

            sig do
              override.returns(
                {
                  cap:
                    T.nilable(
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::Cap
                    ),
                  payment_fraction: T.nilable(Float)
                }
              )
            end
            def to_hash
            end

            class Cap < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::DiscountConfiguration::Cap,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Accumulated spend ceiling above which the discount stops applying.
              sig { returns(Float) }
              attr_accessor :amount

              # Alias of the spend tracker this cap is measured against.
              sig { returns(String) }
              attr_accessor :spend_tracker_alias

              # Update the discount cap. Set to null to remove an existing cap.
              sig do
                params(amount: Float, spend_tracker_alias: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # Accumulated spend ceiling above which the discount stops applying.
                amount:,
                # Alias of the spend tracker this cap is measured against.
                spend_tracker_alias:
              )
              end

              sig do
                override.returns({ amount: Float, spend_tracker_alias: String })
              end
              def to_hash
              end
            end
          end

          class ThresholdBalanceSpecifier < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude
                ]
              )
            end
            attr_accessor :exclude

            sig do
              params(
                exclude:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(exclude:)
            end

            sig do
              override.returns(
                {
                  exclude:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude
                    ]
                }
              )
            end
            def to_hash
            end

            class Exclude < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter
                  ]
                )
              end
              attr_accessor :custom_field_filters

              sig do
                params(
                  custom_field_filters:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::OrHash
                    ]
                ).returns(T.attached_class)
              end
              def self.new(custom_field_filters:)
              end

              sig do
                override.returns(
                  {
                    custom_field_filters:
                      T::Array[
                        MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter
                      ]
                  }
                )
              end
              def to_hash
              end

              class CustomFieldFilter < MetronomeSDK::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter,
                      MetronomeSDK::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity::OrSymbol
                  )
                end
                attr_accessor :entity

                sig { returns(String) }
                attr_accessor :key

                sig { returns(String) }
                attr_accessor :value

                sig do
                  params(
                    entity:
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity::OrSymbol,
                    key: String,
                    value: String
                  ).returns(T.attached_class)
                end
                def self.new(entity:, key:, value:)
                end

                sig do
                  override.returns(
                    {
                      entity:
                        MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity::OrSymbol,
                      key: String,
                      value: String
                    }
                  )
                end
                def to_hash
                end

                module Entity
                  extend MetronomeSDK::Internal::Type::Enum

                  TaggedSymbol =
                    T.type_alias do
                      T.all(
                        Symbol,
                        MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  COMMIT =
                    T.let(
                      :Commit,
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity::TaggedSymbol
                    )
                  CONTRACT_CREDIT =
                    T.let(
                      :ContractCredit,
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity::TaggedSymbol
                    )
                  CONTRACT_CREDIT_OR_COMMIT =
                    T.let(
                      :ContractCreditOrCommit,
                      MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::ThresholdBalanceSpecifier::Exclude::CustomFieldFilter::Entity::TaggedSymbol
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

        class UpdateRecurringCommit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :recurring_commit_id

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::AccessAmount
              )
            )
          end
          attr_reader :access_amount

          sig do
            params(
              access_amount:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::AccessAmount::OrHash
            ).void
          end
          attr_writer :access_amount

          sig { returns(T.nilable(Time)) }
          attr_accessor :ending_before

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::InvoiceAmount
              )
            )
          end
          attr_reader :invoice_amount

          sig do
            params(
              invoice_amount:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::InvoiceAmount::OrHash
            ).void
          end
          attr_writer :invoice_amount

          # If provided, updates the rounding config on the recurring commit. Set to null to
          # clear rounding. Omit to leave unchanged.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding
              )
            )
          end
          attr_reader :proration_rounding

          sig do
            params(
              proration_rounding:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::OrHash
                )
            ).void
          end
          attr_writer :proration_rounding

          # If provided, updates the recurring commit to use the specified rate type when
          # generating future commits.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          sig do
            params(
              recurring_commit_id: String,
              access_amount:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::AccessAmount::OrHash,
              ending_before: T.nilable(Time),
              invoice_amount:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::InvoiceAmount::OrHash,
              proration_rounding:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::OrHash
                ),
              rate_type:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            recurring_commit_id:,
            access_amount: nil,
            ending_before: nil,
            invoice_amount: nil,
            # If provided, updates the rounding config on the recurring commit. Set to null to
            # clear rounding. Omit to leave unchanged.
            proration_rounding: nil,
            # If provided, updates the recurring commit to use the specified rate type when
            # generating future commits.
            rate_type: nil
          )
          end

          sig do
            override.returns(
              {
                recurring_commit_id: String,
                access_amount:
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::AccessAmount,
                ending_before: T.nilable(Time),
                invoice_amount:
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::InvoiceAmount,
                proration_rounding:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding
                  ),
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType::OrSymbol
              }
            )
          end
          def to_hash
          end

          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::AccessAmount,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(T.nilable(Float)) }
            attr_reader :quantity

            sig { params(quantity: Float).void }
            attr_writer :quantity

            sig { returns(T.nilable(Float)) }
            attr_reader :unit_price

            sig { params(unit_price: Float).void }
            attr_writer :unit_price

            sig do
              params(quantity: Float, unit_price: Float).returns(
                T.attached_class
              )
            end
            def self.new(quantity: nil, unit_price: nil)
            end

            sig { override.returns({ quantity: Float, unit_price: Float }) }
            def to_hash
            end
          end

          class InvoiceAmount < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::InvoiceAmount,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(T.nilable(Float)) }
            attr_reader :quantity

            sig { params(quantity: Float).void }
            attr_writer :quantity

            sig { returns(T.nilable(Float)) }
            attr_reader :unit_price

            sig { params(unit_price: Float).void }
            attr_writer :unit_price

            sig do
              params(quantity: Float, unit_price: Float).returns(
                T.attached_class
              )
            end
            def self.new(quantity: nil, unit_price: nil)
            end

            sig { override.returns({ quantity: Float, unit_price: Float }) }
            def to_hash
            end
          end

          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access
                )
              )
            end
            attr_reader :access

            sig do
              params(
                access:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::OrHash
                  )
              ).void
            end
            attr_writer :access

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice
                )
              )
            end
            attr_reader :invoice

            sig do
              params(
                invoice:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::OrHash
                  )
              ).void
            end
            attr_writer :invoice

            # If provided, updates the rounding config on the recurring commit. Set to null to
            # clear rounding. Omit to leave unchanged.
            sig do
              params(
                access:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::OrHash
                  ),
                invoice:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(access: nil, invoice: nil)
            end

            sig do
              override.returns(
                {
                  access:
                    T.nilable(
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access
                    ),
                  invoice:
                    T.nilable(
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice
                    )
                }
              )
            end
            def to_hash
            end

            class Access < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access,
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
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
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
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice,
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
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end

          # If provided, updates the recurring commit to use the specified rate type when
          # generating future commits.
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType::TaggedSymbol
              )
            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class UpdateRecurringCredit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :recurring_credit_id

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::AccessAmount
              )
            )
          end
          attr_reader :access_amount

          sig do
            params(
              access_amount:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::AccessAmount::OrHash
            ).void
          end
          attr_writer :access_amount

          sig { returns(T.nilable(Time)) }
          attr_accessor :ending_before

          # If provided, updates the rounding config on the recurring credit. Set to null to
          # clear rounding. Omit to leave unchanged.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding
              )
            )
          end
          attr_reader :proration_rounding

          sig do
            params(
              proration_rounding:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::OrHash
                )
            ).void
          end
          attr_writer :proration_rounding

          # If provided, updates the recurring credit to use the specified rate type when
          # generating future credits.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          sig do
            params(
              recurring_credit_id: String,
              access_amount:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::AccessAmount::OrHash,
              ending_before: T.nilable(Time),
              proration_rounding:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::OrHash
                ),
              rate_type:
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            recurring_credit_id:,
            access_amount: nil,
            ending_before: nil,
            # If provided, updates the rounding config on the recurring credit. Set to null to
            # clear rounding. Omit to leave unchanged.
            proration_rounding: nil,
            # If provided, updates the recurring credit to use the specified rate type when
            # generating future credits.
            rate_type: nil
          )
          end

          sig do
            override.returns(
              {
                recurring_credit_id: String,
                access_amount:
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::AccessAmount,
                ending_before: T.nilable(Time),
                proration_rounding:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding
                  ),
                rate_type:
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType::OrSymbol
              }
            )
          end
          def to_hash
          end

          class AccessAmount < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::AccessAmount,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(T.nilable(Float)) }
            attr_reader :quantity

            sig { params(quantity: Float).void }
            attr_writer :quantity

            sig { returns(T.nilable(Float)) }
            attr_reader :unit_price

            sig { params(unit_price: Float).void }
            attr_writer :unit_price

            sig do
              params(quantity: Float, unit_price: Float).returns(
                T.attached_class
              )
            end
            def self.new(quantity: nil, unit_price: nil)
            end

            sig { override.returns({ quantity: Float, unit_price: Float }) }
            def to_hash
            end
          end

          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access
                )
              )
            end
            attr_reader :access

            sig do
              params(
                access:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::OrHash
                  )
              ).void
            end
            attr_writer :access

            # If provided, updates the rounding config on the recurring credit. Set to null to
            # clear rounding. Omit to leave unchanged.
            sig do
              params(
                access:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::OrHash
                  )
              ).returns(T.attached_class)
            end
            def self.new(access: nil)
            end

            sig do
              override.returns(
                {
                  access:
                    T.nilable(
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access
                    )
                }
              )
            end
            def to_hash
            end

            class Access < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access,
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
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end

          # If provided, updates the recurring credit to use the specified rate type when
          # generating future credits.
          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType::TaggedSymbol
              )
            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class UpdateScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :scheduled_charge_id

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule
              )
            )
          end
          attr_reader :invoice_schedule

          sig do
            params(
              invoice_schedule:
                MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::OrHash
            ).void
          end
          attr_writer :invoice_schedule

          sig { returns(T.nilable(String)) }
          attr_accessor :netsuite_sales_order_id

          sig do
            params(
              scheduled_charge_id: String,
              invoice_schedule:
                MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::OrHash,
              netsuite_sales_order_id: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            scheduled_charge_id:,
            invoice_schedule: nil,
            netsuite_sales_order_id: nil
          )
          end

          sig do
            override.returns(
              {
                scheduled_charge_id: String,
                invoice_schedule:
                  MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule,
                netsuite_sales_order_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::AddScheduleItem
                  ]
                )
              )
            end
            attr_reader :add_schedule_items

            sig do
              params(
                add_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::AddScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :add_schedule_items

            # Updated fiat minor units (for example, USD cents) charged per unused native
            # unit. Omit to retain the current rate when editing quantity or dates. Only
            # supported for quantity postpaid commits; omit invoice item amounts, quantities,
            # and unit prices.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity_to_fiat_conversion_rate

            sig { params(quantity_to_fiat_conversion_rate: Float).void }
            attr_writer :quantity_to_fiat_conversion_rate

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::RemoveScheduleItem
                  ]
                )
              )
            end
            attr_reader :remove_schedule_items

            sig do
              params(
                remove_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::RemoveScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :remove_schedule_items

            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::UpdateScheduleItem
                  ]
                )
              )
            end
            attr_reader :update_schedule_items

            sig do
              params(
                update_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::UpdateScheduleItem::OrHash
                  ]
              ).void
            end
            attr_writer :update_schedule_items

            sig do
              params(
                add_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::AddScheduleItem::OrHash
                  ],
                quantity_to_fiat_conversion_rate: Float,
                remove_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::RemoveScheduleItem::OrHash
                  ],
                update_schedule_items:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::UpdateScheduleItem::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              add_schedule_items: nil,
              # Updated fiat minor units (for example, USD cents) charged per unused native
              # unit. Omit to retain the current rate when editing quantity or dates. Only
              # supported for quantity postpaid commits; omit invoice item amounts, quantities,
              # and unit prices.
              quantity_to_fiat_conversion_rate: nil,
              remove_schedule_items: nil,
              update_schedule_items: nil
            )
            end

            sig do
              override.returns(
                {
                  add_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::AddScheduleItem
                    ],
                  quantity_to_fiat_conversion_rate: Float,
                  remove_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::RemoveScheduleItem
                    ],
                  update_schedule_items:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::UpdateScheduleItem
                    ]
                }
              )
            end
            def to_hash
            end

            class AddScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::AddScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(Time) }
              attr_accessor :timestamp

              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  timestamp: Time,
                  amount: Float,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                timestamp:,
                amount: nil,
                quantity: nil,
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    timestamp: Time,
                    amount: Float,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end
            end

            class RemoveScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::RemoveScheduleItem,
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

            class UpdateScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::InvoiceSchedule::UpdateScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(String) }
              attr_accessor :id

              sig { returns(T.nilable(Float)) }
              attr_reader :amount

              sig { params(amount: Float).void }
              attr_writer :amount

              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              sig { returns(T.nilable(Time)) }
              attr_reader :timestamp

              sig { params(timestamp: Time).void }
              attr_writer :timestamp

              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  id: String,
                  amount: Float,
                  quantity: Float,
                  timestamp: Time,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                id:,
                amount: nil,
                quantity: nil,
                timestamp: nil,
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    amount: Float,
                    quantity: Float,
                    timestamp: Time,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end
            end
          end
        end

        class UpdateSpendThresholdConfiguration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(MetronomeSDK::UpdateBaseThresholdCommit)) }
          attr_reader :commit

          sig do
            params(commit: MetronomeSDK::UpdateBaseThresholdCommit::OrHash).void
          end
          attr_writer :commit

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration
              )
            )
          end
          attr_reader :discount_configuration

          sig do
            params(
              discount_configuration:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::OrHash
                )
            ).void
          end
          attr_writer :discount_configuration

          # When set to false, the contract will not be evaluated against the
          # threshold_amount. Toggling to true will result an immediate evaluation,
          # regardless of prior state.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :is_enabled

          sig { params(is_enabled: T::Boolean).void }
          attr_writer :is_enabled

          sig { returns(T.nilable(MetronomeSDK::PaymentGateConfigV2)) }
          attr_reader :payment_gate_config

          sig do
            params(
              payment_gate_config: MetronomeSDK::PaymentGateConfigV2::OrHash
            ).void
          end
          attr_writer :payment_gate_config

          # Specify the threshold amount for the contract. Each time the contract's usage
          # hits this amount, a threshold charge will be initiated.
          sig { returns(T.nilable(Float)) }
          attr_reader :threshold_amount

          sig { params(threshold_amount: Float).void }
          attr_writer :threshold_amount

          sig do
            params(
              commit: MetronomeSDK::UpdateBaseThresholdCommit::OrHash,
              discount_configuration:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::OrHash
                ),
              is_enabled: T::Boolean,
              payment_gate_config: MetronomeSDK::PaymentGateConfigV2::OrHash,
              threshold_amount: Float
            ).returns(T.attached_class)
          end
          def self.new(
            commit: nil,
            discount_configuration: nil,
            # When set to false, the contract will not be evaluated against the
            # threshold_amount. Toggling to true will result an immediate evaluation,
            # regardless of prior state.
            is_enabled: nil,
            payment_gate_config: nil,
            # Specify the threshold amount for the contract. Each time the contract's usage
            # hits this amount, a threshold charge will be initiated.
            threshold_amount: nil
          )
          end

          sig do
            override.returns(
              {
                commit: MetronomeSDK::UpdateBaseThresholdCommit,
                discount_configuration:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration
                  ),
                is_enabled: T::Boolean,
                payment_gate_config: MetronomeSDK::PaymentGateConfigV2,
                threshold_amount: Float
              }
            )
          end
          def to_hash
          end

          class DiscountConfiguration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Update the discount cap. Set to null to remove an existing cap.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::Cap
                )
              )
            end
            attr_reader :cap

            sig do
              params(
                cap:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::Cap::OrHash
                  )
              ).void
            end
            attr_writer :cap

            # The fraction of the original amount that the customer pays after applying the
            # discount. Set to null to remove the discount fraction. For example, 0.85 means
            # the customer pays 85% of the original amount (a 15% discount).
            sig { returns(T.nilable(Float)) }
            attr_accessor :payment_fraction

            sig do
              params(
                cap:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::Cap::OrHash
                  ),
                payment_fraction: T.nilable(Float)
              ).returns(T.attached_class)
            end
            def self.new(
              # Update the discount cap. Set to null to remove an existing cap.
              cap: nil,
              # The fraction of the original amount that the customer pays after applying the
              # discount. Set to null to remove the discount fraction. For example, 0.85 means
              # the customer pays 85% of the original amount (a 15% discount).
              payment_fraction: nil
            )
            end

            sig do
              override.returns(
                {
                  cap:
                    T.nilable(
                      MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::Cap
                    ),
                  payment_fraction: T.nilable(Float)
                }
              )
            end
            def to_hash
            end

            class Cap < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::DiscountConfiguration::Cap,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Accumulated spend ceiling above which the discount stops applying.
              sig { returns(Float) }
              attr_accessor :amount

              # Alias of the spend tracker this cap is measured against.
              sig { returns(String) }
              attr_accessor :spend_tracker_alias

              # Update the discount cap. Set to null to remove an existing cap.
              sig do
                params(amount: Float, spend_tracker_alias: String).returns(
                  T.attached_class
                )
              end
              def self.new(
                # Accumulated spend ceiling above which the discount stops applying.
                amount:,
                # Alias of the spend tracker this cap is measured against.
                spend_tracker_alias:
              )
              end

              sig do
                override.returns({ amount: Float, spend_tracker_alias: String })
              end
              def to_hash
              end
            end
          end
        end

        class UpdateSubscription < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :subscription_id

          sig { returns(T.nilable(Time)) }
          attr_accessor :ending_before

          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding
              )
            )
          end
          attr_reader :proration_rounding

          sig do
            params(
              proration_rounding:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::OrHash
                )
            ).void
          end
          attr_writer :proration_rounding

          # Update the subscription's quantity management mode from QUANTITY_ONLY to
          # SEAT_BASED with the provided seat_group_key.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate
              )
            )
          end
          attr_reader :quantity_management_mode_update

          sig do
            params(
              quantity_management_mode_update:
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::OrHash
            ).void
          end
          attr_writer :quantity_management_mode_update

          # Quantity changes are applied on the effective date based on the order which they
          # are sent. For example, if I scheduled the quantity to be 12 on May 21 and then
          # scheduled a quantity delta change of -1, the result from that day would be 11.
          sig do
            returns(
              T.nilable(
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityUpdate
                ]
              )
            )
          end
          attr_reader :quantity_updates

          sig do
            params(
              quantity_updates:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityUpdate::OrHash
                ]
            ).void
          end
          attr_writer :quantity_updates

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates
              )
            )
          end
          attr_reader :seat_updates

          sig do
            params(
              seat_updates:
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::OrHash
            ).void
          end
          attr_writer :seat_updates

          sig do
            params(
              subscription_id: String,
              ending_before: T.nilable(Time),
              name: String,
              proration_rounding:
                T.nilable(
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::OrHash
                ),
              quantity_management_mode_update:
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::OrHash,
              quantity_updates:
                T::Array[
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityUpdate::OrHash
                ],
              seat_updates:
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            subscription_id:,
            ending_before: nil,
            name: nil,
            proration_rounding: nil,
            # Update the subscription's quantity management mode from QUANTITY_ONLY to
            # SEAT_BASED with the provided seat_group_key.
            quantity_management_mode_update: nil,
            # Quantity changes are applied on the effective date based on the order which they
            # are sent. For example, if I scheduled the quantity to be 12 on May 21 and then
            # scheduled a quantity delta change of -1, the result from that day would be 11.
            quantity_updates: nil,
            seat_updates: nil
          )
          end

          sig do
            override.returns(
              {
                subscription_id: String,
                ending_before: T.nilable(Time),
                name: String,
                proration_rounding:
                  T.nilable(
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding
                  ),
                quantity_management_mode_update:
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate,
                quantity_updates:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityUpdate
                  ],
                seat_updates:
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates
              }
            )
          end
          def to_hash
          end

          class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding,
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
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod::OrSymbol
              )
            end
            attr_accessor :rounding_method

            sig do
              params(
                decimal_places: Float,
                rounding_method:
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod::OrSymbol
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
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod::OrSymbol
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
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              HALF_UP =
                T.let(
                  :HALF_UP,
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod::TaggedSymbol
                )
              FLOOR =
                T.let(
                  :FLOOR,
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod::TaggedSymbol
                )
              CEILING =
                T.let(
                  :CEILING,
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::ProrationRounding::RoundingMethod::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class QuantityManagementModeUpdate < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode::OrSymbol
              )
            end
            attr_accessor :quantity_management_mode

            sig do
              returns(
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::SeatConfig
              )
            end
            attr_reader :seat_config

            sig do
              params(
                seat_config:
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::SeatConfig::OrHash
              ).void
            end
            attr_writer :seat_config

            # Update the subscription's quantity management mode from QUANTITY_ONLY to
            # SEAT_BASED with the provided seat_group_key.
            sig do
              params(
                quantity_management_mode:
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode::OrSymbol,
                seat_config:
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::SeatConfig::OrHash
              ).returns(T.attached_class)
            end
            def self.new(quantity_management_mode:, seat_config:)
            end

            sig do
              override.returns(
                {
                  quantity_management_mode:
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode::OrSymbol,
                  seat_config:
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::SeatConfig
                }
              )
            end
            def to_hash
            end

            module QuantityManagementMode
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SEAT_BASED =
                T.let(
                  :SEAT_BASED,
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::QuantityManagementMode::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class SeatConfig < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityManagementModeUpdate::SeatConfig,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(String) }
              attr_accessor :seat_group_key

              sig { params(seat_group_key: String).returns(T.attached_class) }
              def self.new(seat_group_key:)
              end

              sig { override.returns({ seat_group_key: String }) }
              def to_hash
              end
            end
          end

          class QuantityUpdate < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::QuantityUpdate,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Time) }
            attr_accessor :starting_at

            # The new quantity for the subscription. Must be provided if quantity_delta is not
            # provided. Must be non-negative.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity

            sig { params(quantity: Float).void }
            attr_writer :quantity

            # The delta to add to the subscription's quantity. Must be provided if quantity is
            # not provided. Can't be zero. It also can't result in a negative quantity on the
            # subscription.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity_delta

            sig { params(quantity_delta: Float).void }
            attr_writer :quantity_delta

            sig do
              params(
                starting_at: Time,
                quantity: Float,
                quantity_delta: Float
              ).returns(T.attached_class)
            end
            def self.new(
              starting_at:,
              # The new quantity for the subscription. Must be provided if quantity_delta is not
              # provided. Must be non-negative.
              quantity: nil,
              # The delta to add to the subscription's quantity. Must be provided if quantity is
              # not provided. Can't be zero. It also can't result in a negative quantity on the
              # subscription.
              quantity_delta: nil
            )
            end

            sig do
              override.returns(
                { starting_at: Time, quantity: Float, quantity_delta: Float }
              )
            end
            def to_hash
            end
          end

          class SeatUpdates < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Adds seat IDs to the subscription. If there are unassigned seats, the new seat
            # IDs will fill these unassigned seats and not increase the total subscription
            # quantity. Otherwise, if there are more new seat IDs than unassigned seats, the
            # total subscription quantity will increase.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddSeatID
                  ]
                )
              )
            end
            attr_reader :add_seat_ids

            sig do
              params(
                add_seat_ids:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddSeatID::OrHash
                  ]
              ).void
            end
            attr_writer :add_seat_ids

            # Adds unassigned seats to the subscription. This will increase the total
            # subscription quantity.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat
                  ]
                )
              )
            end
            attr_reader :add_unassigned_seats

            sig do
              params(
                add_unassigned_seats:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat::OrHash
                  ]
              ).void
            end
            attr_writer :add_unassigned_seats

            # Removes seat IDs from the subscription, if possible. If a seat ID is removed,
            # the total subscription quantity will decrease. Otherwise, if the seat ID is not
            # found on the subscription, this is a no-op.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveSeatID
                  ]
                )
              )
            end
            attr_reader :remove_seat_ids

            sig do
              params(
                remove_seat_ids:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveSeatID::OrHash
                  ]
              ).void
            end
            attr_writer :remove_seat_ids

            # Removes unassigned seats from the subscription. This will decrease the total
            # subscription quantity if there are are unassigned seats.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat
                  ]
                )
              )
            end
            attr_reader :remove_unassigned_seats

            sig do
              params(
                remove_unassigned_seats:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat::OrHash
                  ]
              ).void
            end
            attr_writer :remove_unassigned_seats

            sig do
              params(
                add_seat_ids:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddSeatID::OrHash
                  ],
                add_unassigned_seats:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat::OrHash
                  ],
                remove_seat_ids:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveSeatID::OrHash
                  ],
                remove_unassigned_seats:
                  T::Array[
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # Adds seat IDs to the subscription. If there are unassigned seats, the new seat
              # IDs will fill these unassigned seats and not increase the total subscription
              # quantity. Otherwise, if there are more new seat IDs than unassigned seats, the
              # total subscription quantity will increase.
              add_seat_ids: nil,
              # Adds unassigned seats to the subscription. This will increase the total
              # subscription quantity.
              add_unassigned_seats: nil,
              # Removes seat IDs from the subscription, if possible. If a seat ID is removed,
              # the total subscription quantity will decrease. Otherwise, if the seat ID is not
              # found on the subscription, this is a no-op.
              remove_seat_ids: nil,
              # Removes unassigned seats from the subscription. This will decrease the total
              # subscription quantity if there are are unassigned seats.
              remove_unassigned_seats: nil
            )
            end

            sig do
              override.returns(
                {
                  add_seat_ids:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddSeatID
                    ],
                  add_unassigned_seats:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat
                    ],
                  remove_seat_ids:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveSeatID
                    ],
                  remove_unassigned_seats:
                    T::Array[
                      MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat
                    ]
                }
              )
            end
            def to_hash
            end

            class AddSeatID < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddSeatID,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(T::Array[String]) }
              attr_accessor :seat_ids

              # Assigned seats will be added/removed starting at this date.
              sig { returns(Time) }
              attr_accessor :starting_at

              sig do
                params(seat_ids: T::Array[String], starting_at: Time).returns(
                  T.attached_class
                )
              end
              def self.new(
                seat_ids:,
                # Assigned seats will be added/removed starting at this date.
                starting_at:
              )
              end

              sig do
                override.returns(
                  { seat_ids: T::Array[String], starting_at: Time }
                )
              end
              def to_hash
              end
            end

            class AddUnassignedSeat < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::AddUnassignedSeat,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # The number of unassigned seats on the subscription will increase/decrease by
              # this delta. Must be greater than 0.
              sig { returns(Float) }
              attr_accessor :quantity

              # Unassigned seats will be updated starting at this date.
              sig { returns(Time) }
              attr_accessor :starting_at

              sig do
                params(quantity: Float, starting_at: Time).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The number of unassigned seats on the subscription will increase/decrease by
                # this delta. Must be greater than 0.
                quantity:,
                # Unassigned seats will be updated starting at this date.
                starting_at:
              )
              end

              sig { override.returns({ quantity: Float, starting_at: Time }) }
              def to_hash
              end
            end

            class RemoveSeatID < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveSeatID,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(T::Array[String]) }
              attr_accessor :seat_ids

              # Assigned seats will be added/removed starting at this date.
              sig { returns(Time) }
              attr_accessor :starting_at

              sig do
                params(seat_ids: T::Array[String], starting_at: Time).returns(
                  T.attached_class
                )
              end
              def self.new(
                seat_ids:,
                # Assigned seats will be added/removed starting at this date.
                starting_at:
              )
              end

              sig do
                override.returns(
                  { seat_ids: T::Array[String], starting_at: Time }
                )
              end
              def to_hash
              end
            end

            class RemoveUnassignedSeat < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V2::ContractEditParams::UpdateSubscription::SeatUpdates::RemoveUnassignedSeat,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # The number of unassigned seats on the subscription will increase/decrease by
              # this delta. Must be greater than 0.
              sig { returns(Float) }
              attr_accessor :quantity

              # Unassigned seats will be updated starting at this date.
              sig { returns(Time) }
              attr_accessor :starting_at

              sig do
                params(quantity: Float, starting_at: Time).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The number of unassigned seats on the subscription will increase/decrease by
                # this delta. Must be greater than 0.
                quantity:,
                # Unassigned seats will be updated starting at this date.
                starting_at:
              )
              end

              sig { override.returns({ quantity: Float, starting_at: Time }) }
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
