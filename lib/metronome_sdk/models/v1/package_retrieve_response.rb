# frozen_string_literal: true

module MetronomeSDK
  module Models
    module V1
      # @see MetronomeSDK::Resources::V1::Packages#retrieve
      class PackageRetrieveResponse < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data]
        required :data, -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data }

        # @!method initialize(data:)
        #   @param data [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data]

        # @see MetronomeSDK::Models::V1::PackageRetrieveResponse#data
        class Data < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute commits
          #
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit>]
          required :commits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit] }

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
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override>]
          required :overrides,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override] }

          # @!attribute scheduled_charges
          #
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge>]
          required :scheduled_charges,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge] }

          # @!attribute usage_statement_schedule
          #
          #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule]
          required :usage_statement_schedule,
                   -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule }

          # @!attribute aliases
          #
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Alias>, nil]
          optional :aliases,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Alias] }

          # @!attribute archived_at
          #
          #   @return [Time, nil]
          optional :archived_at, Time

          # @!attribute billing_provider
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::BillingProvider, nil]
          optional :billing_provider,
                   enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::BillingProvider }

          # @!attribute contract_name
          #   The name to use for contracts created from this package.
          #
          #   @return [String, nil]
          optional :contract_name, String

          # @!attribute credits
          #
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit>, nil]
          optional :credits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit] }

          # @!attribute delivery_method
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::DeliveryMethod, nil]
          optional :delivery_method,
                   enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::DeliveryMethod }

          # @!attribute duration
          #
          #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Duration, nil]
          optional :duration, -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Duration }

          # @!attribute multiplier_override_prioritization
          #   Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
          #   prices automatically. EXPLICIT prioritization requires specifying priorities for
          #   each multiplier; the one with the lowest priority value will be prioritized
          #   first.
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::MultiplierOverridePrioritization, nil]
          optional :multiplier_override_prioritization,
                   enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::MultiplierOverridePrioritization }

          # @!attribute name
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute net_payment_terms_days
          #
          #   @return [Float, nil]
          optional :net_payment_terms_days, Float

          # @!attribute prepaid_balance_threshold_configuration
          #
          #   @return [MetronomeSDK::Models::PrepaidBalanceThresholdConfiguration, nil]
          optional :prepaid_balance_threshold_configuration,
                   -> { MetronomeSDK::PrepaidBalanceThresholdConfiguration }

          # @!attribute rate_card_id
          #
          #   @return [String, nil]
          optional :rate_card_id, String

          # @!attribute recurring_commits
          #
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit>, nil]
          optional :recurring_commits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit] }

          # @!attribute recurring_credits
          #
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit>, nil]
          optional :recurring_credits,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit] }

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
          #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledChargesOnUsageInvoices, nil]
          optional :scheduled_charges_on_usage_invoices,
                   enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledChargesOnUsageInvoices }

          # @!attribute spend_threshold_configuration
          #
          #   @return [MetronomeSDK::Models::SpendThresholdConfiguration, nil]
          optional :spend_threshold_configuration, -> { MetronomeSDK::SpendThresholdConfiguration }

          # @!attribute spend_trackers
          #
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker>, nil]
          optional :spend_trackers,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker] }

          # @!attribute subscriptions
          #
          #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription>, nil]
          optional :subscriptions,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription] }

          # @!attribute uniqueness_key
          #   Prevents the creation of duplicates. If a request to create a record is made
          #   with a previously used uniqueness key, a new record will not be created and the
          #   request will fail with a 409 error.
          #
          #   @return [String, nil]
          optional :uniqueness_key, String

          # @!method initialize(id:, commits:, created_at:, created_by:, overrides:, scheduled_charges:, usage_statement_schedule:, aliases: nil, archived_at: nil, billing_provider: nil, contract_name: nil, credits: nil, delivery_method: nil, duration: nil, multiplier_override_prioritization: nil, name: nil, net_payment_terms_days: nil, prepaid_balance_threshold_configuration: nil, rate_card_id: nil, recurring_commits: nil, recurring_credits: nil, scheduled_charges_on_usage_invoices: nil, spend_threshold_configuration: nil, spend_trackers: nil, subscriptions: nil, uniqueness_key: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data} for more details.
          #
          #   @param id [String]
          #
          #   @param commits [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit>]
          #
          #   @param created_at [Time]
          #
          #   @param created_by [String]
          #
          #   @param overrides [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override>]
          #
          #   @param scheduled_charges [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge>]
          #
          #   @param usage_statement_schedule [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule]
          #
          #   @param aliases [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Alias>]
          #
          #   @param archived_at [Time]
          #
          #   @param billing_provider [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::BillingProvider]
          #
          #   @param contract_name [String] The name to use for contracts created from this package.
          #
          #   @param credits [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit>]
          #
          #   @param delivery_method [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::DeliveryMethod]
          #
          #   @param duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Duration]
          #
          #   @param multiplier_override_prioritization [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::MultiplierOverridePrioritization] Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list price
          #
          #   @param name [String]
          #
          #   @param net_payment_terms_days [Float]
          #
          #   @param prepaid_balance_threshold_configuration [MetronomeSDK::Models::PrepaidBalanceThresholdConfiguration]
          #
          #   @param rate_card_id [String]
          #
          #   @param recurring_commits [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit>]
          #
          #   @param recurring_credits [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit>]
          #
          #   @param scheduled_charges_on_usage_invoices [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledChargesOnUsageInvoices] Determines which scheduled and commit charges to consolidate onto the Contract's
          #
          #   @param spend_threshold_configuration [MetronomeSDK::Models::SpendThresholdConfiguration]
          #
          #   @param spend_trackers [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker>]
          #
          #   @param subscriptions [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription>]
          #
          #   @param uniqueness_key [String] Prevents the creation of duplicates. If a request to create a record is made wit

          class Commit < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute product
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::Product]
            required :product, -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::Product }

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::Type]
            required :type, enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::Type }

            # @!attribute access_schedule
            #   The schedule that the customer will gain access to the credits purposed with
            #   this commit.
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule, nil]
            optional :access_schedule,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule }

            # @!attribute applicable_product_ids
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute applicable_product_tags
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute description
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute invoice_schedule
            #   The schedule that the customer will be invoiced for this commit.
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule, nil]
            optional :invoice_schedule,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule }

            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute priority
            #   If multiple credits or commits are applicable, the one with the lower priority
            #   will apply first.
            #
            #   @return [Float, nil]
            optional :priority, Float

            # @!attribute rate_type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::RateType, nil]
            optional :rate_type,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::RateType }

            # @!attribute rollover_fraction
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

            # @!method initialize(id:, product:, type:, access_schedule: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, invoice_schedule: nil, name: nil, priority: nil, rate_type: nil, rollover_fraction: nil, specifiers: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit} for more
            #   details.
            #
            #   @param id [String]
            #
            #   @param product [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::Product]
            #
            #   @param type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::Type]
            #
            #   @param access_schedule [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule] The schedule that the customer will gain access to the credits purposed with thi
            #
            #   @param applicable_product_ids [Array<String>]
            #
            #   @param applicable_product_tags [Array<String>]
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String]
            #
            #   @param invoice_schedule [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule] The schedule that the customer will be invoiced for this commit.
            #
            #   @param name [String]
            #
            #   @param priority [Float] If multiple credits or commits are applicable, the one with the lower priority w
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::RateType]
            #
            #   @param rollover_fraction [Float]
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit#product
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              PREPAID = :PREPAID
              POSTPAID = :POSTPAID

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit#access_schedule
            class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute credit_type
              #
              #   @return [MetronomeSDK::Models::CreditTypeData]
              required :credit_type, -> { MetronomeSDK::CreditTypeData }

              # @!attribute schedule_items
              #
              #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem>]
              required :schedule_items,
                       -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem] }

              # @!attribute access_type
              #   Indicates how the balance is drawn down. `SPEND` deducts the dollar cost of
              #   usage. `QUANTITY` deducts the number of units used.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::AccessType, nil]
              optional :access_type,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::AccessType }

              # @!method initialize(credit_type:, schedule_items:, access_type: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule}
              #   for more details.
              #
              #   The schedule that the customer will gain access to the credits purposed with
              #   this commit.
              #
              #   @param credit_type [MetronomeSDK::Models::CreditTypeData]
              #
              #   @param schedule_items [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem>]
              #
              #   @param access_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::AccessType] Indicates how the balance is drawn down. `SPEND` deducts the dollar cost of usag

              class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute id
                #
                #   @return [String]
                required :id, String

                # @!attribute amount
                #
                #   @return [Float]
                required :amount, Float

                # @!attribute duration
                #
                #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::Duration]
                required :duration,
                         -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::Duration }

                # @!attribute starting_at_offset
                #
                #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::StartingAtOffset]
                required :starting_at_offset,
                         -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::StartingAtOffset }

                # @!method initialize(id:, amount:, duration:, starting_at_offset:)
                #   @param id [String]
                #   @param amount [Float]
                #   @param duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::Duration]
                #   @param starting_at_offset [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::StartingAtOffset]

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem#duration
                class Duration < MetronomeSDK::Internal::Type::BaseModel
                  # @!attribute unit
                  #
                  #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::Duration::Unit]
                  required :unit,
                           enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::Duration::Unit }

                  # @!attribute value
                  #
                  #   @return [Integer]
                  required :value, Integer

                  # @!method initialize(unit:, value:)
                  #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::Duration::Unit]
                  #   @param value [Integer]

                  # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::Duration#unit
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

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem#starting_at_offset
                class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
                  # @!attribute unit
                  #
                  #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit]
                  required :unit,
                           enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit }

                  # @!attribute value
                  #
                  #   @return [Integer]
                  required :value, Integer

                  # @!method initialize(unit:, value:)
                  #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit]
                  #   @param value [Integer]

                  # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule::ScheduleItem::StartingAtOffset#unit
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
              end

              # Indicates how the balance is drawn down. `SPEND` deducts the dollar cost of
              # usage. `QUANTITY` deducts the number of units used.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::AccessSchedule#access_type
              module AccessType
                extend MetronomeSDK::Internal::Type::Enum

                SPEND = :SPEND
                QUANTITY = :QUANTITY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit#invoice_schedule
            class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute credit_type
              #
              #   @return [MetronomeSDK::Models::CreditTypeData]
              required :credit_type, -> { MetronomeSDK::CreditTypeData }

              # @!attribute do_not_invoice
              #   If true, this schedule will not generate an invoice.
              #
              #   @return [Boolean]
              required :do_not_invoice, MetronomeSDK::Internal::Type::Boolean

              # @!attribute schedule_items
              #
              #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem>]
              required :schedule_items,
                       -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem] }

              # @!attribute quantity_to_fiat_conversion_rate
              #   Fiat minor units (for example, USD cents) charged per unused native unit of a
              #   quantity-based postpaid commit.
              #
              #   @return [Float, nil]
              optional :quantity_to_fiat_conversion_rate, Float

              # @!method initialize(credit_type:, do_not_invoice:, schedule_items:, quantity_to_fiat_conversion_rate: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule}
              #   for more details.
              #
              #   The schedule that the customer will be invoiced for this commit.
              #
              #   @param credit_type [MetronomeSDK::Models::CreditTypeData]
              #
              #   @param do_not_invoice [Boolean] If true, this schedule will not generate an invoice.
              #
              #   @param schedule_items [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem>]
              #
              #   @param quantity_to_fiat_conversion_rate [Float] Fiat minor units (for example, USD cents) charged per unused native unit of a qu

              class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute id
                #
                #   @return [String]
                required :id, String

                # @!attribute date_offset
                #
                #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem::DateOffset]
                required :date_offset,
                         -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem::DateOffset }

                # @!attribute quantity
                #
                #   @return [Float]
                required :quantity, Float

                # @!attribute unit_price
                #
                #   @return [Float]
                required :unit_price, Float

                # @!method initialize(id:, date_offset:, quantity:, unit_price:)
                #   @param id [String]
                #   @param date_offset [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem::DateOffset]
                #   @param quantity [Float]
                #   @param unit_price [Float]

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem#date_offset
                class DateOffset < MetronomeSDK::Internal::Type::BaseModel
                  # @!attribute unit
                  #
                  #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit]
                  required :unit,
                           enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit }

                  # @!attribute value
                  #
                  #   @return [Integer]
                  required :value, Integer

                  # @!method initialize(unit:, value:)
                  #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem::DateOffset::Unit]
                  #   @param value [Integer]

                  # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit::InvoiceSchedule::ScheduleItem::DateOffset#unit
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
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Commit#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class Override < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute override_specifiers
            #
            #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::OverrideSpecifier>]
            required :override_specifiers,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::OverrideSpecifier] }

            # @!attribute starting_at_offset
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::StartingAtOffset]
            required :starting_at_offset,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::StartingAtOffset }

            # @!attribute applicable_product_tags
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute duration
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Duration, nil]
            optional :duration, -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Duration }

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

            # @!attribute override_tiers
            #
            #   @return [Array<MetronomeSDK::Models::OverrideTier>, nil]
            optional :override_tiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::OverrideTier] }

            # @!attribute overwrite_rate
            #
            #   @return [MetronomeSDK::Models::OverwriteRate, nil]
            optional :overwrite_rate, -> { MetronomeSDK::OverwriteRate }

            # @!attribute priority
            #
            #   @return [Float, nil]
            optional :priority, Float

            # @!attribute product
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Product, nil]
            optional :product, -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Product }

            # @!attribute target
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Target, nil]
            optional :target, enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Target }

            # @!attribute type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Type, nil]
            optional :type, enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Type }

            # @!method initialize(id:, override_specifiers:, starting_at_offset:, applicable_product_tags: nil, duration: nil, entitled: nil, is_commit_specific: nil, multiplier: nil, override_tiers: nil, overwrite_rate: nil, priority: nil, product: nil, target: nil, type: nil)
            #   @param id [String]
            #   @param override_specifiers [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::OverrideSpecifier>]
            #   @param starting_at_offset [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::StartingAtOffset]
            #   @param applicable_product_tags [Array<String>]
            #   @param duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Duration]
            #   @param entitled [Boolean]
            #   @param is_commit_specific [Boolean]
            #   @param multiplier [Float]
            #   @param override_tiers [Array<MetronomeSDK::Models::OverrideTier>]
            #   @param overwrite_rate [MetronomeSDK::Models::OverwriteRate]
            #   @param priority [Float]
            #   @param product [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Product]
            #   @param target [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Target]
            #   @param type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Type]

            class OverrideSpecifier < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute any_commit_or_credit_template_ids
              #
              #   @return [Array<String>, nil]
              optional :any_commit_or_credit_template_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!attribute billing_frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::OverrideSpecifier::BillingFrequency, nil]
              optional :billing_frequency,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::OverrideSpecifier::BillingFrequency }

              # @!attribute commit_template_ids
              #
              #   @return [Array<String>, nil]
              optional :commit_template_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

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

              # @!attribute recurring_commit_template_ids
              #
              #   @return [Array<String>, nil]
              optional :recurring_commit_template_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

              # @!method initialize(any_commit_or_credit_template_ids: nil, billing_frequency: nil, commit_template_ids: nil, presentation_group_values: nil, pricing_group_values: nil, product_id: nil, product_tags: nil, recurring_commit_template_ids: nil)
              #   @param any_commit_or_credit_template_ids [Array<String>]
              #   @param billing_frequency [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::OverrideSpecifier::BillingFrequency]
              #   @param commit_template_ids [Array<String>]
              #   @param presentation_group_values [Hash{Symbol=>String, nil}]
              #   @param pricing_group_values [Hash{Symbol=>String}]
              #   @param product_id [String]
              #   @param product_tags [Array<String>]
              #   @param recurring_commit_template_ids [Array<String>]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::OverrideSpecifier#billing_frequency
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override#starting_at_offset
            class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::StartingAtOffset::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::StartingAtOffset::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::StartingAtOffset::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::StartingAtOffset#unit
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override#duration
            class Duration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Duration::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Duration::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Duration::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override::Duration#unit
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override#product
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override#target
            module Target
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Override#type
            module Type
              extend MetronomeSDK::Internal::Type::Enum

              OVERWRITE = :OVERWRITE
              MULTIPLIER = :MULTIPLIER
              TIERED = :TIERED

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class ScheduledCharge < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute product
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Product]
            required :product,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Product }

            # @!attribute schedule
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule]
            required :schedule,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule }

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute description
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(id:, product:, schedule:, custom_fields: nil, description: nil, name: nil)
            #   @param id [String]
            #
            #   @param product [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Product]
            #
            #   @param schedule [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule]
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String]
            #
            #   @param name [String]

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge#product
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge#schedule
            class Schedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute credit_type
              #
              #   @return [MetronomeSDK::Models::CreditTypeData]
              required :credit_type, -> { MetronomeSDK::CreditTypeData }

              # @!attribute schedule_items
              #
              #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem>]
              required :schedule_items,
                       -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem] }

              # @!attribute quantity_to_fiat_conversion_rate
              #   Fiat minor units (for example, USD cents) charged per unused native unit of a
              #   quantity-based postpaid commit.
              #
              #   @return [Float, nil]
              optional :quantity_to_fiat_conversion_rate, Float

              # @!method initialize(credit_type:, schedule_items:, quantity_to_fiat_conversion_rate: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule}
              #   for more details.
              #
              #   @param credit_type [MetronomeSDK::Models::CreditTypeData]
              #
              #   @param schedule_items [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem>]
              #
              #   @param quantity_to_fiat_conversion_rate [Float] Fiat minor units (for example, USD cents) charged per unused native unit of a qu

              class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute id
                #
                #   @return [String]
                required :id, String

                # @!attribute date_offset
                #
                #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem::DateOffset]
                required :date_offset,
                         -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem::DateOffset }

                # @!attribute quantity
                #
                #   @return [Float]
                required :quantity, Float

                # @!attribute unit_price
                #
                #   @return [Float]
                required :unit_price, Float

                # @!method initialize(id:, date_offset:, quantity:, unit_price:)
                #   @param id [String]
                #   @param date_offset [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem::DateOffset]
                #   @param quantity [Float]
                #   @param unit_price [Float]

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem#date_offset
                class DateOffset < MetronomeSDK::Internal::Type::BaseModel
                  # @!attribute unit
                  #
                  #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit]
                  required :unit,
                           enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit }

                  # @!attribute value
                  #
                  #   @return [Integer]
                  required :value, Integer

                  # @!method initialize(unit:, value:)
                  #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem::DateOffset::Unit]
                  #   @param value [Integer]

                  # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::ScheduledCharge::Schedule::ScheduleItem::DateOffset#unit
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
              end
            end
          end

          # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data#usage_statement_schedule
          class UsageStatementSchedule < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute frequency
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule::Frequency]
            required :frequency,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule::Frequency }

            # @!attribute day
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule::Day, nil]
            optional :day,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule::Day }

            # @!method initialize(frequency:, day: nil)
            #   @param frequency [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule::Frequency]
            #   @param day [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule::Day]

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule#frequency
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::UsageStatementSchedule#day
            module Day
              extend MetronomeSDK::Internal::Type::Enum

              FIRST_OF_MONTH = :FIRST_OF_MONTH
              CONTRACT_START = :CONTRACT_START
              CUSTOM_DATE = :CUSTOM_DATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class Alias < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute name
            #
            #   @return [String]
            required :name, String

            # @!attribute ending_before
            #
            #   @return [Time, nil]
            optional :ending_before, Time

            # @!attribute starting_at
            #
            #   @return [Time, nil]
            optional :starting_at, Time

            # @!method initialize(name:, ending_before: nil, starting_at: nil)
            #   @param name [String]
            #   @param ending_before [Time]
            #   @param starting_at [Time]
          end

          # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data#billing_provider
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

          class Credit < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute product
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::Product]
            required :product, -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::Product }

            # @!attribute access_schedule
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule, nil]
            optional :access_schedule,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule }

            # @!attribute applicable_product_ids
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_ids, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute applicable_product_tags
            #
            #   @return [Array<String>, nil]
            optional :applicable_product_tags, MetronomeSDK::Internal::Type::ArrayOf[String]

            # @!attribute custom_fields
            #   Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

            # @!attribute description
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute priority
            #
            #   @return [Float, nil]
            optional :priority, Float

            # @!attribute rate_type
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::RateType, nil]
            optional :rate_type,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::RateType }

            # @!attribute specifiers
            #   List of filters that determine what kind of customer usage draws down a commit
            #   or credit. A customer's usage needs to meet the condition of at least one of the
            #   specifiers to contribute to a commit's or credit's drawdown.
            #
            #   @return [Array<MetronomeSDK::Models::CommitSpecifier>, nil]
            optional :specifiers, -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::CommitSpecifier] }

            # @!method initialize(id:, product:, access_schedule: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, name: nil, priority: nil, rate_type: nil, specifiers: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit} for more
            #   details.
            #
            #   @param id [String]
            #
            #   @param product [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::Product]
            #
            #   @param access_schedule [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule]
            #
            #   @param applicable_product_ids [Array<String>]
            #
            #   @param applicable_product_tags [Array<String>]
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String]
            #
            #   @param name [String]
            #
            #   @param priority [Float]
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::RateType]
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit#product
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit#access_schedule
            class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute credit_type
              #
              #   @return [MetronomeSDK::Models::CreditTypeData]
              required :credit_type, -> { MetronomeSDK::CreditTypeData }

              # @!attribute schedule_items
              #
              #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem>]
              required :schedule_items,
                       -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem] }

              # @!attribute access_type
              #   Indicates how the balance is drawn down. `SPEND` deducts the dollar cost of
              #   usage. `QUANTITY` deducts the number of units used.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::AccessType, nil]
              optional :access_type,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::AccessType }

              # @!method initialize(credit_type:, schedule_items:, access_type: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule}
              #   for more details.
              #
              #   @param credit_type [MetronomeSDK::Models::CreditTypeData]
              #
              #   @param schedule_items [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem>]
              #
              #   @param access_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::AccessType] Indicates how the balance is drawn down. `SPEND` deducts the dollar cost of usag

              class ScheduleItem < MetronomeSDK::Internal::Type::BaseModel
                # @!attribute id
                #
                #   @return [String]
                required :id, String

                # @!attribute amount
                #
                #   @return [Float]
                required :amount, Float

                # @!attribute duration
                #
                #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::Duration]
                required :duration,
                         -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::Duration }

                # @!attribute starting_at_offset
                #
                #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::StartingAtOffset]
                required :starting_at_offset,
                         -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::StartingAtOffset }

                # @!method initialize(id:, amount:, duration:, starting_at_offset:)
                #   @param id [String]
                #   @param amount [Float]
                #   @param duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::Duration]
                #   @param starting_at_offset [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::StartingAtOffset]

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem#duration
                class Duration < MetronomeSDK::Internal::Type::BaseModel
                  # @!attribute unit
                  #
                  #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::Duration::Unit]
                  required :unit,
                           enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::Duration::Unit }

                  # @!attribute value
                  #
                  #   @return [Integer]
                  required :value, Integer

                  # @!method initialize(unit:, value:)
                  #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::Duration::Unit]
                  #   @param value [Integer]

                  # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::Duration#unit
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

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem#starting_at_offset
                class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
                  # @!attribute unit
                  #
                  #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit]
                  required :unit,
                           enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit }

                  # @!attribute value
                  #
                  #   @return [Integer]
                  required :value, Integer

                  # @!method initialize(unit:, value:)
                  #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::StartingAtOffset::Unit]
                  #   @param value [Integer]

                  # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule::ScheduleItem::StartingAtOffset#unit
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
              end

              # Indicates how the balance is drawn down. `SPEND` deducts the dollar cost of
              # usage. `QUANTITY` deducts the number of units used.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit::AccessSchedule#access_type
              module AccessType
                extend MetronomeSDK::Internal::Type::Enum

                SPEND = :SPEND
                QUANTITY = :QUANTITY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Credit#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data#delivery_method
          module DeliveryMethod
            extend MetronomeSDK::Internal::Type::Enum

            DIRECT_TO_BILLING_PROVIDER = :direct_to_billing_provider
            AWS_SQS = :aws_sqs
            AWS_SNS = :aws_sns

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data#duration
          class Duration < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute unit
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Duration::Unit]
            required :unit, enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Duration::Unit }

            # @!attribute value
            #
            #   @return [Integer]
            required :value, Integer

            # @!method initialize(unit:, value:)
            #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Duration::Unit]
            #   @param value [Integer]

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Duration#unit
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

          # Defaults to LOWEST_MULTIPLIER, which applies the greatest discount to list
          # prices automatically. EXPLICIT prioritization requires specifying priorities for
          # each multiplier; the one with the lowest priority value will be prioritized
          # first.
          #
          # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data#multiplier_override_prioritization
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
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AccessAmount]
            required :access_amount,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AccessAmount }

            # @!attribute commit_duration
            #   The amount of time each of the created commits will be valid for
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::CommitDuration]
            required :commit_duration,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::CommitDuration }

            # @!attribute priority
            #
            #   @return [Float]
            required :priority, Float

            # @!attribute product
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Product]
            required :product,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Product }

            # @!attribute rate_type
            #   Whether the created commits will use the commit rate or list rate
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::RateType]
            required :rate_type,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::RateType }

            # @!attribute starting_at_offset
            #   Offset relative to the contract start date that determines the start time for
            #   the first commit
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::StartingAtOffset]
            required :starting_at_offset,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::StartingAtOffset }

            # @!attribute anchor_date
            #   Recurring cycle anchor for recurring commits or credits created from this
            #   template. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement anchor.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AnchorDate, nil]
            optional :anchor_date,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AnchorDate }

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
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute duration
            #   Offset relative to the recurring credit start that determines when the contract
            #   will stop creating recurring commits. optional
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Duration, nil]
            optional :duration,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Duration }

            # @!attribute invoice_amount
            #   The amount the customer should be billed for the commit.
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::InvoiceAmount, nil]
            optional :invoice_amount,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::InvoiceAmount }

            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute proration
            #   Determines whether the first and last commit will be prorated. If not provided,
            #   the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Proration, nil]
            optional :proration,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Proration }

            # @!attribute proration_rounding
            #   Rounding configuration for prorated recurring commit amounts.
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding, nil]
            optional :proration_rounding,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding },
                     nil?: true

            # @!attribute recurrence_frequency
            #   The frequency at which the recurring commits will be created. If not provided: -
            #   The commits will be created on the usage invoice frequency. If provided: - The
            #   period defined in the duration will correspond to this frequency. - Commits will
            #   be created aligned with the recurring commit's starting_at rather than the usage
            #   invoice dates. - Daily recurring commits have a limit of one per contract, and
            #   are unable to be created with seat-based subscriptions
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::RecurrenceFrequency, nil]
            optional :recurrence_frequency,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::RecurrenceFrequency }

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
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig, nil]
            optional :subscription_config,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig }

            # @!method initialize(id:, access_amount:, commit_duration:, priority:, product:, rate_type:, starting_at_offset:, anchor_date: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, duration: nil, invoice_amount: nil, name: nil, proration: nil, proration_rounding: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit} for
            #   more details.
            #
            #   @param id [String]
            #
            #   @param access_amount [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AccessAmount] The amount of commit to grant.
            #
            #   @param commit_duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::CommitDuration] The amount of time each of the created commits will be valid for
            #
            #   @param priority [Float]
            #
            #   @param product [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Product]
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::RateType] Whether the created commits will use the commit rate or list rate
            #
            #   @param starting_at_offset [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::StartingAtOffset] Offset relative to the contract start date that determines the start time for th
            #
            #   @param anchor_date [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AnchorDate] Recurring cycle anchor for recurring commits or credits created from this templa
            #
            #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
            #
            #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String]
            #
            #   @param duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Duration] Offset relative to the recurring credit start that determines when the contract
            #
            #   @param invoice_amount [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::InvoiceAmount] The amount the customer should be billed for the commit.
            #
            #   @param name [String]
            #
            #   @param proration [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Proration] Determines whether the first and last commit will be prorated. If not provided,
            #
            #   @param proration_rounding [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding, nil] Rounding configuration for prorated recurring commit amounts.
            #
            #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
            #
            #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
            #
            #   @param subscription_config [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig] Attach a subscription to the recurring commit/credit.

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#access_amount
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
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AccessAmount::AccessType, nil]
              optional :access_type,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AccessAmount::AccessType }

              # @!attribute quantity
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!method initialize(credit_type_id:, unit_price:, access_type: nil, quantity: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AccessAmount}
              #   for more details.
              #
              #   The amount of commit to grant.
              #
              #   @param credit_type_id [String] This ID identifies the credit type for the access amount. Quantity-based recurri
              #
              #   @param unit_price [Float]
              #
              #   @param access_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
              #
              #   @param quantity [Float]

              # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
              # dollar cost of usage. `QUANTITY` deducts the number of units used.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::AccessAmount#access_type
              module AccessType
                extend MetronomeSDK::Internal::Type::Enum

                SPEND = :SPEND
                QUANTITY = :QUANTITY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#commit_duration
            class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute value
              #
              #   @return [Float]
              required :value, Float

              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::CommitDuration::Unit, nil]
              optional :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::CommitDuration::Unit }

              # @!method initialize(value:, unit: nil)
              #   The amount of time each of the created commits will be valid for
              #
              #   @param value [Float]
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::CommitDuration::Unit]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::CommitDuration#unit
              module Unit
                extend MetronomeSDK::Internal::Type::Enum

                PERIODS = :PERIODS

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#product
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
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#starting_at_offset
            class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::StartingAtOffset::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::StartingAtOffset::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   Offset relative to the contract start date that determines the start time for
              #   the first commit
              #
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::StartingAtOffset::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::StartingAtOffset#unit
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

            # Recurring cycle anchor for recurring commits or credits created from this
            # template. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement anchor.
            #
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#anchor_date
            module AnchorDate
              extend MetronomeSDK::Internal::Type::Enum

              SUBSCRIPTION_START = :SUBSCRIPTION_START
              FIRST_OF_MONTH = :FIRST_OF_MONTH
              USAGE_STATEMENT_ANCHOR = :USAGE_STATEMENT_ANCHOR
              CUSTOM_DATE = :CUSTOM_DATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#duration
            class Duration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Duration::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Duration::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   Offset relative to the recurring credit start that determines when the contract
              #   will stop creating recurring commits. optional
              #
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Duration::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::Duration#unit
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#invoice_amount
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
              #   The amount the customer should be billed for the commit.
              #
              #   @param credit_type_id [String]
              #   @param quantity [Float]
              #   @param unit_price [Float]
            end

            # Determines whether the first and last commit will be prorated. If not provided,
            # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            #
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#proration
            module Proration
              extend MetronomeSDK::Internal::Type::Enum

              NONE = :NONE
              FIRST = :FIRST
              LAST = :LAST
              FIRST_AND_LAST = :FIRST_AND_LAST

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#proration_rounding
            class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute access
              #
              #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Access, nil]
              optional :access,
                       -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Access }

              # @!attribute invoice
              #
              #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Invoice, nil]
              optional :invoice,
                       -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Invoice }

              # @!method initialize(access: nil, invoice: nil)
              #   Rounding configuration for prorated recurring commit amounts.
              #
              #   @param access [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Access]
              #   @param invoice [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Invoice]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding#access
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
                #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Access::RoundingMethod]
                required :rounding_method,
                         enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Access::RoundingMethod }

                # @!method initialize(decimal_places:, rounding_method:)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Access}
                #   for more details.
                #
                #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
                #
                #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Access::RoundingMethod]

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Access#rounding_method
                module RoundingMethod
                  extend MetronomeSDK::Internal::Type::Enum

                  HALF_UP = :HALF_UP
                  FLOOR = :FLOOR
                  CEILING = :CEILING

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding#invoice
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
                #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Invoice::RoundingMethod]
                required :rounding_method,
                         enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Invoice::RoundingMethod }

                # @!method initialize(decimal_places:, rounding_method:)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Invoice}
                #   for more details.
                #
                #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
                #
                #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Invoice::RoundingMethod]

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::ProrationRounding::Invoice#rounding_method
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
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#recurrence_frequency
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit#subscription_config
            class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute allocation
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::Allocation]
              required :allocation,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::Allocation }

              # @!attribute apply_seat_increase_config
              #
              #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig]
              required :apply_seat_increase_config,
                       -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig }

              # @!attribute subscription_template_id
              #
              #   @return [String]
              required :subscription_template_id, String

              # @!attribute access_policy
              #   Controls when a customer can access recurring commit or credit child balances
              #   when the subscription is payment-gated. `BILLING_PERIOD_PAID` releases each
              #   balance after payment for its billing period. `INITIAL_BILLING_PERIOD_PAID_ONLY`
              #   releases all balances after the first payment.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::AccessPolicy, nil]
              optional :access_policy,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::AccessPolicy }

              # @!method initialize(allocation:, apply_seat_increase_config:, subscription_template_id:, access_policy: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig}
              #   for more details.
              #
              #   Attach a subscription to the recurring commit/credit.
              #
              #   @param allocation [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::Allocation]
              #
              #   @param apply_seat_increase_config [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::ApplySeatIncreaseConfig]
              #
              #   @param subscription_template_id [String]
              #
              #   @param access_policy [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig#allocation
              module Allocation
                extend MetronomeSDK::Internal::Type::Enum

                INDIVIDUAL = :INDIVIDUAL
                POOLED = :POOLED

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig#apply_seat_increase_config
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
              # when the subscription is payment-gated. `BILLING_PERIOD_PAID` releases each
              # balance after payment for its billing period. `INITIAL_BILLING_PERIOD_PAID_ONLY`
              # releases all balances after the first payment.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCommit::SubscriptionConfig#access_policy
              module AccessPolicy
                extend MetronomeSDK::Internal::Type::Enum

                BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
                INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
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
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AccessAmount]
            required :access_amount,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AccessAmount }

            # @!attribute commit_duration
            #   The amount of time each of the created commits will be valid for
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::CommitDuration]
            required :commit_duration,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::CommitDuration }

            # @!attribute priority
            #
            #   @return [Float]
            required :priority, Float

            # @!attribute product
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Product]
            required :product,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Product }

            # @!attribute rate_type
            #   Whether the created commits will use the commit rate or list rate
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::RateType]
            required :rate_type,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::RateType }

            # @!attribute starting_at_offset
            #   Offset relative to the contract start date that determines the start time for
            #   the first commit
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::StartingAtOffset]
            required :starting_at_offset,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::StartingAtOffset }

            # @!attribute anchor_date
            #   Recurring cycle anchor for recurring commits or credits created from this
            #   template. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement anchor.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AnchorDate, nil]
            optional :anchor_date,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AnchorDate }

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
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute duration
            #   Offset relative to the recurring credit start that determines when the contract
            #   will stop creating recurring commits. optional
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Duration, nil]
            optional :duration,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Duration }

            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute proration
            #   Determines whether the first and last commit will be prorated. If not provided,
            #   the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Proration, nil]
            optional :proration,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Proration }

            # @!attribute proration_rounding
            #   Rounding configuration for prorated recurring credit amounts.
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding, nil]
            optional :proration_rounding,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding },
                     nil?: true

            # @!attribute recurrence_frequency
            #   The frequency at which the recurring commits will be created. If not provided: -
            #   The commits will be created on the usage invoice frequency. If provided: - The
            #   period defined in the duration will correspond to this frequency. - Commits will
            #   be created aligned with the recurring commit's starting_at rather than the usage
            #   invoice dates. - Daily recurring commits have a limit of one per contract, and
            #   are unable to be created with seat-based subscriptions
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::RecurrenceFrequency, nil]
            optional :recurrence_frequency,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::RecurrenceFrequency }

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
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig, nil]
            optional :subscription_config,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig }

            # @!method initialize(id:, access_amount:, commit_duration:, priority:, product:, rate_type:, starting_at_offset:, anchor_date: nil, applicable_product_ids: nil, applicable_product_tags: nil, custom_fields: nil, description: nil, duration: nil, name: nil, proration: nil, proration_rounding: nil, recurrence_frequency: nil, rollover_fraction: nil, specifiers: nil, subscription_config: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit} for
            #   more details.
            #
            #   @param id [String]
            #
            #   @param access_amount [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AccessAmount] The amount of commit to grant.
            #
            #   @param commit_duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::CommitDuration] The amount of time each of the created commits will be valid for
            #
            #   @param priority [Float]
            #
            #   @param product [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Product]
            #
            #   @param rate_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::RateType] Whether the created commits will use the commit rate or list rate
            #
            #   @param starting_at_offset [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::StartingAtOffset] Offset relative to the contract start date that determines the start time for th
            #
            #   @param anchor_date [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AnchorDate] Recurring cycle anchor for recurring commits or credits created from this templa
            #
            #   @param applicable_product_ids [Array<String>] Will be passed down to the individual commits
            #
            #   @param applicable_product_tags [Array<String>] Will be passed down to the individual commits
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String]
            #
            #   @param duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Duration] Offset relative to the recurring credit start that determines when the contract
            #
            #   @param name [String]
            #
            #   @param proration [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Proration] Determines whether the first and last commit will be prorated. If not provided,
            #
            #   @param proration_rounding [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding, nil] Rounding configuration for prorated recurring credit amounts.
            #
            #   @param recurrence_frequency [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::RecurrenceFrequency] The frequency at which the recurring commits will be created. If not provided: -
            #
            #   @param rollover_fraction [Float] Will be passed down to the individual commits. This controls how much of an indi
            #
            #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
            #
            #   @param subscription_config [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig] Attach a subscription to the recurring commit/credit.

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#access_amount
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
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AccessAmount::AccessType, nil]
              optional :access_type,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AccessAmount::AccessType }

              # @!attribute quantity
              #
              #   @return [Float, nil]
              optional :quantity, Float

              # @!method initialize(credit_type_id:, unit_price:, access_type: nil, quantity: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AccessAmount}
              #   for more details.
              #
              #   The amount of commit to grant.
              #
              #   @param credit_type_id [String] This ID identifies the credit type for the access amount. Quantity-based recurri
              #
              #   @param unit_price [Float]
              #
              #   @param access_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AccessAmount::AccessType] Indicates how the balance of child commits is drawn down. `SPEND` deducts the do
              #
              #   @param quantity [Float]

              # Indicates how the balance of child commits is drawn down. `SPEND` deducts the
              # dollar cost of usage. `QUANTITY` deducts the number of units used.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::AccessAmount#access_type
              module AccessType
                extend MetronomeSDK::Internal::Type::Enum

                SPEND = :SPEND
                QUANTITY = :QUANTITY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#commit_duration
            class CommitDuration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute value
              #
              #   @return [Float]
              required :value, Float

              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::CommitDuration::Unit, nil]
              optional :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::CommitDuration::Unit }

              # @!method initialize(value:, unit: nil)
              #   The amount of time each of the created commits will be valid for
              #
              #   @param value [Float]
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::CommitDuration::Unit]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::CommitDuration#unit
              module Unit
                extend MetronomeSDK::Internal::Type::Enum

                PERIODS = :PERIODS

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#product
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
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#rate_type
            module RateType
              extend MetronomeSDK::Internal::Type::Enum

              COMMIT_RATE = :COMMIT_RATE
              LIST_RATE = :LIST_RATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#starting_at_offset
            class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::StartingAtOffset::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::StartingAtOffset::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   Offset relative to the contract start date that determines the start time for
              #   the first commit
              #
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::StartingAtOffset::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::StartingAtOffset#unit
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

            # Recurring cycle anchor for recurring commits or credits created from this
            # template. `USAGE_STATEMENT_ANCHOR` tracks the contract's usage statement anchor.
            #
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#anchor_date
            module AnchorDate
              extend MetronomeSDK::Internal::Type::Enum

              SUBSCRIPTION_START = :SUBSCRIPTION_START
              FIRST_OF_MONTH = :FIRST_OF_MONTH
              USAGE_STATEMENT_ANCHOR = :USAGE_STATEMENT_ANCHOR
              CUSTOM_DATE = :CUSTOM_DATE

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#duration
            class Duration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Duration::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Duration::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   Offset relative to the recurring credit start that determines when the contract
              #   will stop creating recurring commits. optional
              #
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Duration::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::Duration#unit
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

            # Determines whether the first and last commit will be prorated. If not provided,
            # the default is FIRST_AND_LAST (i.e. prorate both the first and last commits).
            #
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#proration
            module Proration
              extend MetronomeSDK::Internal::Type::Enum

              NONE = :NONE
              FIRST = :FIRST
              LAST = :LAST
              FIRST_AND_LAST = :FIRST_AND_LAST

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#proration_rounding
            class ProrationRounding < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute access
              #
              #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding::Access, nil]
              optional :access,
                       -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding::Access }

              # @!method initialize(access: nil)
              #   Rounding configuration for prorated recurring credit amounts.
              #
              #   @param access [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding::Access]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding#access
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
                #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding::Access::RoundingMethod]
                required :rounding_method,
                         enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding::Access::RoundingMethod }

                # @!method initialize(decimal_places:, rounding_method:)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding::Access}
                #   for more details.
                #
                #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
                #
                #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding::Access::RoundingMethod]

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::ProrationRounding::Access#rounding_method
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
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#recurrence_frequency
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit#subscription_config
            class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute allocation
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::Allocation]
              required :allocation,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::Allocation }

              # @!attribute apply_seat_increase_config
              #
              #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig]
              required :apply_seat_increase_config,
                       -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig }

              # @!attribute subscription_template_id
              #
              #   @return [String]
              required :subscription_template_id, String

              # @!attribute access_policy
              #   Controls when a customer can access recurring commit or credit child balances
              #   when the subscription is payment-gated. `BILLING_PERIOD_PAID` releases each
              #   balance after payment for its billing period. `INITIAL_BILLING_PERIOD_PAID_ONLY`
              #   releases all balances after the first payment.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::AccessPolicy, nil]
              optional :access_policy,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::AccessPolicy }

              # @!method initialize(allocation:, apply_seat_increase_config:, subscription_template_id:, access_policy: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig}
              #   for more details.
              #
              #   Attach a subscription to the recurring commit/credit.
              #
              #   @param allocation [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::Allocation]
              #
              #   @param apply_seat_increase_config [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::ApplySeatIncreaseConfig]
              #
              #   @param subscription_template_id [String]
              #
              #   @param access_policy [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig#allocation
              module Allocation
                extend MetronomeSDK::Internal::Type::Enum

                INDIVIDUAL = :INDIVIDUAL
                POOLED = :POOLED

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig#apply_seat_increase_config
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
              # when the subscription is payment-gated. `BILLING_PERIOD_PAID` releases each
              # balance after payment for its billing period. `INITIAL_BILLING_PERIOD_PAID_ONLY`
              # releases all balances after the first payment.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::RecurringCredit::SubscriptionConfig#access_policy
              module AccessPolicy
                extend MetronomeSDK::Internal::Type::Enum

                BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
                INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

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
          # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data#scheduled_charges_on_usage_invoices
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
            #   @return [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier>]
            required :applicable_spend_specifiers,
                     -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier] }

            # @!attribute credit_type_id
            #
            #   @return [String]
            required :credit_type_id, String

            # @!attribute reset_frequency
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ResetFrequency]
            required :reset_frequency,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ResetFrequency }

            # @!method initialize(alias_:, applicable_spend_specifiers:, credit_type_id:, reset_frequency:)
            #   @param alias_ [String] Human-readable identifier, unique per contract.
            #
            #   @param applicable_spend_specifiers [Array<MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier>]
            #
            #   @param credit_type_id [String]
            #
            #   @param reset_frequency [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ResetFrequency]

            class ApplicableSpendSpecifier < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute sources
              #
              #   @return [Array<Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::Source>]
              required :sources,
                       -> do
                         MetronomeSDK::Internal::Type::ArrayOf[
                           enum: MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::Source
                         ]
                       end

              # @!attribute spend_type
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::SpendType]
              required :spend_type,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::SpendType }

              # @!attribute discounted
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::Discounted, nil]
              optional :discounted,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::Discounted }

              # @!method initialize(sources:, spend_type:, discounted: nil)
              #   @param sources [Array<Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::Source>]
              #   @param spend_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::SpendType]
              #   @param discounted [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier::Discounted]

              module Source
                extend MetronomeSDK::Internal::Type::Enum

                THRESHOLD_RECHARGE = :THRESHOLD_RECHARGE
                MANUAL = :MANUAL

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier#spend_type
              module SpendType
                extend MetronomeSDK::Internal::Type::Enum

                COMMIT_PURCHASE = :COMMIT_PURCHASE

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker::ApplicableSpendSpecifier#discounted
              module Discounted
                extend MetronomeSDK::Internal::Type::Enum

                ANY = :ANY
                DISCOUNTED_ONLY = :DISCOUNTED_ONLY
                UNDISCOUNTED_ONLY = :UNDISCOUNTED_ONLY

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::SpendTracker#reset_frequency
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
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::CollectionSchedule]
            required :collection_schedule,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::CollectionSchedule }

            # @!attribute proration
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration]
            required :proration,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration }

            # @!attribute subscription_rate
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate]
            required :subscription_rate,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate }

            # @!attribute id
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute billing_cycle_config
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig, nil]
            optional :billing_cycle_config,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig }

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

            # @!attribute duration
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Duration, nil]
            optional :duration, -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Duration }

            # @!attribute fiat_credit_type_id
            #
            #   @return [String, nil]
            optional :fiat_credit_type_id, String

            # @!attribute initial_quantity
            #
            #   @return [Float, nil]
            optional :initial_quantity, Float

            # @!attribute name
            #
            #   @return [String, nil]
            optional :name, String

            # @!attribute payment_gate_config
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig, nil]
            optional :payment_gate_config,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig }

            # @!attribute quantity_management_mode
            #   Determines how the subscription's quantity is controlled. Defaults to
            #   QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
            #   directly on the subscription. `initial_quantity` must be provided with this
            #   option. Compatible with recurring commits/credits that use POOLED allocation.
            #   **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
            #   user_123) to increment and decrement a subscription quantity, rather than
            #   directly providing the quantity. You must use a SEAT_BASED subscription to use a
            #   linked recurring credit with an allocation per seat. `seat_config` must be
            #   provided with this option.
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::QuantityManagementMode, nil]
            optional :quantity_management_mode,
                     enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::QuantityManagementMode }

            # @!attribute seat_config
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SeatConfig, nil]
            optional :seat_config,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SeatConfig }

            # @!attribute starting_at_offset
            #
            #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::StartingAtOffset, nil]
            optional :starting_at_offset,
                     -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::StartingAtOffset }

            # @!attribute subscription_alias
            #   Human-readable, per-package-unique alias for this subscription template, if one
            #   was set at package creation. Can be used to reference the subscription in
            #   contract customizations.
            #
            #   @return [String, nil]
            optional :subscription_alias, String

            # @!method initialize(collection_schedule:, proration:, subscription_rate:, id: nil, billing_cycle_config: nil, custom_credit_type_id: nil, custom_fields: nil, description: nil, duration: nil, fiat_credit_type_id: nil, initial_quantity: nil, name: nil, payment_gate_config: nil, quantity_management_mode: nil, seat_config: nil, starting_at_offset: nil, subscription_alias: nil)
            #   Some parameter documentations has been truncated, see
            #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription} for more
            #   details.
            #
            #   @param collection_schedule [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::CollectionSchedule]
            #
            #   @param proration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration]
            #
            #   @param subscription_rate [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate]
            #
            #   @param id [String]
            #
            #   @param billing_cycle_config [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig]
            #
            #   @param custom_credit_type_id [String] If provided, the subscription's price will be in terms of this custom pricing un
            #
            #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
            #
            #   @param description [String]
            #
            #   @param duration [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Duration]
            #
            #   @param fiat_credit_type_id [String]
            #
            #   @param initial_quantity [Float]
            #
            #   @param name [String]
            #
            #   @param payment_gate_config [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig]
            #
            #   @param quantity_management_mode [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::QuantityManagementMode] Determines how the subscription's quantity is controlled. Defaults to QUANTITY_O
            #
            #   @param seat_config [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SeatConfig]
            #
            #   @param starting_at_offset [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::StartingAtOffset]
            #
            #   @param subscription_alias [String] Human-readable, per-package-unique alias for this subscription template, if one

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#collection_schedule
            module CollectionSchedule
              extend MetronomeSDK::Internal::Type::Enum

              ADVANCE = :ADVANCE
              ARREARS = :ARREARS

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#proration
            class Proration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute invoice_behavior
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::InvoiceBehavior]
              required :invoice_behavior,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::InvoiceBehavior }

              # @!attribute is_prorated
              #
              #   @return [Boolean]
              required :is_prorated, MetronomeSDK::Internal::Type::Boolean

              # @!attribute rounding
              #
              #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::Rounding, nil]
              optional :rounding,
                       -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::Rounding }

              # @!method initialize(invoice_behavior:, is_prorated:, rounding: nil)
              #   @param invoice_behavior [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::InvoiceBehavior]
              #   @param is_prorated [Boolean]
              #   @param rounding [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::Rounding]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration#invoice_behavior
              module InvoiceBehavior
                extend MetronomeSDK::Internal::Type::Enum

                BILL_IMMEDIATELY = :BILL_IMMEDIATELY
                BILL_ON_NEXT_COLLECTION_DATE = :BILL_ON_NEXT_COLLECTION_DATE

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration#rounding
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
                #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::Rounding::RoundingMethod]
                required :rounding_method,
                         enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::Rounding::RoundingMethod }

                # @!method initialize(decimal_places:, rounding_method:)
                #   Some parameter documentations has been truncated, see
                #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::Rounding}
                #   for more details.
                #
                #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
                #
                #   @param rounding_method [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::Rounding::RoundingMethod]

                # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Proration::Rounding#rounding_method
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#subscription_rate
            class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute billing_frequency
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate::BillingFrequency]
              required :billing_frequency,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate::BillingFrequency }

              # @!attribute product
              #
              #   @return [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate::Product]
              required :product,
                       -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate::Product }

              # @!method initialize(billing_frequency:, product:)
              #   @param billing_frequency [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate::BillingFrequency]
              #   @param product [MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate::Product]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate#billing_frequency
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

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SubscriptionRate#product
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#billing_cycle_config
            class BillingCycleConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute billing_cycle_anchor
              #   Which date each subscription materialized from this template anchors its billing
              #   cycle to. USAGE_STATEMENT_ANCHOR (the default) tracks the contract's usage
              #   statement anchor.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig::BillingCycleAnchor, nil]
              optional :billing_cycle_anchor,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig::BillingCycleAnchor }

              # @!attribute invoice_placement
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig::InvoicePlacement, nil]
              optional :invoice_placement,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig::InvoicePlacement }

              # @!method initialize(billing_cycle_anchor: nil, invoice_placement: nil)
              #   Some parameter documentations has been truncated, see
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig}
              #   for more details.
              #
              #   @param billing_cycle_anchor [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig::BillingCycleAnchor] Which date each subscription materialized from this template anchors its billing
              #
              #   @param invoice_placement [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig::InvoicePlacement]

              # Which date each subscription materialized from this template anchors its billing
              # cycle to. USAGE_STATEMENT_ANCHOR (the default) tracks the contract's usage
              # statement anchor.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig#billing_cycle_anchor
              module BillingCycleAnchor
                extend MetronomeSDK::Internal::Type::Enum

                SUBSCRIPTION_START = :SUBSCRIPTION_START
                FIRST_OF_MONTH = :FIRST_OF_MONTH
                CUSTOM_DATE = :CUSTOM_DATE
                USAGE_STATEMENT_ANCHOR = :USAGE_STATEMENT_ANCHOR

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::BillingCycleConfig#invoice_placement
              module InvoicePlacement
                extend MetronomeSDK::Internal::Type::Enum

                ON_SCHEDULED_INVOICE = :ON_SCHEDULED_INVOICE
                ON_USAGE_INVOICE = :ON_USAGE_INVOICE

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#duration
            class Duration < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Duration::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Duration::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Duration::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::Duration#unit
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

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#payment_gate_config
            class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute payment_gate_type
              #   Successful Stripe payment gates access to the subscription.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig::PaymentGateType]
              required :payment_gate_type,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig::PaymentGateType }

              # @!attribute tax_type
              #   Determines whether Stripe calculates tax for the payment-gated subscription.
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig::TaxType, nil]
              optional :tax_type,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig::TaxType }

              # @!method initialize(payment_gate_type:, tax_type: nil)
              #   @param payment_gate_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig::PaymentGateType] Successful Stripe payment gates access to the subscription.
              #
              #   @param tax_type [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig::TaxType] Determines whether Stripe calculates tax for the payment-gated subscription.

              # Successful Stripe payment gates access to the subscription.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig#payment_gate_type
              module PaymentGateType
                extend MetronomeSDK::Internal::Type::Enum

                STRIPE = :STRIPE

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Determines whether Stripe calculates tax for the payment-gated subscription.
              #
              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::PaymentGateConfig#tax_type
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
            # directly providing the quantity. You must use a SEAT_BASED subscription to use a
            # linked recurring credit with an allocation per seat. `seat_config` must be
            # provided with this option.
            #
            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#quantity_management_mode
            module QuantityManagementMode
              extend MetronomeSDK::Internal::Type::Enum

              SEAT_BASED = :SEAT_BASED
              QUANTITY_ONLY = :QUANTITY_ONLY

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#seat_config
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
              #   {MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::SeatConfig}
              #   for more details.
              #
              #   @param seat_group_key [String] The property name, sent on usage events, that identifies the seat ID associated
            end

            # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription#starting_at_offset
            class StartingAtOffset < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute unit
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::StartingAtOffset::Unit]
              required :unit,
                       enum: -> { MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::StartingAtOffset::Unit }

              # @!attribute value
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(unit:, value:)
              #   @param unit [Symbol, MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::StartingAtOffset::Unit]
              #   @param value [Integer]

              # @see MetronomeSDK::Models::V1::PackageRetrieveResponse::Data::Subscription::StartingAtOffset#unit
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
          end
        end
      end
    end
  end
end
