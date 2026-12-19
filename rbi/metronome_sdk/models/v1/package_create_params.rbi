# typed: strong

module MetronomeSDK
  module Models
    module V1
      class PackageCreateParams < MetronomeSDK::Internal::Type::BaseModel
        extend MetronomeSDK::Internal::Type::RequestParameters::Converter
        include MetronomeSDK::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::V1::PackageCreateParams,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :name

        # Reference this alias when creating a contract. If the same alias is assigned to
        # multiple packages, it will reference the package to which it was most recently
        # assigned. It is not exposed to end customers.
        sig do
          returns(
            T.nilable(T::Array[MetronomeSDK::V1::PackageCreateParams::Alias])
          )
        end
        attr_reader :aliases

        sig do
          params(
            aliases:
              T::Array[MetronomeSDK::V1::PackageCreateParams::Alias::OrHash]
          ).void
        end
        attr_writer :aliases

        sig do
          returns(
            T.nilable(
              MetronomeSDK::V1::PackageCreateParams::BillingProvider::OrSymbol
            )
          )
        end
        attr_reader :billing_provider

        sig do
          params(
            billing_provider:
              MetronomeSDK::V1::PackageCreateParams::BillingProvider::OrSymbol
          ).void
        end
        attr_writer :billing_provider

        sig do
          returns(
            T.nilable(T::Array[MetronomeSDK::V1::PackageCreateParams::Commit])
          )
        end
        attr_reader :commits

        sig do
          params(
            commits:
              T::Array[MetronomeSDK::V1::PackageCreateParams::Commit::OrHash]
          ).void
        end
        attr_writer :commits

        sig { returns(T.nilable(String)) }
        attr_reader :contract_name

        sig { params(contract_name: String).void }
        attr_writer :contract_name

        sig do
          returns(
            T.nilable(T::Array[MetronomeSDK::V1::PackageCreateParams::Credit])
          )
        end
        attr_reader :credits

        sig do
          params(
            credits:
              T::Array[MetronomeSDK::V1::PackageCreateParams::Credit::OrHash]
          ).void
        end
        attr_writer :credits

        sig do
          returns(
            T.nilable(
              MetronomeSDK::V1::PackageCreateParams::DeliveryMethod::OrSymbol
            )
          )
        end
        attr_reader :delivery_method

        sig do
          params(
            delivery_method:
              MetronomeSDK::V1::PackageCreateParams::DeliveryMethod::OrSymbol
          ).void
        end
        attr_writer :delivery_method

        sig do
          returns(T.nilable(MetronomeSDK::V1::PackageCreateParams::Duration))
        end
        attr_reader :duration

        sig do
          params(
            duration: MetronomeSDK::V1::PackageCreateParams::Duration::OrHash
          ).void
        end
        attr_writer :duration

        # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
        # prices automatically. EXPLICIT prioritization requires specifying priorities for
        # each multiplier; the one with the lowest priority value will be prioritized
        # first. If tiered overrides are used, prioritization must be explicit.
        sig do
          returns(
            T.nilable(
              MetronomeSDK::V1::PackageCreateParams::MultiplierOverridePrioritization::OrSymbol
            )
          )
        end
        attr_reader :multiplier_override_prioritization

        sig do
          params(
            multiplier_override_prioritization:
              MetronomeSDK::V1::PackageCreateParams::MultiplierOverridePrioritization::OrSymbol
          ).void
        end
        attr_writer :multiplier_override_prioritization

        sig { returns(T.nilable(Float)) }
        attr_reader :net_payment_terms_days

        sig { params(net_payment_terms_days: Float).void }
        attr_writer :net_payment_terms_days

        sig do
          returns(
            T.nilable(T::Array[MetronomeSDK::V1::PackageCreateParams::Override])
          )
        end
        attr_reader :overrides

        sig do
          params(
            overrides:
              T::Array[MetronomeSDK::V1::PackageCreateParams::Override::OrHash]
          ).void
        end
        attr_writer :overrides

        sig do
          returns(T.nilable(MetronomeSDK::PrepaidBalanceThresholdConfiguration))
        end
        attr_reader :prepaid_balance_threshold_configuration

        sig do
          params(
            prepaid_balance_threshold_configuration:
              MetronomeSDK::PrepaidBalanceThresholdConfiguration::OrHash
          ).void
        end
        attr_writer :prepaid_balance_threshold_configuration

        # Selects the rate card linked to the specified alias as of the contract's start
        # date.
        sig { returns(T.nilable(String)) }
        attr_reader :rate_card_alias

        sig { params(rate_card_alias: String).void }
        attr_writer :rate_card_alias

        sig { returns(T.nilable(String)) }
        attr_reader :rate_card_id

        sig { params(rate_card_id: String).void }
        attr_writer :rate_card_id

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V1::PackageCreateParams::RecurringCommit]
            )
          )
        end
        attr_reader :recurring_commits

        sig do
          params(
            recurring_commits:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::OrHash
              ]
          ).void
        end
        attr_writer :recurring_commits

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V1::PackageCreateParams::RecurringCredit]
            )
          )
        end
        attr_reader :recurring_credits

        sig do
          params(
            recurring_credits:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::OrHash
              ]
          ).void
        end
        attr_writer :recurring_credits

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V1::PackageCreateParams::ScheduledCharge]
            )
          )
        end
        attr_reader :scheduled_charges

        sig do
          params(
            scheduled_charges:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::OrHash
              ]
          ).void
        end
        attr_writer :scheduled_charges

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
              MetronomeSDK::V1::PackageCreateParams::ScheduledChargesOnUsageInvoices::OrSymbol
            )
          )
        end
        attr_reader :scheduled_charges_on_usage_invoices

        sig do
          params(
            scheduled_charges_on_usage_invoices:
              MetronomeSDK::V1::PackageCreateParams::ScheduledChargesOnUsageInvoices::OrSymbol
          ).void
        end
        attr_writer :scheduled_charges_on_usage_invoices

        sig { returns(T.nilable(MetronomeSDK::SpendThresholdConfiguration)) }
        attr_reader :spend_threshold_configuration

        sig do
          params(
            spend_threshold_configuration:
              MetronomeSDK::SpendThresholdConfiguration::OrHash
          ).void
        end
        attr_writer :spend_threshold_configuration

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V1::PackageCreateParams::SpendTracker]
            )
          )
        end
        attr_reader :spend_trackers

        sig do
          params(
            spend_trackers:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::SpendTracker::OrHash
              ]
          ).void
        end
        attr_writer :spend_trackers

        sig do
          returns(
            T.nilable(
              T::Array[MetronomeSDK::V1::PackageCreateParams::Subscription]
            )
          )
        end
        attr_reader :subscriptions

        sig do
          params(
            subscriptions:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::Subscription::OrHash
              ]
          ).void
        end
        attr_writer :subscriptions

        # Prevents the creation of duplicates. If a request to create a record is made
        # with a previously used uniqueness key, a new record will not be created and the
        # request will fail with a 409 error.
        sig { returns(T.nilable(String)) }
        attr_reader :uniqueness_key

        sig { params(uniqueness_key: String).void }
        attr_writer :uniqueness_key

        sig do
          returns(
            T.nilable(
              MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule
            )
          )
        end
        attr_reader :usage_statement_schedule

        sig do
          params(
            usage_statement_schedule:
              MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::OrHash
          ).void
        end
        attr_writer :usage_statement_schedule

        sig do
          params(
            name: String,
            aliases:
              T::Array[MetronomeSDK::V1::PackageCreateParams::Alias::OrHash],
            billing_provider:
              MetronomeSDK::V1::PackageCreateParams::BillingProvider::OrSymbol,
            commits:
              T::Array[MetronomeSDK::V1::PackageCreateParams::Commit::OrHash],
            contract_name: String,
            credits:
              T::Array[MetronomeSDK::V1::PackageCreateParams::Credit::OrHash],
            delivery_method:
              MetronomeSDK::V1::PackageCreateParams::DeliveryMethod::OrSymbol,
            duration: MetronomeSDK::V1::PackageCreateParams::Duration::OrHash,
            multiplier_override_prioritization:
              MetronomeSDK::V1::PackageCreateParams::MultiplierOverridePrioritization::OrSymbol,
            net_payment_terms_days: Float,
            overrides:
              T::Array[MetronomeSDK::V1::PackageCreateParams::Override::OrHash],
            prepaid_balance_threshold_configuration:
              MetronomeSDK::PrepaidBalanceThresholdConfiguration::OrHash,
            rate_card_alias: String,
            rate_card_id: String,
            recurring_commits:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::OrHash
              ],
            recurring_credits:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::OrHash
              ],
            scheduled_charges:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::OrHash
              ],
            scheduled_charges_on_usage_invoices:
              MetronomeSDK::V1::PackageCreateParams::ScheduledChargesOnUsageInvoices::OrSymbol,
            spend_threshold_configuration:
              MetronomeSDK::SpendThresholdConfiguration::OrHash,
            spend_trackers:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::SpendTracker::OrHash
              ],
            subscriptions:
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::Subscription::OrHash
              ],
            uniqueness_key: String,
            usage_statement_schedule:
              MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::OrHash,
            request_options: MetronomeSDK::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          name:,
          # Reference this alias when creating a contract. If the same alias is assigned to
          # multiple packages, it will reference the package to which it was most recently
          # assigned. It is not exposed to end customers.
          aliases: nil,
          billing_provider: nil,
          commits: nil,
          contract_name: nil,
          credits: nil,
          delivery_method: nil,
          duration: nil,
          # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
          # prices automatically. EXPLICIT prioritization requires specifying priorities for
          # each multiplier; the one with the lowest priority value will be prioritized
          # first. If tiered overrides are used, prioritization must be explicit.
          multiplier_override_prioritization: nil,
          net_payment_terms_days: nil,
          overrides: nil,
          prepaid_balance_threshold_configuration: nil,
          # Selects the rate card linked to the specified alias as of the contract's start
          # date.
          rate_card_alias: nil,
          rate_card_id: nil,
          recurring_commits: nil,
          recurring_credits: nil,
          scheduled_charges: nil,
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
          spend_trackers: nil,
          subscriptions: nil,
          # Prevents the creation of duplicates. If a request to create a record is made
          # with a previously used uniqueness key, a new record will not be created and the
          # request will fail with a 409 error.
          uniqueness_key: nil,
          usage_statement_schedule: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              name: String,
              aliases: T::Array[MetronomeSDK::V1::PackageCreateParams::Alias],
              billing_provider:
                MetronomeSDK::V1::PackageCreateParams::BillingProvider::OrSymbol,
              commits: T::Array[MetronomeSDK::V1::PackageCreateParams::Commit],
              contract_name: String,
              credits: T::Array[MetronomeSDK::V1::PackageCreateParams::Credit],
              delivery_method:
                MetronomeSDK::V1::PackageCreateParams::DeliveryMethod::OrSymbol,
              duration: MetronomeSDK::V1::PackageCreateParams::Duration,
              multiplier_override_prioritization:
                MetronomeSDK::V1::PackageCreateParams::MultiplierOverridePrioritization::OrSymbol,
              net_payment_terms_days: Float,
              overrides:
                T::Array[MetronomeSDK::V1::PackageCreateParams::Override],
              prepaid_balance_threshold_configuration:
                MetronomeSDK::PrepaidBalanceThresholdConfiguration,
              rate_card_alias: String,
              rate_card_id: String,
              recurring_commits:
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit
                ],
              recurring_credits:
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit
                ],
              scheduled_charges:
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::ScheduledCharge
                ],
              scheduled_charges_on_usage_invoices:
                MetronomeSDK::V1::PackageCreateParams::ScheduledChargesOnUsageInvoices::OrSymbol,
              spend_threshold_configuration:
                MetronomeSDK::SpendThresholdConfiguration,
              spend_trackers:
                T::Array[MetronomeSDK::V1::PackageCreateParams::SpendTracker],
              subscriptions:
                T::Array[MetronomeSDK::V1::PackageCreateParams::Subscription],
              uniqueness_key: String,
              usage_statement_schedule:
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule,
              request_options: MetronomeSDK::RequestOptions
            }
          )
        end
        def to_hash
        end

        class Alias < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::Alias,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :name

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
              name: String,
              ending_before: Time,
              starting_at: Time
            ).returns(T.attached_class)
          end
          def self.new(name:, ending_before: nil, starting_at: nil)
          end

          sig do
            override.returns(
              { name: String, ending_before: Time, starting_at: Time }
            )
          end
          def to_hash
          end
        end

        module BillingProvider
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::V1::PackageCreateParams::BillingProvider
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AWS_MARKETPLACE =
            T.let(
              :aws_marketplace,
              MetronomeSDK::V1::PackageCreateParams::BillingProvider::TaggedSymbol
            )
          AZURE_MARKETPLACE =
            T.let(
              :azure_marketplace,
              MetronomeSDK::V1::PackageCreateParams::BillingProvider::TaggedSymbol
            )
          GCP_MARKETPLACE =
            T.let(
              :gcp_marketplace,
              MetronomeSDK::V1::PackageCreateParams::BillingProvider::TaggedSymbol
            )
          STRIPE =
            T.let(
              :stripe,
              MetronomeSDK::V1::PackageCreateParams::BillingProvider::TaggedSymbol
            )
          NETSUITE =
            T.let(
              :netsuite,
              MetronomeSDK::V1::PackageCreateParams::BillingProvider::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::BillingProvider::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Commit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::Commit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Required: Schedule for distributing the commit to the customer. For "POSTPAID"
          # commits only one schedule item is allowed. Spend access must match the invoice
          # total; quantity access specifies the native unit obligation.
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule
            )
          end
          attr_reader :access_schedule

          sig do
            params(
              access_schedule:
                MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::OrHash
            ).void
          end
          attr_writer :access_schedule

          sig { returns(String) }
          attr_accessor :product_id

          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::Commit::Type::OrSymbol
            )
          end
          attr_accessor :type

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

          # Required for "POSTPAID" commits: one true-up invoice date at or after access
          # ends. Spend totals must match access; quantity commits require
          # quantity_to_fiat_conversion_rate and invoice items containing only date_offset.
          # Optional for "PREPAID" commits: if not provided, this will be a "complimentary"
          # commit with no invoice.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule
              )
            )
          end
          attr_reader :invoice_schedule

          sig do
            params(
              invoice_schedule:
                MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::OrHash
            ).void
          end
          attr_writer :invoice_schedule

          # displayed on invoices
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # If multiple commits are applicable, the one with the lower priority will apply
          # first.
          sig { returns(T.nilable(Float)) }
          attr_reader :priority

          sig { params(priority: Float).void }
          attr_writer :priority

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Commit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V1::PackageCreateParams::Commit::RateType::OrSymbol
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

          # A temporary ID for the commit that can be used to reference the commit for
          # commit specific overrides.
          sig { returns(T.nilable(String)) }
          attr_reader :temporary_id

          sig { params(temporary_id: String).void }
          attr_writer :temporary_id

          sig do
            params(
              access_schedule:
                MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::OrHash,
              product_id: String,
              type:
                MetronomeSDK::V1::PackageCreateParams::Commit::Type::OrSymbol,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              invoice_schedule:
                MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::OrHash,
              name: String,
              priority: Float,
              rate_type:
                MetronomeSDK::V1::PackageCreateParams::Commit::RateType::OrSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash],
              temporary_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Required: Schedule for distributing the commit to the customer. For "POSTPAID"
            # commits only one schedule item is allowed. Spend access must match the invoice
            # total; quantity access specifies the native unit obligation.
            access_schedule:,
            product_id:,
            type:,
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
            # Required for "POSTPAID" commits: one true-up invoice date at or after access
            # ends. Spend totals must match access; quantity commits require
            # quantity_to_fiat_conversion_rate and invoice items containing only date_offset.
            # Optional for "PREPAID" commits: if not provided, this will be a "complimentary"
            # commit with no invoice.
            invoice_schedule: nil,
            # displayed on invoices
            name: nil,
            # If multiple commits are applicable, the one with the lower priority will apply
            # first.
            priority: nil,
            rate_type: nil,
            # Fraction of unused segments that will be rolled over. Must be between 0 and 1.
            rollover_fraction: nil,
            # List of filters that determine what kind of customer usage draws down a commit
            # or credit. A customer's usage needs to meet the condition of at least one of the
            # specifiers to contribute to a commit's or credit's drawdown. This field cannot
            # be used together with `applicable_product_ids` or `applicable_product_tags`.
            specifiers: nil,
            # A temporary ID for the commit that can be used to reference the commit for
            # commit specific overrides.
            temporary_id: nil
          )
          end

          sig do
            override.returns(
              {
                access_schedule:
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule,
                product_id: String,
                type:
                  MetronomeSDK::V1::PackageCreateParams::Commit::Type::OrSymbol,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                invoice_schedule:
                  MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule,
                name: String,
                priority: Float,
                rate_type:
                  MetronomeSDK::V1::PackageCreateParams::Commit::RateType::OrSymbol,
                rollover_fraction: Float,
                specifiers: T::Array[MetronomeSDK::CommitSpecifierInput],
                temporary_id: String
              }
            )
          end
          def to_hash
          end

          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem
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
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::AccessType::OrSymbol
              ).void
            end
            attr_writer :access_type

            # Defaults to USD (cents) if not passed
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # Required: Schedule for distributing the commit to the customer. For "POSTPAID"
            # commits only one schedule item is allowed. Spend access must match the invoice
            # total; quantity access specifies the native unit obligation.
            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::OrHash
                  ],
                access_type:
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::AccessType::OrSymbol,
                credit_type_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              schedule_items:,
              # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
              # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
              # omitted.
              access_type: nil,
              # Defaults to USD (cents) if not passed
              credit_type_id: nil
            )
            end

            sig do
              override.returns(
                {
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem
                    ],
                  access_type:
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::AccessType::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(Float) }
              attr_accessor :amount

              # Offset relative to the start of this segment indicating when it should end.
              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration
                )
              end
              attr_reader :duration

              sig do
                params(
                  duration:
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::OrHash
                ).void
              end
              attr_writer :duration

              # Date relative to the contract start date indicating the start of this schedule
              # segment.
              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset
                )
              end
              attr_reader :starting_at_offset

              sig do
                params(
                  starting_at_offset:
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::OrHash
                ).void
              end
              attr_writer :starting_at_offset

              sig do
                params(
                  amount: Float,
                  duration:
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::OrHash,
                  starting_at_offset:
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                amount:,
                # Offset relative to the start of this segment indicating when it should end.
                duration:,
                # Date relative to the contract start date indicating the start of this schedule
                # segment.
                starting_at_offset:
              )
              end

              sig do
                override.returns(
                  {
                    amount: Float,
                    duration:
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration,
                    starting_at_offset:
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset
                  }
                )
              end
              def to_hash
              end

              class Duration < MetronomeSDK::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration,
                      MetronomeSDK::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit::OrSymbol
                  )
                end
                attr_accessor :unit

                sig { returns(Integer) }
                attr_accessor :value

                # Offset relative to the start of this segment indicating when it should end.
                sig do
                  params(
                    unit:
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit::OrSymbol,
                    value: Integer
                  ).returns(T.attached_class)
                end
                def self.new(unit:, value:)
                end

                sig do
                  override.returns(
                    {
                      unit:
                        MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit::OrSymbol,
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
                        MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DAYS =
                    T.let(
                      :DAYS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                    )
                  WEEKS =
                    T.let(
                      :WEEKS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                    )
                  MONTHS =
                    T.let(
                      :MONTHS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                    )
                  YEARS =
                    T.let(
                      :YEARS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end

              class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset,
                      MetronomeSDK::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::OrSymbol
                  )
                end
                attr_accessor :unit

                sig { returns(Integer) }
                attr_accessor :value

                # Date relative to the contract start date indicating the start of this schedule
                # segment.
                sig do
                  params(
                    unit:
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::OrSymbol,
                    value: Integer
                  ).returns(T.attached_class)
                end
                def self.new(unit:, value:)
                end

                sig do
                  override.returns(
                    {
                      unit:
                        MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::OrSymbol,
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
                        MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DAYS =
                    T.let(
                      :DAYS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                    )
                  WEEKS =
                    T.let(
                      :WEEKS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                    )
                  MONTHS =
                    T.let(
                      :MONTHS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                    )
                  YEARS =
                    T.let(
                      :YEARS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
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
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Commit::AccessSchedule::AccessType::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          module Type
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V1::PackageCreateParams::Commit::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PREPAID =
              T.let(
                :PREPAID,
                MetronomeSDK::V1::PackageCreateParams::Commit::Type::TaggedSymbol
              )
            POSTPAID =
              T.let(
                :POSTPAID,
                MetronomeSDK::V1::PackageCreateParams::Commit::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Commit::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Provide both unit_price and quantity, except for quantity postpaid commits,
            # which require only date_offset.
            sig do
              returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem
                ]
              )
            end
            attr_accessor :schedule_items

            # Defaults to USD (cents) if not passed.
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # If true, this schedule will not generate an invoice.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :do_not_invoice

            sig { params(do_not_invoice: T::Boolean).void }
            attr_writer :do_not_invoice

            # Fiat minor units (for example, USD cents) per unused native unit of a
            # quantity-based postpaid commit. When provided, invoice items contain only
            # date_offset.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity_to_fiat_conversion_rate

            sig { params(quantity_to_fiat_conversion_rate: Float).void }
            attr_writer :quantity_to_fiat_conversion_rate

            # Required for "POSTPAID" commits: one true-up invoice date at or after access
            # ends. Spend totals must match access; quantity commits require
            # quantity_to_fiat_conversion_rate and invoice items containing only date_offset.
            # Optional for "PREPAID" commits: if not provided, this will be a "complimentary"
            # commit with no invoice.
            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::OrHash
                  ],
                credit_type_id: String,
                do_not_invoice: T::Boolean,
                quantity_to_fiat_conversion_rate: Float
              ).returns(T.attached_class)
            end
            def self.new(
              # Provide both unit_price and quantity, except for quantity postpaid commits,
              # which require only date_offset.
              schedule_items:,
              # Defaults to USD (cents) if not passed.
              credit_type_id: nil,
              # If true, this schedule will not generate an invoice.
              do_not_invoice: nil,
              # Fiat minor units (for example, USD cents) per unused native unit of a
              # quantity-based postpaid commit. When provided, invoice items contain only
              # date_offset.
              quantity_to_fiat_conversion_rate: nil
            )
            end

            sig do
              override.returns(
                {
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem
                    ],
                  credit_type_id: String,
                  do_not_invoice: T::Boolean,
                  quantity_to_fiat_conversion_rate: Float
                }
              )
            end
            def to_hash
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Date relative to the contract start date.
              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset
                )
              end
              attr_reader :date_offset

              sig do
                params(
                  date_offset:
                    MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::OrHash
                ).void
              end
              attr_writer :date_offset

              # Quantity for the charge. Will be multiplied by unit_price to determine the
              # amount.
              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              # Unit price for the charge. Will be multiplied by quantity to determine the
              # amount.
              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  date_offset:
                    MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::OrHash,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                # Date relative to the contract start date.
                date_offset:,
                # Quantity for the charge. Will be multiplied by unit_price to determine the
                # amount.
                quantity: nil,
                # Unit price for the charge. Will be multiplied by quantity to determine the
                # amount.
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    date_offset:
                      MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end

              class DateOffset < MetronomeSDK::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset,
                      MetronomeSDK::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit::OrSymbol
                  )
                end
                attr_accessor :unit

                sig { returns(Integer) }
                attr_accessor :value

                # Date relative to the contract start date.
                sig do
                  params(
                    unit:
                      MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit::OrSymbol,
                    value: Integer
                  ).returns(T.attached_class)
                end
                def self.new(unit:, value:)
                end

                sig do
                  override.returns(
                    {
                      unit:
                        MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit::OrSymbol,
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
                        MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DAYS =
                    T.let(
                      :DAYS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                    )
                  WEEKS =
                    T.let(
                      :WEEKS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                    )
                  MONTHS =
                    T.let(
                      :MONTHS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                    )
                  YEARS =
                    T.let(
                      :YEARS,
                      MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        MetronomeSDK::V1::PackageCreateParams::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end
            end
          end

          module RateType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V1::PackageCreateParams::Commit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V1::PackageCreateParams::Commit::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V1::PackageCreateParams::Commit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Commit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Credit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::Credit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Schedule for distributing the credit to the customer.
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule
            )
          end
          attr_reader :access_schedule

          sig do
            params(
              access_schedule:
                MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::OrHash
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

          # displayed on invoices
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # If multiple credits are applicable, the one with the lower priority will apply
          # first.
          sig { returns(T.nilable(Float)) }
          attr_reader :priority

          sig { params(priority: Float).void }
          attr_writer :priority

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Credit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V1::PackageCreateParams::Credit::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown. This field cannot
          # be used together with `applicable_product_ids` or `applicable_product_tags`.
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
                MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::OrHash,
              product_id: String,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              name: String,
              priority: Float,
              rate_type:
                MetronomeSDK::V1::PackageCreateParams::Credit::RateType::OrSymbol,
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
            # displayed on invoices
            name: nil,
            # If multiple credits are applicable, the one with the lower priority will apply
            # first.
            priority: nil,
            rate_type: nil,
            # List of filters that determine what kind of customer usage draws down a commit
            # or credit. A customer's usage needs to meet the condition of at least one of the
            # specifiers to contribute to a commit's or credit's drawdown. This field cannot
            # be used together with `applicable_product_ids` or `applicable_product_tags`.
            specifiers: nil
          )
          end

          sig do
            override.returns(
              {
                access_schedule:
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule,
                product_id: String,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                name: String,
                priority: Float,
                rate_type:
                  MetronomeSDK::V1::PackageCreateParams::Credit::RateType::OrSymbol,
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
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem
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
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::AccessType::OrSymbol
              ).void
            end
            attr_writer :access_type

            # Defaults to USD (cents) if not passed
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # Schedule for distributing the credit to the customer.
            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::OrHash
                  ],
                access_type:
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::AccessType::OrSymbol,
                credit_type_id: String
              ).returns(T.attached_class)
            end
            def self.new(
              schedule_items:,
              # Determines how the balance is drawn down. `SPEND` deducts the dollar cost of
              # usage. `QUANTITY` deducts the number of units used. Defaults to `SPEND` if
              # omitted.
              access_type: nil,
              # Defaults to USD (cents) if not passed
              credit_type_id: nil
            )
            end

            sig do
              override.returns(
                {
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem
                    ],
                  access_type:
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::AccessType::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig { returns(Float) }
              attr_accessor :amount

              # Offset relative to the start of this segment indicating when it should end.
              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration
                )
              end
              attr_reader :duration

              sig do
                params(
                  duration:
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::OrHash
                ).void
              end
              attr_writer :duration

              # Date relative to the contract start date indicating the start of this schedule
              # segment.
              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset
                )
              end
              attr_reader :starting_at_offset

              sig do
                params(
                  starting_at_offset:
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::OrHash
                ).void
              end
              attr_writer :starting_at_offset

              sig do
                params(
                  amount: Float,
                  duration:
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::OrHash,
                  starting_at_offset:
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::OrHash
                ).returns(T.attached_class)
              end
              def self.new(
                amount:,
                # Offset relative to the start of this segment indicating when it should end.
                duration:,
                # Date relative to the contract start date indicating the start of this schedule
                # segment.
                starting_at_offset:
              )
              end

              sig do
                override.returns(
                  {
                    amount: Float,
                    duration:
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration,
                    starting_at_offset:
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset
                  }
                )
              end
              def to_hash
              end

              class Duration < MetronomeSDK::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration,
                      MetronomeSDK::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit::OrSymbol
                  )
                end
                attr_accessor :unit

                sig { returns(Integer) }
                attr_accessor :value

                # Offset relative to the start of this segment indicating when it should end.
                sig do
                  params(
                    unit:
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit::OrSymbol,
                    value: Integer
                  ).returns(T.attached_class)
                end
                def self.new(unit:, value:)
                end

                sig do
                  override.returns(
                    {
                      unit:
                        MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit::OrSymbol,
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
                        MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DAYS =
                    T.let(
                      :DAYS,
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                    )
                  WEEKS =
                    T.let(
                      :WEEKS,
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                    )
                  MONTHS =
                    T.let(
                      :MONTHS,
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                    )
                  YEARS =
                    T.let(
                      :YEARS,
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::Duration::Unit::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
              end

              class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset,
                      MetronomeSDK::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::OrSymbol
                  )
                end
                attr_accessor :unit

                sig { returns(Integer) }
                attr_accessor :value

                # Date relative to the contract start date indicating the start of this schedule
                # segment.
                sig do
                  params(
                    unit:
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::OrSymbol,
                    value: Integer
                  ).returns(T.attached_class)
                end
                def self.new(unit:, value:)
                end

                sig do
                  override.returns(
                    {
                      unit:
                        MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::OrSymbol,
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
                        MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DAYS =
                    T.let(
                      :DAYS,
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                    )
                  WEEKS =
                    T.let(
                      :WEEKS,
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                    )
                  MONTHS =
                    T.let(
                      :MONTHS,
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                    )
                  YEARS =
                    T.let(
                      :YEARS,
                      MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit::TaggedSymbol
                      ]
                    )
                  end
                  def self.values
                  end
                end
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
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Credit::AccessSchedule::AccessType::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Credit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V1::PackageCreateParams::Credit::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V1::PackageCreateParams::Credit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Credit::RateType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        module DeliveryMethod
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::V1::PackageCreateParams::DeliveryMethod
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DIRECT_TO_BILLING_PROVIDER =
            T.let(
              :direct_to_billing_provider,
              MetronomeSDK::V1::PackageCreateParams::DeliveryMethod::TaggedSymbol
            )
          AWS_SQS =
            T.let(
              :aws_sqs,
              MetronomeSDK::V1::PackageCreateParams::DeliveryMethod::TaggedSymbol
            )
          AWS_SNS =
            T.let(
              :aws_sns,
              MetronomeSDK::V1::PackageCreateParams::DeliveryMethod::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::DeliveryMethod::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Duration < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::Duration,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::Duration::Unit::OrSymbol
            )
          end
          attr_accessor :unit

          sig { returns(Integer) }
          attr_accessor :value

          sig do
            params(
              unit:
                MetronomeSDK::V1::PackageCreateParams::Duration::Unit::OrSymbol,
              value: Integer
            ).returns(T.attached_class)
          end
          def self.new(unit:, value:)
          end

          sig do
            override.returns(
              {
                unit:
                  MetronomeSDK::V1::PackageCreateParams::Duration::Unit::OrSymbol,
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
                  MetronomeSDK::V1::PackageCreateParams::Duration::Unit
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DAYS =
              T.let(
                :DAYS,
                MetronomeSDK::V1::PackageCreateParams::Duration::Unit::TaggedSymbol
              )
            WEEKS =
              T.let(
                :WEEKS,
                MetronomeSDK::V1::PackageCreateParams::Duration::Unit::TaggedSymbol
              )
            MONTHS =
              T.let(
                :MONTHS,
                MetronomeSDK::V1::PackageCreateParams::Duration::Unit::TaggedSymbol
              )
            YEARS =
              T.let(
                :YEARS,
                MetronomeSDK::V1::PackageCreateParams::Duration::Unit::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Duration::Unit::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
        # prices automatically. EXPLICIT prioritization requires specifying priorities for
        # each multiplier; the one with the lowest priority value will be prioritized
        # first. If tiered overrides are used, prioritization must be explicit.
        module MultiplierOverridePrioritization
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::V1::PackageCreateParams::MultiplierOverridePrioritization
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LOWEST_MULTIPLIER =
            T.let(
              :LOWEST_MULTIPLIER,
              MetronomeSDK::V1::PackageCreateParams::MultiplierOverridePrioritization::TaggedSymbol
            )
          EXPLICIT =
            T.let(
              :EXPLICIT,
              MetronomeSDK::V1::PackageCreateParams::MultiplierOverridePrioritization::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::MultiplierOverridePrioritization::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Override < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::Override,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Specifies which products the override will apply to.
          sig do
            returns(
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier
              ]
            )
          end
          attr_accessor :override_specifiers

          # Offset relative to contract start date indicating when the override will start
          # applying (inclusive)
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset
            )
          end
          attr_reader :starting_at_offset

          sig do
            params(
              starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::OrHash
            ).void
          end
          attr_writer :starting_at_offset

          # Offset relative to override start indicating when the override will stop
          # applying (exclusive)
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Override::Duration
              )
            )
          end
          attr_reader :duration

          sig do
            params(
              duration:
                MetronomeSDK::V1::PackageCreateParams::Override::Duration::OrHash
            ).void
          end
          attr_writer :duration

          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :entitled

          sig { params(entitled: T::Boolean).void }
          attr_writer :entitled

          # Indicates whether the override should only apply to commits. Defaults to
          # `false`. If `true` you can specify relevant commits in `override_specifiers` by
          # passing `commit_ids`, `recurring_commit_ids`, or `any_commit_or_credit_ids`. If
          # you do not specify any of these fields, the override will apply when consuming
          # any prepaid commit, postpaid commit, or credit
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :is_commit_specific

          sig { params(is_commit_specific: T::Boolean).void }
          attr_writer :is_commit_specific

          # Required for MULTIPLIER type. Must be >=0.
          sig { returns(T.nilable(Float)) }
          attr_reader :multiplier

          sig { params(multiplier: Float).void }
          attr_writer :multiplier

          # Required for OVERWRITE type.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate
              )
            )
          end
          attr_reader :overwrite_rate

          sig do
            params(
              overwrite_rate:
                MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::OrHash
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

          # Indicates whether the override applies to commit rates or list rates. Can only
          # be used for overrides that have `is_commit_specific` set to `true`. Defaults to
          # `"LIST_RATE"`.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Override::Target::OrSymbol
              )
            )
          end
          attr_reader :target

          sig do
            params(
              target:
                MetronomeSDK::V1::PackageCreateParams::Override::Target::OrSymbol
            ).void
          end
          attr_writer :target

          # Required for TIERED type. Must have at least one tier.
          sig do
            returns(
              T.nilable(
                T::Array[MetronomeSDK::V1::PackageCreateParams::Override::Tier]
              )
            )
          end
          attr_reader :tiers

          sig do
            params(
              tiers:
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Override::Tier::OrHash
                ]
            ).void
          end
          attr_writer :tiers

          # Overwrites are prioritized over multipliers and tiered overrides.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Override::Type::OrSymbol
              )
            )
          end
          attr_reader :type

          sig do
            params(
              type:
                MetronomeSDK::V1::PackageCreateParams::Override::Type::OrSymbol
            ).void
          end
          attr_writer :type

          sig do
            params(
              override_specifiers:
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::OrHash
                ],
              starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::OrHash,
              duration:
                MetronomeSDK::V1::PackageCreateParams::Override::Duration::OrHash,
              entitled: T::Boolean,
              is_commit_specific: T::Boolean,
              multiplier: Float,
              overwrite_rate:
                MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::OrHash,
              priority: Float,
              target:
                MetronomeSDK::V1::PackageCreateParams::Override::Target::OrSymbol,
              tiers:
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Override::Tier::OrHash
                ],
              type:
                MetronomeSDK::V1::PackageCreateParams::Override::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Specifies which products the override will apply to.
            override_specifiers:,
            # Offset relative to contract start date indicating when the override will start
            # applying (inclusive)
            starting_at_offset:,
            # Offset relative to override start indicating when the override will stop
            # applying (exclusive)
            duration: nil,
            entitled: nil,
            # Indicates whether the override should only apply to commits. Defaults to
            # `false`. If `true` you can specify relevant commits in `override_specifiers` by
            # passing `commit_ids`, `recurring_commit_ids`, or `any_commit_or_credit_ids`. If
            # you do not specify any of these fields, the override will apply when consuming
            # any prepaid commit, postpaid commit, or credit
            is_commit_specific: nil,
            # Required for MULTIPLIER type. Must be >=0.
            multiplier: nil,
            # Required for OVERWRITE type.
            overwrite_rate: nil,
            # Required for EXPLICIT multiplier prioritization scheme and all TIERED overrides.
            # Under EXPLICIT prioritization, overwrites are prioritized first, and then tiered
            # and multiplier overrides are prioritized by their priority value (lowest first).
            # Must be > 0.
            priority: nil,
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
                override_specifiers:
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier
                  ],
                starting_at_offset:
                  MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset,
                duration:
                  MetronomeSDK::V1::PackageCreateParams::Override::Duration,
                entitled: T::Boolean,
                is_commit_specific: T::Boolean,
                multiplier: Float,
                overwrite_rate:
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate,
                priority: Float,
                target:
                  MetronomeSDK::V1::PackageCreateParams::Override::Target::OrSymbol,
                tiers:
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Override::Tier
                  ],
                type:
                  MetronomeSDK::V1::PackageCreateParams::Override::Type::OrSymbol
              }
            )
          end
          def to_hash
          end

          class OverrideSpecifier < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier,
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
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::OrSymbol
                )
              )
            end
            attr_reader :billing_frequency

            sig do
              params(
                billing_frequency:
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::OrSymbol
              ).void
            end
            attr_writer :billing_frequency

            # Can only be used for commit specific overrides. Must be used in conjunction with
            # one of `product_id`, `product_tags`, `pricing_group_values`, or
            # `presentation_group_values`. If provided, the override will only apply to the
            # specified commits. If not provided, the override will apply to all commits.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :commit_ids

            sig { params(commit_ids: T::Array[String]).void }
            attr_writer :commit_ids

            # A map of group names to values. The override will only apply to line items with
            # the specified presentation group values.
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
            # one of `product_id`, `product_tags`, `pricing_group_values`, or
            # `presentation_group_values`. If provided, the override will only apply to
            # commits created by the specified recurring commit ids.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :recurring_commit_ids

            sig { params(recurring_commit_ids: T::Array[String]).void }
            attr_writer :recurring_commit_ids

            sig do
              params(
                any_commit_or_credit_ids: T::Array[String],
                billing_frequency:
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::OrSymbol,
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
              # Can only be used for commit specific overrides. Must be used in conjunction with
              # one of `product_id`, `product_tags`, `pricing_group_values`, or
              # `presentation_group_values`. If provided, the override will only apply to the
              # specified commits. If not provided, the override will apply to all commits.
              commit_ids: nil,
              # A map of group names to values. The override will only apply to line items with
              # the specified presentation group values.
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
              # one of `product_id`, `product_tags`, `pricing_group_values`, or
              # `presentation_group_values`. If provided, the override will only apply to
              # commits created by the specified recurring commit ids.
              recurring_commit_ids: nil
            )
            end

            sig do
              override.returns(
                {
                  any_commit_or_credit_ids: T::Array[String],
                  billing_frequency:
                    MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              MONTHLY =
                T.let(
                  :MONTHLY,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )
              QUARTERLY =
                T.let(
                  :QUARTERLY,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )
              SEMI_ANNUAL =
                T.let(
                  :SEMI_ANNUAL,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )
              ANNUAL =
                T.let(
                  :ANNUAL,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )
              WEEKLY =
                T.let(
                  :WEEKLY,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Override::OverrideSpecifier::BillingFrequency::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # Offset relative to contract start date indicating when the override will start
            # applying (inclusive)
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Override::StartingAtOffset::Unit::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Duration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::Override::Duration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # Offset relative to override start indicating when the override will stop
            # applying (exclusive)
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Override::Duration::Unit::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::OrSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FLAT =
                T.let(
                  :FLAT,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::TaggedSymbol
                )
              PERCENTAGE =
                T.let(
                  :PERCENTAGE,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::TaggedSymbol
                )
              SUBSCRIPTION =
                T.let(
                  :SUBSCRIPTION,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::TaggedSymbol
                )
              TIERED =
                T.let(
                  :TIERED,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::TaggedSymbol
                )
              TIERED_PERCENTAGE =
                T.let(
                  :TIERED_PERCENTAGE,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::TaggedSymbol
                )
              CUSTOM =
                T.let(
                  :CUSTOM,
                  MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Override::OverwriteRate::RateType::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Override::Target
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V1::PackageCreateParams::Override::Target::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V1::PackageCreateParams::Override::Target::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Override::Target::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Override::Tier,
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
                  MetronomeSDK::V1::PackageCreateParams::Override::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            OVERWRITE =
              T.let(
                :OVERWRITE,
                MetronomeSDK::V1::PackageCreateParams::Override::Type::TaggedSymbol
              )
            MULTIPLIER =
              T.let(
                :MULTIPLIER,
                MetronomeSDK::V1::PackageCreateParams::Override::Type::TaggedSymbol
              )
            TIERED =
              T.let(
                :TIERED,
                MetronomeSDK::V1::PackageCreateParams::Override::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Override::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class RecurringCommit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # The amount of commit to grant.
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount
            )
          end
          attr_reader :access_amount

          sig do
            params(
              access_amount:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::OrHash
            ).void
          end
          attr_writer :access_amount

          # Defines the length of the access schedule for each created commit/credit. The
          # value represents the number of units. Unit defaults to "PERIODS", where the
          # length of a period is determined by the recurrence_frequency.
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration
            )
          end
          attr_reader :commit_duration

          sig do
            params(
              commit_duration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::OrHash
            ).void
          end
          attr_writer :commit_duration

          # Will be passed down to the individual commits
          sig { returns(Float) }
          attr_accessor :priority

          sig { returns(String) }
          attr_accessor :product_id

          # Offset relative to the contract start date that determines the start time for
          # the first commit
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset
            )
          end
          attr_reader :starting_at_offset

          sig do
            params(
              starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::OrHash
            ).void
          end
          attr_writer :starting_at_offset

          # Which date each recurring commit or credit created from this template anchors
          # its periods to. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement
          # anchor. `SUBSCRIPTION_START` requires a `subscription_config`. `CUSTOM_DATE`
          # requires an `anchor_date` supplied per contract through
          # `package_customizations.modify_recurring_commits` or `modify_recurring_credits`.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::OrSymbol
              )
            )
          end
          attr_reader :anchor_date

          sig do
            params(
              anchor_date:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::OrSymbol
            ).void
          end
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

          # Offset relative to the recurring credit start that determines when the contract
          # will stop creating recurring commits. optional
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration
              )
            )
          end
          attr_reader :duration

          sig do
            params(
              duration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::OrHash
            ).void
          end
          attr_writer :duration

          # The amount the customer should be billed for the commit. Not required.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::InvoiceAmount
              )
            )
          end
          attr_reader :invoice_amount

          sig do
            params(
              invoice_amount:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::InvoiceAmount::OrHash
            ).void
          end
          attr_writer :invoice_amount

          # displayed on invoices. will be passed through to the individual commits
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # Determines whether the first and last commit will be prorated. If not provided,
          # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::OrSymbol
              )
            )
          end
          attr_reader :proration

          sig do
            params(
              proration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::OrSymbol
            ).void
          end
          attr_writer :proration

          # Optional rounding configuration for prorated recurring commit amounts.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding
              )
            )
          end
          attr_reader :proration_rounding

          sig do
            params(
              proration_rounding:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::OrHash
            ).void
          end
          attr_writer :proration_rounding

          # Whether the created commits will use the commit rate or list rate
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RateType::OrSymbol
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
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::OrSymbol
              )
            )
          end
          attr_reader :recurrence_frequency

          sig do
            params(
              recurrence_frequency:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::OrSymbol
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
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig
              )
            )
          end
          attr_reader :subscription_config

          sig do
            params(
              subscription_config:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::OrHash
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
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::OrHash,
              commit_duration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::OrHash,
              priority: Float,
              product_id: String,
              starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::OrHash,
              anchor_date:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::OrSymbol,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              duration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::OrHash,
              invoice_amount:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::InvoiceAmount::OrHash,
              name: String,
              proration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::OrSymbol,
              proration_rounding:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::OrHash,
              rate_type:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RateType::OrSymbol,
              recurrence_frequency:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::OrSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash],
              subscription_config:
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::OrHash,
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
            # Offset relative to the contract start date that determines the start time for
            # the first commit
            starting_at_offset:,
            # Which date each recurring commit or credit created from this template anchors
            # its periods to. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement
            # anchor. `SUBSCRIPTION_START` requires a `subscription_config`. `CUSTOM_DATE`
            # requires an `anchor_date` supplied per contract through
            # `package_customizations.modify_recurring_commits` or `modify_recurring_credits`.
            anchor_date: nil,
            # Will be passed down to the individual commits
            applicable_product_ids: nil,
            # Will be passed down to the individual commits
            applicable_product_tags: nil,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # Will be passed down to the individual commits
            description: nil,
            # Offset relative to the recurring credit start that determines when the contract
            # will stop creating recurring commits. optional
            duration: nil,
            # The amount the customer should be billed for the commit. Not required.
            invoice_amount: nil,
            # displayed on invoices. will be passed through to the individual commits
            name: nil,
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount,
                commit_duration:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration,
                priority: Float,
                product_id: String,
                starting_at_offset:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset,
                anchor_date:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::OrSymbol,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                duration:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration,
                invoice_amount:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::InvoiceAmount,
                name: String,
                proration:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::OrSymbol,
                proration_rounding:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding,
                rate_type:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RateType::OrSymbol,
                recurrence_frequency:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::OrSymbol,
                rollover_fraction: Float,
                specifiers: T::Array[MetronomeSDK::CommitSpecifierInput],
                subscription_config:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig,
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount,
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::AccessType::OrSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::AccessType::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::AccessType::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AccessAmount::AccessType::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :value

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::Unit::OrSymbol
                )
              )
            end
            attr_reader :unit

            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::Unit::OrSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::Unit::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(value:, unit: nil)
            end

            sig do
              override.returns(
                {
                  value: Float,
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::Unit::OrSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PERIODS =
                T.let(
                  :PERIODS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::CommitDuration::Unit::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # Offset relative to the contract start date that determines the start time for
            # the first commit
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::StartingAtOffset::Unit::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # Which date each recurring commit or credit created from this template anchors
          # its periods to. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement
          # anchor. `SUBSCRIPTION_START` requires a `subscription_config`. `CUSTOM_DATE`
          # requires an `anchor_date` supplied per contract through
          # `package_customizations.modify_recurring_commits` or `modify_recurring_credits`.
          module AnchorDate
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SUBSCRIPTION_START =
              T.let(
                :SUBSCRIPTION_START,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::TaggedSymbol
              )
            FIRST_OF_MONTH =
              T.let(
                :FIRST_OF_MONTH,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::TaggedSymbol
              )
            USAGE_STATEMENT_ANCHOR =
              T.let(
                :USAGE_STATEMENT_ANCHOR,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::TaggedSymbol
              )
            CUSTOM_DATE =
              T.let(
                :CUSTOM_DATE,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::AnchorDate::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Duration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # Offset relative to the recurring credit start that determines when the contract
            # will stop creating recurring commits. optional
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Duration::Unit::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::InvoiceAmount,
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NONE =
              T.let(
                :NONE,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::TaggedSymbol
              )
            FIRST =
              T.let(
                :FIRST,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::TaggedSymbol
              )
            LAST =
              T.let(
                :LAST,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::TaggedSymbol
              )
            FIRST_AND_LAST =
              T.let(
                :FIRST_AND_LAST,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::Proration::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access
                )
              )
            end
            attr_reader :access

            sig do
              params(
                access:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::OrHash
              ).void
            end
            attr_writer :access

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice
                )
              )
            end
            attr_reader :invoice

            sig do
              params(
                invoice:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::OrHash
              ).void
            end
            attr_writer :invoice

            # Optional rounding configuration for prorated recurring commit amounts.
            sig do
              params(
                access:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::OrHash,
                invoice:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::OrHash
              ).returns(T.attached_class)
            end
            def self.new(access: nil, invoice: nil)
            end

            sig do
              override.returns(
                {
                  access:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access,
                  invoice:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice
                }
              )
            end
            def to_hash
            end

            class Access < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Number of decimal places to round to. Applied directly to the stored monetary
              # representation. Negative values round to powers of 10 (e.g., -2 rounds to
              # nearest 100 in the stored unit. For USD, this means rounding to the nearest
              # dollar).
              sig { returns(Float) }
              attr_accessor :decimal_places

              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Number of decimal places to round to. Applied directly to the stored monetary
                # representation. Negative values round to powers of 10 (e.g., -2 rounds to
                # nearest 100 in the stored unit. For USD, this means rounding to the nearest
                # dollar).
                decimal_places:,
                rounding_method:
              )
              end

              sig do
                override.returns(
                  {
                    decimal_places: Float,
                    rounding_method:
                      MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Number of decimal places to round to. Applied directly to the stored monetary
              # representation. Negative values round to powers of 10 (e.g., -2 rounds to
              # nearest 100 in the stored unit. For USD, this means rounding to the nearest
              # dollar).
              sig { returns(Float) }
              attr_accessor :decimal_places

              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Number of decimal places to round to. Applied directly to the stored monetary
                # representation. Negative values round to powers of 10 (e.g., -2 rounds to
                # nearest 100 in the stored unit. For USD, this means rounding to the nearest
                # dollar).
                decimal_places:,
                rounding_method:
              )
              end

              sig do
                override.returns(
                  {
                    decimal_places: Float,
                    rounding_method:
                      MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V1::PackageCreateParams::RecurringCommit::ProrationRounding::Invoice::RoundingMethod::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RateType::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MONTHLY =
              T.let(
                :MONTHLY,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            QUARTERLY =
              T.let(
                :QUARTERLY,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            SEMI_ANNUAL =
              T.let(
                :SEMI_ANNUAL,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            ANNUAL =
              T.let(
                :ANNUAL,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            WEEKLY =
              T.let(
                :WEEKLY,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::TaggedSymbol
              )
            DAILY =
              T.let(
                :DAILY,
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::RecurrenceFrequency::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig
              )
            end
            attr_reader :apply_seat_increase_config

            sig do
              params(
                apply_seat_increase_config:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig::OrHash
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy::OrSymbol
                )
              )
            end
            attr_reader :access_policy

            sig do
              params(
                access_policy:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy::OrSymbol
              ).void
            end
            attr_writer :access_policy

            # If set to POOLED, allocation added per seat is pooled across the account. If set
            # to INDIVIDUAL, each seat in the subscription will have its own allocation.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::Allocation::OrSymbol
                )
              )
            end
            attr_reader :allocation

            sig do
              params(
                allocation:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::Allocation::OrSymbol
              ).void
            end
            attr_writer :allocation

            # Attach a subscription to the recurring commit/credit.
            sig do
              params(
                apply_seat_increase_config:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig::OrHash,
                subscription_id: String,
                access_policy:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy::OrSymbol,
                allocation:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::Allocation::OrSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig,
                  subscription_id: String,
                  access_policy:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy::OrSymbol,
                  allocation:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::Allocation::OrSymbol
                }
              )
            end
            def to_hash
            end

            class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BILLING_PERIOD_PAID =
                T.let(
                  :BILLING_PERIOD_PAID,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                )
              INITIAL_BILLING_PERIOD_PAID_ONLY =
                T.let(
                  :INITIAL_BILLING_PERIOD_PAID_ONLY,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::AccessPolicy::TaggedSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::Allocation
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              INDIVIDUAL =
                T.let(
                  :INDIVIDUAL,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::Allocation::TaggedSymbol
                )
              POOLED =
                T.let(
                  :POOLED,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::Allocation::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCommit::SubscriptionConfig::Allocation::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class RecurringCredit < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # The amount of commit to grant.
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount
            )
          end
          attr_reader :access_amount

          sig do
            params(
              access_amount:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::OrHash
            ).void
          end
          attr_writer :access_amount

          # Defines the length of the access schedule for each created commit/credit. The
          # value represents the number of units. Unit defaults to "PERIODS", where the
          # length of a period is determined by the recurrence_frequency.
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration
            )
          end
          attr_reader :commit_duration

          sig do
            params(
              commit_duration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::OrHash
            ).void
          end
          attr_writer :commit_duration

          # Will be passed down to the individual commits
          sig { returns(Float) }
          attr_accessor :priority

          sig { returns(String) }
          attr_accessor :product_id

          # Offset relative to the contract start date that determines the start time for
          # the first commit
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset
            )
          end
          attr_reader :starting_at_offset

          sig do
            params(
              starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::OrHash
            ).void
          end
          attr_writer :starting_at_offset

          # Which date each recurring commit or credit created from this template anchors
          # its periods to. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement
          # anchor. `SUBSCRIPTION_START` requires a `subscription_config`. `CUSTOM_DATE`
          # requires an `anchor_date` supplied per contract through
          # `package_customizations.modify_recurring_commits` or `modify_recurring_credits`.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::OrSymbol
              )
            )
          end
          attr_reader :anchor_date

          sig do
            params(
              anchor_date:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::OrSymbol
            ).void
          end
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

          # Offset relative to the recurring credit start that determines when the contract
          # will stop creating recurring commits. optional
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration
              )
            )
          end
          attr_reader :duration

          sig do
            params(
              duration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::OrHash
            ).void
          end
          attr_writer :duration

          # displayed on invoices. will be passed through to the individual commits
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # Determines whether the first and last commit will be prorated. If not provided,
          # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::OrSymbol
              )
            )
          end
          attr_reader :proration

          sig do
            params(
              proration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::OrSymbol
            ).void
          end
          attr_writer :proration

          # Optional rounding configuration for prorated recurring credit amounts.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding
              )
            )
          end
          attr_reader :proration_rounding

          sig do
            params(
              proration_rounding:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::OrHash
            ).void
          end
          attr_writer :proration_rounding

          # Whether the created commits will use the commit rate or list rate
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RateType::OrSymbol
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
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::OrSymbol
              )
            )
          end
          attr_reader :recurrence_frequency

          sig do
            params(
              recurrence_frequency:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::OrSymbol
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
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig
              )
            )
          end
          attr_reader :subscription_config

          sig do
            params(
              subscription_config:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::OrHash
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
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::OrHash,
              commit_duration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::OrHash,
              priority: Float,
              product_id: String,
              starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::OrHash,
              anchor_date:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::OrSymbol,
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              duration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::OrHash,
              name: String,
              proration:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::OrSymbol,
              proration_rounding:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::OrHash,
              rate_type:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RateType::OrSymbol,
              recurrence_frequency:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::OrSymbol,
              rollover_fraction: Float,
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash],
              subscription_config:
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::OrHash,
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
            # Offset relative to the contract start date that determines the start time for
            # the first commit
            starting_at_offset:,
            # Which date each recurring commit or credit created from this template anchors
            # its periods to. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement
            # anchor. `SUBSCRIPTION_START` requires a `subscription_config`. `CUSTOM_DATE`
            # requires an `anchor_date` supplied per contract through
            # `package_customizations.modify_recurring_commits` or `modify_recurring_credits`.
            anchor_date: nil,
            # Will be passed down to the individual commits
            applicable_product_ids: nil,
            # Will be passed down to the individual commits
            applicable_product_tags: nil,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # Will be passed down to the individual commits
            description: nil,
            # Offset relative to the recurring credit start that determines when the contract
            # will stop creating recurring commits. optional
            duration: nil,
            # displayed on invoices. will be passed through to the individual commits
            name: nil,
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount,
                commit_duration:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration,
                priority: Float,
                product_id: String,
                starting_at_offset:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset,
                anchor_date:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::OrSymbol,
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                duration:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration,
                name: String,
                proration:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::OrSymbol,
                proration_rounding:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding,
                rate_type:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RateType::OrSymbol,
                recurrence_frequency:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::OrSymbol,
                rollover_fraction: Float,
                specifiers: T::Array[MetronomeSDK::CommitSpecifierInput],
                subscription_config:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig,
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount,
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::AccessType::OrSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::AccessType::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::AccessType::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AccessAmount::AccessType::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(Float) }
            attr_accessor :value

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::Unit::OrSymbol
                )
              )
            end
            attr_reader :unit

            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::Unit::OrSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::Unit::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(value:, unit: nil)
            end

            sig do
              override.returns(
                {
                  value: Float,
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::Unit::OrSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PERIODS =
                T.let(
                  :PERIODS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::CommitDuration::Unit::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # Offset relative to the contract start date that determines the start time for
            # the first commit
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::StartingAtOffset::Unit::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          # Which date each recurring commit or credit created from this template anchors
          # its periods to. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement
          # anchor. `SUBSCRIPTION_START` requires a `subscription_config`. `CUSTOM_DATE`
          # requires an `anchor_date` supplied per contract through
          # `package_customizations.modify_recurring_commits` or `modify_recurring_credits`.
          module AnchorDate
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SUBSCRIPTION_START =
              T.let(
                :SUBSCRIPTION_START,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::TaggedSymbol
              )
            FIRST_OF_MONTH =
              T.let(
                :FIRST_OF_MONTH,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::TaggedSymbol
              )
            USAGE_STATEMENT_ANCHOR =
              T.let(
                :USAGE_STATEMENT_ANCHOR,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::TaggedSymbol
              )
            CUSTOM_DATE =
              T.let(
                :CUSTOM_DATE,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::AnchorDate::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Duration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # Offset relative to the recurring credit start that determines when the contract
            # will stop creating recurring commits. optional
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Duration::Unit::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NONE =
              T.let(
                :NONE,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::TaggedSymbol
              )
            FIRST =
              T.let(
                :FIRST,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::TaggedSymbol
              )
            LAST =
              T.let(
                :LAST,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::TaggedSymbol
              )
            FIRST_AND_LAST =
              T.let(
                :FIRST_AND_LAST,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::Proration::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access
                )
              )
            end
            attr_reader :access

            sig do
              params(
                access:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::OrHash
              ).void
            end
            attr_writer :access

            # Optional rounding configuration for prorated recurring credit amounts.
            sig do
              params(
                access:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::OrHash
              ).returns(T.attached_class)
            end
            def self.new(access: nil)
            end

            sig do
              override.returns(
                {
                  access:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access
                }
              )
            end
            def to_hash
            end

            class Access < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Number of decimal places to round to. Applied directly to the stored monetary
              # representation. Negative values round to powers of 10 (e.g., -2 rounds to
              # nearest 100 in the stored unit. For USD, this means rounding to the nearest
              # dollar).
              sig { returns(Float) }
              attr_accessor :decimal_places

              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Number of decimal places to round to. Applied directly to the stored monetary
                # representation. Negative values round to powers of 10 (e.g., -2 rounds to
                # nearest 100 in the stored unit. For USD, this means rounding to the nearest
                # dollar).
                decimal_places:,
                rounding_method:
              )
              end

              sig do
                override.returns(
                  {
                    decimal_places: Float,
                    rounding_method:
                      MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V1::PackageCreateParams::RecurringCredit::ProrationRounding::Access::RoundingMethod::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RateType::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MONTHLY =
              T.let(
                :MONTHLY,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            QUARTERLY =
              T.let(
                :QUARTERLY,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            SEMI_ANNUAL =
              T.let(
                :SEMI_ANNUAL,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            ANNUAL =
              T.let(
                :ANNUAL,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            WEEKLY =
              T.let(
                :WEEKLY,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::TaggedSymbol
              )
            DAILY =
              T.let(
                :DAILY,
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::RecurrenceFrequency::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig
              )
            end
            attr_reader :apply_seat_increase_config

            sig do
              params(
                apply_seat_increase_config:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig::OrHash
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
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy::OrSymbol
                )
              )
            end
            attr_reader :access_policy

            sig do
              params(
                access_policy:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy::OrSymbol
              ).void
            end
            attr_writer :access_policy

            # If set to POOLED, allocation added per seat is pooled across the account. If set
            # to INDIVIDUAL, each seat in the subscription will have its own allocation.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::Allocation::OrSymbol
                )
              )
            end
            attr_reader :allocation

            sig do
              params(
                allocation:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::Allocation::OrSymbol
              ).void
            end
            attr_writer :allocation

            # Attach a subscription to the recurring commit/credit.
            sig do
              params(
                apply_seat_increase_config:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig::OrHash,
                subscription_id: String,
                access_policy:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy::OrSymbol,
                allocation:
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::Allocation::OrSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig,
                  subscription_id: String,
                  access_policy:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy::OrSymbol,
                  allocation:
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::Allocation::OrSymbol
                }
              )
            end
            def to_hash
            end

            class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig,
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BILLING_PERIOD_PAID =
                T.let(
                  :BILLING_PERIOD_PAID,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                )
              INITIAL_BILLING_PERIOD_PAID_ONLY =
                T.let(
                  :INITIAL_BILLING_PERIOD_PAID_ONLY,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::AccessPolicy::TaggedSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::Allocation
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              INDIVIDUAL =
                T.let(
                  :INDIVIDUAL,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::Allocation::TaggedSymbol
                )
              POOLED =
                T.let(
                  :POOLED,
                  MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::Allocation::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::RecurringCredit::SubscriptionConfig::Allocation::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class ScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::ScheduledCharge,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :product_id

          # Must provide schedule_items.
          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule
            )
          end
          attr_reader :schedule

          sig do
            params(
              schedule:
                MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::OrHash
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

          sig do
            params(
              product_id: String,
              schedule:
                MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::OrHash,
              custom_fields: T::Hash[Symbol, String],
              name: String
            ).returns(T.attached_class)
          end
          def self.new(
            product_id:,
            # Must provide schedule_items.
            schedule:,
            # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            custom_fields: nil,
            # displayed on invoices
            name: nil
          )
          end

          sig do
            override.returns(
              {
                product_id: String,
                schedule:
                  MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule,
                custom_fields: T::Hash[Symbol, String],
                name: String
              }
            )
          end
          def to_hash
          end

          class Schedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Provide both unit_price and quantity, except for quantity postpaid commits,
            # which require only date_offset.
            sig do
              returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem
                ]
              )
            end
            attr_accessor :schedule_items

            # Defaults to USD (cents) if not passed.
            sig { returns(T.nilable(String)) }
            attr_reader :credit_type_id

            sig { params(credit_type_id: String).void }
            attr_writer :credit_type_id

            # Fiat minor units (for example, USD cents) per unused native unit of a
            # quantity-based postpaid commit. When provided, invoice items contain only
            # date_offset.
            sig { returns(T.nilable(Float)) }
            attr_reader :quantity_to_fiat_conversion_rate

            sig { params(quantity_to_fiat_conversion_rate: Float).void }
            attr_writer :quantity_to_fiat_conversion_rate

            # Must provide schedule_items.
            sig do
              params(
                schedule_items:
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::OrHash
                  ],
                credit_type_id: String,
                quantity_to_fiat_conversion_rate: Float
              ).returns(T.attached_class)
            end
            def self.new(
              # Provide both unit_price and quantity, except for quantity postpaid commits,
              # which require only date_offset.
              schedule_items:,
              # Defaults to USD (cents) if not passed.
              credit_type_id: nil,
              # Fiat minor units (for example, USD cents) per unused native unit of a
              # quantity-based postpaid commit. When provided, invoice items contain only
              # date_offset.
              quantity_to_fiat_conversion_rate: nil
            )
            end

            sig do
              override.returns(
                {
                  schedule_items:
                    T::Array[
                      MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem
                    ],
                  credit_type_id: String,
                  quantity_to_fiat_conversion_rate: Float
                }
              )
            end
            def to_hash
            end

            class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Date relative to the contract start date.
              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset
                )
              end
              attr_reader :date_offset

              sig do
                params(
                  date_offset:
                    MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::OrHash
                ).void
              end
              attr_writer :date_offset

              # Quantity for the charge. Will be multiplied by unit_price to determine the
              # amount.
              sig { returns(T.nilable(Float)) }
              attr_reader :quantity

              sig { params(quantity: Float).void }
              attr_writer :quantity

              # Unit price for the charge. Will be multiplied by quantity to determine the
              # amount.
              sig { returns(T.nilable(Float)) }
              attr_reader :unit_price

              sig { params(unit_price: Float).void }
              attr_writer :unit_price

              sig do
                params(
                  date_offset:
                    MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::OrHash,
                  quantity: Float,
                  unit_price: Float
                ).returns(T.attached_class)
              end
              def self.new(
                # Date relative to the contract start date.
                date_offset:,
                # Quantity for the charge. Will be multiplied by unit_price to determine the
                # amount.
                quantity: nil,
                # Unit price for the charge. Will be multiplied by quantity to determine the
                # amount.
                unit_price: nil
              )
              end

              sig do
                override.returns(
                  {
                    date_offset:
                      MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset,
                    quantity: Float,
                    unit_price: Float
                  }
                )
              end
              def to_hash
              end

              class DateOffset < MetronomeSDK::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset,
                      MetronomeSDK::Internal::AnyHash
                    )
                  end

                sig do
                  returns(
                    MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit::OrSymbol
                  )
                end
                attr_accessor :unit

                sig { returns(Integer) }
                attr_accessor :value

                # Date relative to the contract start date.
                sig do
                  params(
                    unit:
                      MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit::OrSymbol,
                    value: Integer
                  ).returns(T.attached_class)
                end
                def self.new(unit:, value:)
                end

                sig do
                  override.returns(
                    {
                      unit:
                        MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit::OrSymbol,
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
                        MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DAYS =
                    T.let(
                      :DAYS,
                      MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                    )
                  WEEKS =
                    T.let(
                      :WEEKS,
                      MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                    )
                  MONTHS =
                    T.let(
                      :MONTHS,
                      MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                    )
                  YEARS =
                    T.let(
                      :YEARS,
                      MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        MetronomeSDK::V1::PackageCreateParams::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit::TaggedSymbol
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
                MetronomeSDK::V1::PackageCreateParams::ScheduledChargesOnUsageInvoices
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ALL =
            T.let(
              :ALL,
              MetronomeSDK::V1::PackageCreateParams::ScheduledChargesOnUsageInvoices::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::ScheduledChargesOnUsageInvoices::TaggedSymbol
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
                MetronomeSDK::V1::PackageCreateParams::SpendTracker,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Human-readable identifier, unique per contract.
          sig { returns(String) }
          attr_accessor :alias_

          sig do
            returns(
              T::Array[
                MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier
              ]
            )
          end
          attr_accessor :applicable_spend_specifiers

          sig { returns(String) }
          attr_accessor :credit_type_id

          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::SpendTracker::ResetFrequency::OrSymbol
            )
          end
          attr_accessor :reset_frequency

          sig do
            params(
              alias_: String,
              applicable_spend_specifiers:
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::OrHash
                ],
              credit_type_id: String,
              reset_frequency:
                MetronomeSDK::V1::PackageCreateParams::SpendTracker::ResetFrequency::OrSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier
                  ],
                credit_type_id: String,
                reset_frequency:
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ResetFrequency::OrSymbol
              }
            )
          end
          def to_hash
          end

          class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Source::OrSymbol
                ]
              )
            end
            attr_accessor :sources

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType::OrSymbol
              )
            end
            attr_accessor :spend_type

            # Filter by whether the spend was discounted. Defaults to ANY if omitted.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
                )
              )
            end
            attr_reader :discounted

            sig do
              params(
                discounted:
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
              ).void
            end
            attr_writer :discounted

            sig do
              params(
                sources:
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Source::OrSymbol
                  ],
                spend_type:
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType::OrSymbol,
                discounted:
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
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
                      MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Source::OrSymbol
                    ],
                  spend_type:
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType::OrSymbol,
                  discounted:
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted::OrSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Source
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              THRESHOLD_RECHARGE =
                T.let(
                  :THRESHOLD_RECHARGE,
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
                )
              MANUAL =
                T.let(
                  :MANUAL,
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Source::TaggedSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              COMMIT_PURCHASE =
                T.let(
                  :COMMIT_PURCHASE,
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::SpendType::TaggedSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ANY =
                T.let(
                  :ANY,
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
                )
              DISCOUNTED_ONLY =
                T.let(
                  :DISCOUNTED_ONLY,
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
                )
              UNDISCOUNTED_ONLY =
                T.let(
                  :UNDISCOUNTED_ONLY,
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::SpendTracker::ApplicableSpendSpecifier::Discounted::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ResetFrequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            BILLING_PERIOD =
              T.let(
                :BILLING_PERIOD,
                MetronomeSDK::V1::PackageCreateParams::SpendTracker::ResetFrequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::SpendTracker::ResetFrequency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Subscription < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::Subscription,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::Subscription::CollectionSchedule::OrSymbol
            )
          end
          attr_accessor :collection_schedule

          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::Subscription::Proration
            )
          end
          attr_reader :proration

          sig do
            params(
              proration:
                MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::OrHash
            ).void
          end
          attr_writer :proration

          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate
            )
          end
          attr_reader :subscription_rate

          sig do
            params(
              subscription_rate:
                MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::OrHash
            ).void
          end
          attr_writer :subscription_rate

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig
              )
            )
          end
          attr_reader :billing_cycle_config

          sig do
            params(
              billing_cycle_config:
                MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::OrHash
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

          # Lifetime of the subscription from its start. If not provided, subscription
          # inherits contract end date.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Subscription::Duration
              )
            )
          end
          attr_reader :duration

          sig do
            params(
              duration:
                MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::OrHash
            ).void
          end
          attr_writer :duration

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
                MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig
              )
            )
          end
          attr_reader :payment_gate_config

          sig do
            params(
              payment_gate_config:
                MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::OrHash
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
                MetronomeSDK::V1::PackageCreateParams::Subscription::QuantityManagementMode::OrSymbol
              )
            )
          end
          attr_reader :quantity_management_mode

          sig do
            params(
              quantity_management_mode:
                MetronomeSDK::V1::PackageCreateParams::Subscription::QuantityManagementMode::OrSymbol
            ).void
          end
          attr_writer :quantity_management_mode

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Subscription::SeatConfig
              )
            )
          end
          attr_reader :seat_config

          sig do
            params(
              seat_config:
                MetronomeSDK::V1::PackageCreateParams::Subscription::SeatConfig::OrHash
            ).void
          end
          attr_writer :seat_config

          # Relative date from contract start date corresponding to the inclusive start time
          # for the subscription. If not provided, defaults to contract start date
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset
              )
            )
          end
          attr_reader :starting_at_offset

          sig do
            params(
              starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::OrHash
            ).void
          end
          attr_writer :starting_at_offset

          # Optional human-readable, per-package-unique alias for this subscription
          # template. Lets a contract customization reference the subscription by alias
          # instead of its template id.
          sig { returns(T.nilable(String)) }
          attr_reader :subscription_alias

          sig { params(subscription_alias: String).void }
          attr_writer :subscription_alias

          # A temporary ID used to reference the subscription in recurring commit/credit
          # subscription configs created within the same payload.
          sig { returns(T.nilable(String)) }
          attr_reader :temporary_id

          sig { params(temporary_id: String).void }
          attr_writer :temporary_id

          sig do
            params(
              collection_schedule:
                MetronomeSDK::V1::PackageCreateParams::Subscription::CollectionSchedule::OrSymbol,
              proration:
                MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::OrHash,
              subscription_rate:
                MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::OrHash,
              billing_cycle_config:
                MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::OrHash,
              custom_fields: T::Hash[Symbol, String],
              description: String,
              duration:
                MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::OrHash,
              initial_quantity: Float,
              name: String,
              payment_gate_config:
                MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::OrHash,
              quantity_management_mode:
                MetronomeSDK::V1::PackageCreateParams::Subscription::QuantityManagementMode::OrSymbol,
              seat_config:
                MetronomeSDK::V1::PackageCreateParams::Subscription::SeatConfig::OrHash,
              starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::OrHash,
              subscription_alias: String,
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
            # Lifetime of the subscription from its start. If not provided, subscription
            # inherits contract end date.
            duration: nil,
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
            # Relative date from contract start date corresponding to the inclusive start time
            # for the subscription. If not provided, defaults to contract start date
            starting_at_offset: nil,
            # Optional human-readable, per-package-unique alias for this subscription
            # template. Lets a contract customization reference the subscription by alias
            # instead of its template id.
            subscription_alias: nil,
            # A temporary ID used to reference the subscription in recurring commit/credit
            # subscription configs created within the same payload.
            temporary_id: nil
          )
          end

          sig do
            override.returns(
              {
                collection_schedule:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::CollectionSchedule::OrSymbol,
                proration:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration,
                subscription_rate:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate,
                billing_cycle_config:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig,
                custom_fields: T::Hash[Symbol, String],
                description: String,
                duration:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Duration,
                initial_quantity: Float,
                name: String,
                payment_gate_config:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig,
                quantity_management_mode:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::QuantityManagementMode::OrSymbol,
                seat_config:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SeatConfig,
                starting_at_offset:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset,
                subscription_alias: String,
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::CollectionSchedule
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ADVANCE =
              T.let(
                :ADVANCE,
                MetronomeSDK::V1::PackageCreateParams::Subscription::CollectionSchedule::TaggedSymbol
              )
            ARREARS =
              T.let(
                :ARREARS,
                MetronomeSDK::V1::PackageCreateParams::Subscription::CollectionSchedule::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Subscription::CollectionSchedule::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration,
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::InvoiceBehavior::OrSymbol
                )
              )
            end
            attr_reader :invoice_behavior

            sig do
              params(
                invoice_behavior:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::InvoiceBehavior::OrSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding
                )
              )
            end
            attr_reader :rounding

            sig do
              params(
                rounding:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::OrHash
              ).void
            end
            attr_writer :rounding

            sig do
              params(
                invoice_behavior:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::InvoiceBehavior::OrSymbol,
                is_prorated: T::Boolean,
                rounding:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::OrHash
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::InvoiceBehavior::OrSymbol,
                  is_prorated: T::Boolean,
                  rounding:
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::InvoiceBehavior
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BILL_IMMEDIATELY =
                T.let(
                  :BILL_IMMEDIATELY,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::InvoiceBehavior::TaggedSymbol
                )
              BILL_ON_NEXT_COLLECTION_DATE =
                T.let(
                  :BILL_ON_NEXT_COLLECTION_DATE,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::InvoiceBehavior::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::InvoiceBehavior::TaggedSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              # Number of decimal places to round to. Applied directly to the stored monetary
              # representation. Negative values round to powers of 10 (e.g., -2 rounds to
              # nearest 100 in the stored unit. For USD, this means rounding to the nearest
              # dollar).
              sig { returns(Float) }
              attr_accessor :decimal_places

              sig do
                returns(
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::RoundingMethod::OrSymbol
                )
              end
              attr_accessor :rounding_method

              sig do
                params(
                  decimal_places: Float,
                  rounding_method:
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::RoundingMethod::OrSymbol
                ).returns(T.attached_class)
              end
              def self.new(
                # Number of decimal places to round to. Applied directly to the stored monetary
                # representation. Negative values round to powers of 10 (e.g., -2 rounds to
                # nearest 100 in the stored unit. For USD, this means rounding to the nearest
                # dollar).
                decimal_places:,
                rounding_method:
              )
              end

              sig do
                override.returns(
                  {
                    decimal_places: Float,
                    rounding_method:
                      MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::RoundingMethod::OrSymbol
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
                      MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::RoundingMethod
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                HALF_UP =
                  T.let(
                    :HALF_UP,
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                  )
                FLOOR =
                  T.let(
                    :FLOOR,
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                  )
                CEILING =
                  T.let(
                    :CEILING,
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::V1::PackageCreateParams::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Frequency to bill subscription with. Together with product_id, must match
            # existing rate on the rate card.
            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::OrSymbol
              )
            end
            attr_accessor :billing_frequency

            # Must be subscription type product
            sig { returns(String) }
            attr_accessor :product_id

            sig do
              params(
                billing_frequency:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              MONTHLY =
                T.let(
                  :MONTHLY,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )
              QUARTERLY =
                T.let(
                  :QUARTERLY,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )
              SEMI_ANNUAL =
                T.let(
                  :SEMI_ANNUAL,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )
              ANNUAL =
                T.let(
                  :ANNUAL,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )
              WEEKLY =
                T.let(
                  :WEEKLY,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Controls which date each subscription materialized from this template anchors
            # its billing cycle to. CUSTOM_DATE requires a subscription_anchor_date supplied
            # per contract via package customizations. Defaults to USAGE_STATEMENT_ANCHOR (the
            # contract's usage statement anchor) if omitted.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::OrSymbol
                )
              )
            end
            attr_reader :billing_cycle_anchor

            sig do
              params(
                billing_cycle_anchor:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::OrSymbol
              ).void
            end
            attr_writer :billing_cycle_anchor

            # Controls whether subscriptions consolidate onto usage invoices. Defaults to
            # ON_USAGE_INVOICE if omitted.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::InvoicePlacement::OrSymbol
                )
              )
            end
            attr_reader :invoice_placement

            sig do
              params(
                invoice_placement:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::InvoicePlacement::OrSymbol
              ).void
            end
            attr_writer :invoice_placement

            sig do
              params(
                billing_cycle_anchor:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::OrSymbol,
                invoice_placement:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::InvoicePlacement::OrSymbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Controls which date each subscription materialized from this template anchors
              # its billing cycle to. CUSTOM_DATE requires a subscription_anchor_date supplied
              # per contract via package customizations. Defaults to USAGE_STATEMENT_ANCHOR (the
              # contract's usage statement anchor) if omitted.
              billing_cycle_anchor: nil,
              # Controls whether subscriptions consolidate onto usage invoices. Defaults to
              # ON_USAGE_INVOICE if omitted.
              invoice_placement: nil
            )
            end

            sig do
              override.returns(
                {
                  billing_cycle_anchor:
                    MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::OrSymbol,
                  invoice_placement:
                    MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::InvoicePlacement::OrSymbol
                }
              )
            end
            def to_hash
            end

            # Controls which date each subscription materialized from this template anchors
            # its billing cycle to. CUSTOM_DATE requires a subscription_anchor_date supplied
            # per contract via package customizations. Defaults to USAGE_STATEMENT_ANCHOR (the
            # contract's usage statement anchor) if omitted.
            module BillingCycleAnchor
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SUBSCRIPTION_START =
                T.let(
                  :SUBSCRIPTION_START,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::TaggedSymbol
                )
              FIRST_OF_MONTH =
                T.let(
                  :FIRST_OF_MONTH,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::TaggedSymbol
                )
              CUSTOM_DATE =
                T.let(
                  :CUSTOM_DATE,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::TaggedSymbol
                )
              USAGE_STATEMENT_ANCHOR =
                T.let(
                  :USAGE_STATEMENT_ANCHOR,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::BillingCycleAnchor::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Controls whether subscriptions consolidate onto usage invoices. Defaults to
            # ON_USAGE_INVOICE if omitted.
            module InvoicePlacement
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::InvoicePlacement
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ON_SCHEDULED_INVOICE =
                T.let(
                  :ON_SCHEDULED_INVOICE,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
                )
              ON_USAGE_INVOICE =
                T.let(
                  :ON_USAGE_INVOICE,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Duration < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Duration,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # Lifetime of the subscription from its start. If not provided, subscription
            # inherits contract end date.
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Subscription::Duration::Unit::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            # Gate access to the subscription based on successful collection of payment.
            # Select STRIPE for Metronome to facilitate payment via Stripe.
            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::PaymentGateType::OrSymbol
              )
            end
            attr_accessor :payment_gate_type

            # Stripe tax is only supported for Stripe payment gateway. Select NONE if you do
            # not wish Metronome to calculate tax on your behalf. Leaving this field blank
            # will default to NONE.
            sig do
              returns(
                T.nilable(
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::TaxType::OrSymbol
                )
              )
            end
            attr_reader :tax_type

            sig do
              params(
                tax_type:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::TaxType::OrSymbol
              ).void
            end
            attr_writer :tax_type

            sig do
              params(
                payment_gate_type:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::PaymentGateType::OrSymbol,
                tax_type:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::TaxType::OrSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::PaymentGateType::OrSymbol,
                  tax_type:
                    MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::TaxType::OrSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::PaymentGateType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STRIPE =
                T.let(
                  :STRIPE,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::TaxType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              NONE =
                T.let(
                  :NONE,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
                )
              STRIPE =
                T.let(
                  :STRIPE,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::QuantityManagementMode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SEAT_BASED =
              T.let(
                :SEAT_BASED,
                MetronomeSDK::V1::PackageCreateParams::Subscription::QuantityManagementMode::TaggedSymbol
              )
            QUANTITY_ONLY =
              T.let(
                :QUANTITY_ONLY,
                MetronomeSDK::V1::PackageCreateParams::Subscription::QuantityManagementMode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::Subscription::QuantityManagementMode::TaggedSymbol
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
                  MetronomeSDK::V1::PackageCreateParams::Subscription::SeatConfig,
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

            # The initial amount of unassigned seats on this subscription.
            sig { returns(T.nilable(Float)) }
            attr_reader :initial_unassigned_seats

            sig { params(initial_unassigned_seats: Float).void }
            attr_writer :initial_unassigned_seats

            sig do
              params(
                seat_group_key: String,
                initial_unassigned_seats: Float
              ).returns(T.attached_class)
            end
            def self.new(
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
                { seat_group_key: String, initial_unassigned_seats: Float }
              )
            end
            def to_hash
            end
          end

          class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # Relative date from contract start date corresponding to the inclusive start time
            # for the subscription. If not provided, defaults to contract start date
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::Subscription::StartingAtOffset::Unit::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end
        end

        class UsageStatementSchedule < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig do
            returns(
              MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::OrSymbol
            )
          end
          attr_accessor :frequency

          # If not provided, defaults to the first day of the month.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day::OrSymbol
              )
            )
          end
          attr_reader :day

          sig do
            params(
              day:
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day::OrSymbol
            ).void
          end
          attr_writer :day

          # The offset at which Metronome should start generating usage invoices, relative
          # to the contract start date. If unspecified, contract start date will be used.
          # This is useful to set if you want to import historical invoices via our 'Create
          # Historical Invoices' API rather than having Metronome automatically generate
          # them.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset
              )
            )
          end
          attr_reader :invoice_generation_starting_at_offset

          sig do
            params(
              invoice_generation_starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::OrHash
            ).void
          end
          attr_writer :invoice_generation_starting_at_offset

          sig do
            params(
              frequency:
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::OrSymbol,
              day:
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day::OrSymbol,
              invoice_generation_starting_at_offset:
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            frequency:,
            # If not provided, defaults to the first day of the month.
            day: nil,
            # The offset at which Metronome should start generating usage invoices, relative
            # to the contract start date. If unspecified, contract start date will be used.
            # This is useful to set if you want to import historical invoices via our 'Create
            # Historical Invoices' API rather than having Metronome automatically generate
            # them.
            invoice_generation_starting_at_offset: nil
          )
          end

          sig do
            override.returns(
              {
                frequency:
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::OrSymbol,
                day:
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day::OrSymbol,
                invoice_generation_starting_at_offset:
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset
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
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MONTHLY =
              T.let(
                :MONTHLY,
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::TaggedSymbol
              )
            QUARTERLY =
              T.let(
                :QUARTERLY,
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::TaggedSymbol
              )
            SEMI_ANNUAL =
              T.let(
                :SEMI_ANNUAL,
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::TaggedSymbol
              )
            ANNUAL =
              T.let(
                :ANNUAL,
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::TaggedSymbol
              )
            WEEKLY =
              T.let(
                :WEEKLY,
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Frequency::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # If not provided, defaults to the first day of the month.
          module Day
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FIRST_OF_MONTH =
              T.let(
                :FIRST_OF_MONTH,
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day::TaggedSymbol
              )
            CONTRACT_START =
              T.let(
                :CONTRACT_START,
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day::TaggedSymbol
              )
            CUSTOM_DATE =
              T.let(
                :CUSTOM_DATE,
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::Day::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class InvoiceGenerationStartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit::OrSymbol
              )
            end
            attr_accessor :unit

            sig { returns(Integer) }
            attr_accessor :value

            # The offset at which Metronome should start generating usage invoices, relative
            # to the contract start date. If unspecified, contract start date will be used.
            # This is useful to set if you want to import historical invoices via our 'Create
            # Historical Invoices' API rather than having Metronome automatically generate
            # them.
            sig do
              params(
                unit:
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit::OrSymbol,
                value: Integer
              ).returns(T.attached_class)
            end
            def self.new(unit:, value:)
            end

            sig do
              override.returns(
                {
                  unit:
                    MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit::OrSymbol,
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
                    MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DAYS =
                T.let(
                  :DAYS,
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit::TaggedSymbol
                )
              WEEKS =
                T.let(
                  :WEEKS,
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit::TaggedSymbol
                )
              MONTHS =
                T.let(
                  :MONTHS,
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit::TaggedSymbol
                )
              YEARS =
                T.let(
                  :YEARS,
                  MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::PackageCreateParams::UsageStatementSchedule::InvoiceGenerationStartingAtOffset::Unit::TaggedSymbol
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
  end
end
