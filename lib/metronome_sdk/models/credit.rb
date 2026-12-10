# frozen_string_literal: true

module MetronomeSDK
  module Models
    class Credit < MetronomeSDK::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute product
      #
      #   @return [MetronomeSDK::Models::Credit::Product]
      required :product, -> { MetronomeSDK::Credit::Product }

      # @!attribute type
      #
      #   @return [Symbol, MetronomeSDK::Models::Credit::Type]
      required :type, enum: -> { MetronomeSDK::Credit::Type }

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
      #   @return [MetronomeSDK::Models::Credit::Contract, nil]
      optional :contract, -> { MetronomeSDK::Credit::Contract }

      # @!attribute created_at
      #   Timestamp of when the credit was created.
      #
      #   - Recurring credit: latter of credit service period date and parent credit start
      #     date
      #   - Rollover credit: when the new contract started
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
      #   @return [Array<MetronomeSDK::Models::Credit::Ledger::CreditSegmentStartLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditExpirationLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditCanceledLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditCreditedLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditManualLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditRolloverLedgerEntry>, nil]
      optional :ledger, -> { MetronomeSDK::Internal::Type::ArrayOf[union: MetronomeSDK::Credit::Ledger] }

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
      #   @return [Symbol, MetronomeSDK::Models::Credit::RateType, nil]
      optional :rate_type, enum: -> { MetronomeSDK::Credit::RateType }

      # @!attribute recurring_credit_id
      #   The ID of the recurring credit that this credit was generated from, if
      #   applicable.
      #
      #   @return [String, nil]
      optional :recurring_credit_id, String

      # @!attribute rolled_over_from
      #
      #   @return [MetronomeSDK::Models::Credit::RolledOverFrom, nil]
      optional :rolled_over_from, -> { MetronomeSDK::Credit::RolledOverFrom }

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
      #   The subscription configuration for this credit, if it was generated from a
      #   recurring credit with a subscription attached.
      #
      #   @return [MetronomeSDK::Models::Credit::SubscriptionConfig, nil]
      optional :subscription_config, -> { MetronomeSDK::Credit::SubscriptionConfig }

      # @!attribute uniqueness_key
      #   Prevents the creation of duplicates. If a request to create a commit or credit
      #   is made with a uniqueness key that was previously used to create a commit or
      #   credit, a new record will not be created and the request will fail with a 409
      #   error.
      #
      #   @return [String, nil]
      optional :uniqueness_key, String

      # @!method initialize(id:, product:, type:, access_schedule: nil, applicable_contract_ids: nil, applicable_product_ids: nil, applicable_product_tags: nil, balance: nil, contract: nil, created_at: nil, created_by: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, ledger: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, rate_type: nil, recurring_credit_id: nil, rolled_over_from: nil, salesforce_opportunity_id: nil, specifiers: nil, subscription_config: nil, uniqueness_key: nil)
      #   Some parameter documentations has been truncated, see
      #   {MetronomeSDK::Models::Credit} for more details.
      #
      #   @param id [String]
      #
      #   @param product [MetronomeSDK::Models::Credit::Product]
      #
      #   @param type [Symbol, MetronomeSDK::Models::Credit::Type]
      #
      #   @param access_schedule [MetronomeSDK::Models::ScheduleDuration] The schedule that the customer will gain access to the credits.
      #
      #   @param applicable_contract_ids [Array<String>]
      #
      #   @param applicable_product_ids [Array<String>]
      #
      #   @param applicable_product_tags [Array<String>]
      #
      #   @param balance [Float] The current balance of the credit or commit. This balance reflects the amount of
      #
      #   @param contract [MetronomeSDK::Models::Credit::Contract]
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
      #   @param ledger [Array<MetronomeSDK::Models::Credit::Ledger::CreditSegmentStartLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditExpirationLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditCanceledLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditCreditedLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditManualLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditRolloverLedgerEntry>] A list of ordered events that impact the balance of a credit. For example, an in
      #
      #   @param name [String]
      #
      #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
      #
      #   @param priority [Float] If multiple credits or commits are applicable, the one with the lower priority w
      #
      #   @param rate_type [Symbol, MetronomeSDK::Models::Credit::RateType]
      #
      #   @param recurring_credit_id [String] The ID of the recurring credit that this credit was generated from, if applicabl
      #
      #   @param rolled_over_from [MetronomeSDK::Models::Credit::RolledOverFrom]
      #
      #   @param salesforce_opportunity_id [String] This field's availability is dependent on your client's configuration.
      #
      #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
      #
      #   @param subscription_config [MetronomeSDK::Models::Credit::SubscriptionConfig] The subscription configuration for this credit, if it was generated from a recur
      #
      #   @param uniqueness_key [String] Prevents the creation of duplicates. If a request to create a commit or credit i

      # @see MetronomeSDK::Models::Credit#product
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

      # @see MetronomeSDK::Models::Credit#type
      module Type
        extend MetronomeSDK::Internal::Type::Enum

        CREDIT = :CREDIT

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see MetronomeSDK::Models::Credit#contract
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

        variant -> { MetronomeSDK::Credit::Ledger::CreditSegmentStartLedgerEntry }

        variant -> { MetronomeSDK::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry }

        variant -> { MetronomeSDK::Credit::Ledger::CreditExpirationLedgerEntry }

        variant -> { MetronomeSDK::Credit::Ledger::CreditCanceledLedgerEntry }

        variant -> { MetronomeSDK::Credit::Ledger::CreditCreditedLedgerEntry }

        variant -> { MetronomeSDK::Credit::Ledger::CreditManualLedgerEntry }

        variant -> { MetronomeSDK::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry }

        variant -> { MetronomeSDK::Credit::Ledger::CreditRolloverLedgerEntry }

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
          #   @return [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditSegmentStartLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Credit::Ledger::CreditSegmentStartLedgerEntry::Type }

          # @!method initialize(amount:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditSegmentStartLedgerEntry::Type]

          # @see MetronomeSDK::Models::Credit::Ledger::CreditSegmentStartLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type]
          required :type,
                   enum: -> { MetronomeSDK::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type }

          # @!attribute contract_id
          #
          #   @return [String, nil]
          optional :contract_id, String

          # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
          #   @param amount [Float]
          #   @param invoice_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry::Type]
          #   @param contract_id [String]

          # @see MetronomeSDK::Models::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditExpirationLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Credit::Ledger::CreditExpirationLedgerEntry::Type }

          # @!method initialize(amount:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditExpirationLedgerEntry::Type]

          # @see MetronomeSDK::Models::Credit::Ledger::CreditExpirationLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditCanceledLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Credit::Ledger::CreditCanceledLedgerEntry::Type }

          # @!attribute contract_id
          #
          #   @return [String, nil]
          optional :contract_id, String

          # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
          #   @param amount [Float]
          #   @param invoice_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditCanceledLedgerEntry::Type]
          #   @param contract_id [String]

          # @see MetronomeSDK::Models::Credit::Ledger::CreditCanceledLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditCreditedLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Credit::Ledger::CreditCreditedLedgerEntry::Type }

          # @!attribute contract_id
          #
          #   @return [String, nil]
          optional :contract_id, String

          # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
          #   @param amount [Float]
          #   @param invoice_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditCreditedLedgerEntry::Type]
          #   @param contract_id [String]

          # @see MetronomeSDK::Models::Credit::Ledger::CreditCreditedLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditManualLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Credit::Ledger::CreditManualLedgerEntry::Type }

          # @!method initialize(amount:, reason:, timestamp:, type:)
          #   @param amount [Float]
          #   @param reason [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditManualLedgerEntry::Type]

          # @see MetronomeSDK::Models::Credit::Ledger::CreditManualLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type }

          # @!method initialize(amount:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry::Type]

          # @see MetronomeSDK::Models::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditRolloverLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Credit::Ledger::CreditRolloverLedgerEntry::Type }

          # @!method initialize(amount:, new_contract_id:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param new_contract_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Credit::Ledger::CreditRolloverLedgerEntry::Type]

          # @see MetronomeSDK::Models::Credit::Ledger::CreditRolloverLedgerEntry#type
          module Type
            extend MetronomeSDK::Internal::Type::Enum

            CREDIT_ROLLOVER = :CREDIT_ROLLOVER

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(MetronomeSDK::Models::Credit::Ledger::CreditSegmentStartLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditExpirationLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditCanceledLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditCreditedLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditManualLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::Credit::Ledger::CreditRolloverLedgerEntry)]
      end

      # @see MetronomeSDK::Models::Credit#rate_type
      module RateType
        extend MetronomeSDK::Internal::Type::Enum

        COMMIT_RATE = :COMMIT_RATE
        LIST_RATE = :LIST_RATE

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see MetronomeSDK::Models::Credit#rolled_over_from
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

      # @see MetronomeSDK::Models::Credit#subscription_config
      class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute access_policy
        #   Controls when a customer can access this credit when the attached subscription
        #   is payment-gated. `BILLING_PERIOD_PAID` releases the credit after payment for
        #   its billing period. `INITIAL_BILLING_PERIOD_PAID_ONLY` releases the credit after
        #   the first payment.
        #
        #   @return [Symbol, MetronomeSDK::Models::Credit::SubscriptionConfig::AccessPolicy, nil]
        optional :access_policy, enum: -> { MetronomeSDK::Credit::SubscriptionConfig::AccessPolicy }

        # @!attribute allocation
        #
        #   @return [Symbol, MetronomeSDK::Models::Credit::SubscriptionConfig::Allocation, nil]
        optional :allocation, enum: -> { MetronomeSDK::Credit::SubscriptionConfig::Allocation }

        # @!attribute apply_seat_increase_config
        #
        #   @return [MetronomeSDK::Models::Credit::SubscriptionConfig::ApplySeatIncreaseConfig, nil]
        optional :apply_seat_increase_config,
                 -> { MetronomeSDK::Credit::SubscriptionConfig::ApplySeatIncreaseConfig }

        # @!attribute subscription_id
        #
        #   @return [String, nil]
        optional :subscription_id, String

        # @!method initialize(access_policy: nil, allocation: nil, apply_seat_increase_config: nil, subscription_id: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::Credit::SubscriptionConfig} for more details.
        #
        #   The subscription configuration for this credit, if it was generated from a
        #   recurring credit with a subscription attached.
        #
        #   @param access_policy [Symbol, MetronomeSDK::Models::Credit::SubscriptionConfig::AccessPolicy] Controls when a customer can access this credit when the attached subscription i
        #
        #   @param allocation [Symbol, MetronomeSDK::Models::Credit::SubscriptionConfig::Allocation]
        #
        #   @param apply_seat_increase_config [MetronomeSDK::Models::Credit::SubscriptionConfig::ApplySeatIncreaseConfig]
        #
        #   @param subscription_id [String]

        # Controls when a customer can access this credit when the attached subscription
        # is payment-gated. `BILLING_PERIOD_PAID` releases the credit after payment for
        # its billing period. `INITIAL_BILLING_PERIOD_PAID_ONLY` releases the credit after
        # the first payment.
        #
        # @see MetronomeSDK::Models::Credit::SubscriptionConfig#access_policy
        module AccessPolicy
          extend MetronomeSDK::Internal::Type::Enum

          BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
          INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::Credit::SubscriptionConfig#allocation
        module Allocation
          extend MetronomeSDK::Internal::Type::Enum

          INDIVIDUAL = :INDIVIDUAL
          POOLED = :POOLED

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::Credit::SubscriptionConfig#apply_seat_increase_config
        class ApplySeatIncreaseConfig < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute is_prorated
          #   Indicates whether a mid-period seat increase should be prorated.
          #
          #   @return [Boolean]
          required :is_prorated, MetronomeSDK::Internal::Type::Boolean

          # @!method initialize(is_prorated:)
          #   @param is_prorated [Boolean] Indicates whether a mid-period seat increase should be prorated.
        end
      end
    end
  end
end
