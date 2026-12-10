# frozen_string_literal: true

module MetronomeSDK
  module Models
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
      #   @return [MetronomeSDK::Models::Commit::Product]
      required :product, -> { MetronomeSDK::Commit::Product }

      # @!attribute type
      #
      #   @return [Symbol, MetronomeSDK::Models::Commit::Type]
      required :type, enum: -> { MetronomeSDK::Commit::Type }

      # @!attribute access_schedule
      #   The schedule that the customer will gain access to the credits purposed with
      #   this commit.
      #
      #   @return [MetronomeSDK::Models::ScheduleDuration, nil]
      optional :access_schedule, -> { MetronomeSDK::ScheduleDuration }

      # @!attribute amount
      #   (DEPRECATED) Use access_schedule + invoice_schedule instead.
      #
      #   @return [Float, nil]
      optional :amount, Float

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
      #   RFC 3339 timestamp indicating when the commit was archived. If not provided, the
      #   commit is not archived.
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
      #   @return [MetronomeSDK::Models::Commit::Contract, nil]
      optional :contract, -> { MetronomeSDK::Commit::Contract }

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
      #   @return [MetronomeSDK::Models::Commit::InvoiceContract, nil]
      optional :invoice_contract, -> { MetronomeSDK::Commit::InvoiceContract }

      # @!attribute invoice_schedule
      #   The schedule that the customer will be invoiced for this commit.
      #
      #   @return [MetronomeSDK::Models::SchedulePointInTime, nil]
      optional :invoice_schedule, -> { MetronomeSDK::SchedulePointInTime }

      # @!attribute ledger
      #   A list of ordered events that impact the balance of a commit. For example, an
      #   invoice deduction or a rollover.
      #
      #   @return [Array<MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitRolloverLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitExpirationLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCanceledLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCreditedLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitRolloverLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitTrueupLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitManualLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitManualLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitExpirationLedgerEntry>, nil]
      optional :ledger, -> { MetronomeSDK::Internal::Type::ArrayOf[union: MetronomeSDK::Commit::Ledger] }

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
      #   @return [Symbol, MetronomeSDK::Models::Commit::RateType, nil]
      optional :rate_type, enum: -> { MetronomeSDK::Commit::RateType }

      # @!attribute recurring_commit_id
      #   The ID of the recurring commit that this commit was generated from, if
      #   applicable.
      #
      #   @return [String, nil]
      optional :recurring_commit_id, String

      # @!attribute rolled_over_from
      #
      #   @return [MetronomeSDK::Models::Commit::RolledOverFrom, nil]
      optional :rolled_over_from, -> { MetronomeSDK::Commit::RolledOverFrom }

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
      #   @return [MetronomeSDK::Models::Commit::SpendTrackerAttributes, nil]
      optional :spend_tracker_attributes, -> { MetronomeSDK::Commit::SpendTrackerAttributes }

      # @!attribute subscription_config
      #   The subscription configuration for this commit, if it was generated from a
      #   recurring commit with a subscription attached.
      #
      #   @return [MetronomeSDK::Models::Commit::SubscriptionConfig, nil]
      optional :subscription_config, -> { MetronomeSDK::Commit::SubscriptionConfig }

      # @!attribute uniqueness_key
      #   Prevents the creation of duplicates. If a request to create a commit or credit
      #   is made with a uniqueness key that was previously used to create a commit or
      #   credit, a new record will not be created and the request will fail with a 409
      #   error.
      #
      #   @return [String, nil]
      optional :uniqueness_key, String

      # @!method initialize(id:, created_at:, product:, type:, access_schedule: nil, amount: nil, applicable_contract_ids: nil, applicable_product_ids: nil, applicable_product_tags: nil, archived_at: nil, balance: nil, contract: nil, cost_basis: nil, created_by: nil, custom_fields: nil, description: nil, hierarchy_configuration: nil, invoice_contract: nil, invoice_schedule: nil, ledger: nil, name: nil, netsuite_sales_order_id: nil, priority: nil, rate_type: nil, recurring_commit_id: nil, rolled_over_from: nil, rollover_fraction: nil, salesforce_opportunity_id: nil, specifiers: nil, spend_tracker_attributes: nil, subscription_config: nil, uniqueness_key: nil)
      #   Some parameter documentations has been truncated, see
      #   {MetronomeSDK::Models::Commit} for more details.
      #
      #   @param id [String]
      #
      #   @param created_at [Time] Timestamp of when the commit was created.
      #
      #   @param product [MetronomeSDK::Models::Commit::Product]
      #
      #   @param type [Symbol, MetronomeSDK::Models::Commit::Type]
      #
      #   @param access_schedule [MetronomeSDK::Models::ScheduleDuration] The schedule that the customer will gain access to the credits purposed with thi
      #
      #   @param amount [Float] (DEPRECATED) Use access_schedule + invoice_schedule instead.
      #
      #   @param applicable_contract_ids [Array<String>]
      #
      #   @param applicable_product_ids [Array<String>]
      #
      #   @param applicable_product_tags [Array<String>]
      #
      #   @param archived_at [Time] RFC 3339 timestamp indicating when the commit was archived. If not provided, the
      #
      #   @param balance [Float] The current balance of the credit or commit. This balance reflects the amount of
      #
      #   @param contract [MetronomeSDK::Models::Commit::Contract]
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
      #   @param invoice_contract [MetronomeSDK::Models::Commit::InvoiceContract] The contract that this commit will be billed on.
      #
      #   @param invoice_schedule [MetronomeSDK::Models::SchedulePointInTime] The schedule that the customer will be invoiced for this commit.
      #
      #   @param ledger [Array<MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitRolloverLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitExpirationLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCanceledLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCreditedLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitRolloverLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitTrueupLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitManualLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitManualLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitExpirationLedgerEntry>] A list of ordered events that impact the balance of a commit. For example, an in
      #
      #   @param name [String]
      #
      #   @param netsuite_sales_order_id [String] This field's availability is dependent on your client's configuration.
      #
      #   @param priority [Float] If multiple credits or commits are applicable, the one with the lower priority w
      #
      #   @param rate_type [Symbol, MetronomeSDK::Models::Commit::RateType]
      #
      #   @param recurring_commit_id [String] The ID of the recurring commit that this commit was generated from, if applicabl
      #
      #   @param rolled_over_from [MetronomeSDK::Models::Commit::RolledOverFrom]
      #
      #   @param rollover_fraction [Float]
      #
      #   @param salesforce_opportunity_id [String] This field's availability is dependent on your client's configuration.
      #
      #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifier>] List of filters that determine what kind of customer usage draws down a commit o
      #
      #   @param spend_tracker_attributes [MetronomeSDK::Models::Commit::SpendTrackerAttributes] Optional attributes controlling how this commit interacts with spend trackers.
      #
      #   @param subscription_config [MetronomeSDK::Models::Commit::SubscriptionConfig] The subscription configuration for this commit, if it was generated from a recur
      #
      #   @param uniqueness_key [String] Prevents the creation of duplicates. If a request to create a commit or credit i

      # @see MetronomeSDK::Models::Commit#product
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

      # @see MetronomeSDK::Models::Commit#type
      module Type
        extend MetronomeSDK::Internal::Type::Enum

        PREPAID = :PREPAID
        POSTPAID = :POSTPAID

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see MetronomeSDK::Models::Commit#contract
      class Contract < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!method initialize(id:)
        #   @param id [String]
      end

      # @see MetronomeSDK::Models::Commit#invoice_contract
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

        variant -> { MetronomeSDK::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PrepaidCommitRolloverLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PrepaidCommitExpirationLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PrepaidCommitCanceledLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PrepaidCommitCreditedLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PostpaidCommitRolloverLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PostpaidCommitTrueupLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PrepaidCommitManualLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PostpaidCommitManualLedgerEntry }

        variant -> { MetronomeSDK::Commit::Ledger::PostpaidCommitExpirationLedgerEntry }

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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type }

          # @!method initialize(amount:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type]
          required :type,
                   enum: -> { MetronomeSDK::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type }

          # @!attribute contract_id
          #
          #   @return [String, nil]
          optional :contract_id, String

          # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
          #   @param amount [Float]
          #   @param invoice_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry::Type]
          #   @param contract_id [String]

          # @see MetronomeSDK::Models::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type }

          # @!method initialize(amount:, new_contract_id:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param new_contract_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitRolloverLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PrepaidCommitRolloverLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type }

          # @!method initialize(amount:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitExpirationLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PrepaidCommitExpirationLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type }

          # @!attribute contract_id
          #
          #   @return [String, nil]
          optional :contract_id, String

          # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
          #   @param amount [Float]
          #   @param invoice_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCanceledLedgerEntry::Type]
          #   @param contract_id [String]

          # @see MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCanceledLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type }

          # @!attribute contract_id
          #
          #   @return [String, nil]
          optional :contract_id, String

          # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
          #   @param amount [Float]
          #   @param invoice_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCreditedLedgerEntry::Type]
          #   @param contract_id [String]

          # @see MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCreditedLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type]
          required :type,
                   enum: -> { MetronomeSDK::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type }

          # @!method initialize(amount:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type }

          # @!method initialize(amount:, timestamp:, type:)
          #   @param amount [Float]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type]
          required :type,
                   enum: -> { MetronomeSDK::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type }

          # @!attribute contract_id
          #
          #   @return [String, nil]
          optional :contract_id, String

          # @!method initialize(amount:, invoice_id:, segment_id:, timestamp:, type:, contract_id: nil)
          #   @param amount [Float]
          #   @param invoice_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry::Type]
          #   @param contract_id [String]

          # @see MetronomeSDK::Models::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type }

          # @!method initialize(amount:, new_contract_id:, segment_id:, timestamp:, type:)
          #   @param amount [Float]
          #   @param new_contract_id [String]
          #   @param segment_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitRolloverLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PostpaidCommitRolloverLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type }

          # @!attribute contract_id
          #
          #   @return [String, nil]
          optional :contract_id, String

          # @!method initialize(amount:, invoice_id:, timestamp:, type:, contract_id: nil)
          #   @param amount [Float]
          #   @param invoice_id [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitTrueupLedgerEntry::Type]
          #   @param contract_id [String]

          # @see MetronomeSDK::Models::Commit::Ledger::PostpaidCommitTrueupLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type }

          # @!method initialize(amount:, reason:, timestamp:, type:)
          #   @param amount [Float]
          #   @param reason [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitManualLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PrepaidCommitManualLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type }

          # @!method initialize(amount:, reason:, timestamp:, type:)
          #   @param amount [Float]
          #   @param reason [String]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitManualLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PostpaidCommitManualLedgerEntry#type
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
          #   @return [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type]
          required :type, enum: -> { MetronomeSDK::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type }

          # @!method initialize(amount:, timestamp:, type:)
          #   @param amount [Float]
          #   @param timestamp [Time]
          #   @param type [Symbol, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitExpirationLedgerEntry::Type]

          # @see MetronomeSDK::Models::Commit::Ledger::PostpaidCommitExpirationLedgerEntry#type
          module Type
            extend MetronomeSDK::Internal::Type::Enum

            POSTPAID_COMMIT_EXPIRATION = :POSTPAID_COMMIT_EXPIRATION

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSegmentStartLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitRolloverLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitExpirationLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCanceledLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitCreditedLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitSeatBasedAdjustmentLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitInitialBalanceLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitAutomatedInvoiceDeductionLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitRolloverLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitTrueupLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PrepaidCommitManualLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitManualLedgerEntry, MetronomeSDK::Models::Commit::Ledger::PostpaidCommitExpirationLedgerEntry)]
      end

      # @see MetronomeSDK::Models::Commit#rate_type
      module RateType
        extend MetronomeSDK::Internal::Type::Enum

        COMMIT_RATE = :COMMIT_RATE
        LIST_RATE = :LIST_RATE

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see MetronomeSDK::Models::Commit#rolled_over_from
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

      # @see MetronomeSDK::Models::Commit#spend_tracker_attributes
      class SpendTrackerAttributes < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute counts_as_discounted
        #   If true, this commit is included in spend trackers with discounted set to
        #   DISCOUNTED_ONLY
        #
        #   @return [Boolean]
        required :counts_as_discounted, MetronomeSDK::Internal::Type::Boolean

        # @!method initialize(counts_as_discounted:)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::Commit::SpendTrackerAttributes} for more details.
        #
        #   Optional attributes controlling how this commit interacts with spend trackers.
        #
        #   @param counts_as_discounted [Boolean] If true, this commit is included in spend trackers with discounted set to DISCOU
      end

      # @see MetronomeSDK::Models::Commit#subscription_config
      class SubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute access_policy
        #   Controls when a customer can access this commit when the attached subscription
        #   is payment-gated. `BILLING_PERIOD_PAID` releases the commit after payment for
        #   its billing period. `INITIAL_BILLING_PERIOD_PAID_ONLY` releases the commit after
        #   the first payment.
        #
        #   @return [Symbol, MetronomeSDK::Models::Commit::SubscriptionConfig::AccessPolicy, nil]
        optional :access_policy, enum: -> { MetronomeSDK::Commit::SubscriptionConfig::AccessPolicy }

        # @!attribute allocation
        #
        #   @return [Symbol, MetronomeSDK::Models::Commit::SubscriptionConfig::Allocation, nil]
        optional :allocation, enum: -> { MetronomeSDK::Commit::SubscriptionConfig::Allocation }

        # @!attribute apply_seat_increase_config
        #
        #   @return [MetronomeSDK::Models::Commit::SubscriptionConfig::ApplySeatIncreaseConfig, nil]
        optional :apply_seat_increase_config,
                 -> { MetronomeSDK::Commit::SubscriptionConfig::ApplySeatIncreaseConfig }

        # @!attribute subscription_id
        #
        #   @return [String, nil]
        optional :subscription_id, String

        # @!method initialize(access_policy: nil, allocation: nil, apply_seat_increase_config: nil, subscription_id: nil)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::Commit::SubscriptionConfig} for more details.
        #
        #   The subscription configuration for this commit, if it was generated from a
        #   recurring commit with a subscription attached.
        #
        #   @param access_policy [Symbol, MetronomeSDK::Models::Commit::SubscriptionConfig::AccessPolicy] Controls when a customer can access this commit when the attached subscription i
        #
        #   @param allocation [Symbol, MetronomeSDK::Models::Commit::SubscriptionConfig::Allocation]
        #
        #   @param apply_seat_increase_config [MetronomeSDK::Models::Commit::SubscriptionConfig::ApplySeatIncreaseConfig]
        #
        #   @param subscription_id [String]

        # Controls when a customer can access this commit when the attached subscription
        # is payment-gated. `BILLING_PERIOD_PAID` releases the commit after payment for
        # its billing period. `INITIAL_BILLING_PERIOD_PAID_ONLY` releases the commit after
        # the first payment.
        #
        # @see MetronomeSDK::Models::Commit::SubscriptionConfig#access_policy
        module AccessPolicy
          extend MetronomeSDK::Internal::Type::Enum

          BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
          INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::Commit::SubscriptionConfig#allocation
        module Allocation
          extend MetronomeSDK::Internal::Type::Enum

          INDIVIDUAL = :INDIVIDUAL
          POOLED = :POOLED

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::Commit::SubscriptionConfig#apply_seat_increase_config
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
