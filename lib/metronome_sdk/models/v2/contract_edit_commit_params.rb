# frozen_string_literal: true

module MetronomeSDK
  module Models
    module V2
      # @see MetronomeSDK::Resources::V2::Contracts#edit_commit
      class ContractEditCommitParams < MetronomeSDK::Internal::Type::BaseModel
        extend MetronomeSDK::Internal::Type::RequestParameters::Converter
        include MetronomeSDK::Internal::Type::RequestParameters

        # @!attribute commit_id
        #   ID of the commit to edit
        #
        #   @return [String]
        required :commit_id, String

        # @!attribute customer_id
        #   ID of the customer whose commit is being edited
        #
        #   @return [String]
        required :customer_id, String

        # @!attribute access_schedule
        #
        #   @return [MetronomeSDK::Models::V2::ContractEditCommitParams::AccessSchedule, nil]
        optional :access_schedule, -> { MetronomeSDK::V2::ContractEditCommitParams::AccessSchedule }

        # @!attribute applicable_contract_ids
        #   Which contracts the customer-level commit applies to. If set to null, the commit
        #   applies to all of the customer's contracts. This field cannot be edited for
        #   POSTPAID commits or contract-level commits.
        #
        #   @return [Array<String>, nil]
        optional :applicable_contract_ids, MetronomeSDK::Internal::Type::ArrayOf[String], nil?: true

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
        #   Updated description for the commit
        #
        #   @return [String, nil]
        optional :description, String

        # @!attribute hierarchy_configuration
        #   Optional configuration for commit hierarchy access control
        #
        #   @return [MetronomeSDK::Models::CommitHierarchyConfiguration, nil]
        optional :hierarchy_configuration, -> { MetronomeSDK::CommitHierarchyConfiguration }

        # @!attribute invoice_contract_id
        #   ID of contract to use for invoicing
        #
        #   @return [String, nil]
        optional :invoice_contract_id, String

        # @!attribute invoice_schedule
        #
        #   @return [MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule, nil]
        optional :invoice_schedule, -> { MetronomeSDK::V2::ContractEditCommitParams::InvoiceSchedule }

        # @!attribute name
        #   Updated name for the commit
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute priority
        #   If multiple commits are applicable, the one with the lower priority will apply
        #   first. To consume credits and commits in earliest-expiration-first order, see
        #   [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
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
        #   @return [Symbol, MetronomeSDK::Models::V2::ContractEditCommitParams::RateType, nil]
        optional :rate_type, enum: -> { MetronomeSDK::V2::ContractEditCommitParams::RateType }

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

        # @!method initialize(commit_id:, customer_id:, access_schedule: nil, applicable_contract_ids: nil, applicable_product_ids: nil, applicable_product_tags: nil, description: nil, hierarchy_configuration: nil, invoice_contract_id: nil, invoice_schedule: nil, name: nil, priority: nil, product_id: nil, rate_type: nil, specifiers: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::V2::ContractEditCommitParams} for more details.
        #
        #   @param commit_id [String] ID of the commit to edit
        #
        #   @param customer_id [String] ID of the customer whose commit is being edited
        #
        #   @param access_schedule [MetronomeSDK::Models::V2::ContractEditCommitParams::AccessSchedule]
        #
        #   @param applicable_contract_ids [Array<String>, nil] Which contracts the customer-level commit applies to. If set to null, the commit
        #
        #   @param applicable_product_ids [Array<String>, nil] Which products the commit applies to. If applicable_product_ids, applicable_prod
        #
        #   @param applicable_product_tags [Array<String>, nil] Which tags the commit applies to. If applicable*product_ids, applicable_product*
        #
        #   @param description [String] Updated description for the commit
        #
        #   @param hierarchy_configuration [MetronomeSDK::Models::CommitHierarchyConfiguration] Optional configuration for commit hierarchy access control
        #
        #   @param invoice_contract_id [String] ID of contract to use for invoicing
        #
        #   @param invoice_schedule [MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule]
        #
        #   @param name [String] Updated name for the commit
        #
        #   @param priority [Float, nil] If multiple commits are applicable, the one with the lower priority will apply f
        #
        #   @param product_id [String]
        #
        #   @param rate_type [Symbol, MetronomeSDK::Models::V2::ContractEditCommitParams::RateType] If provided, updates the commit to use the specified rate type for current and f
        #
        #   @param specifiers [Array<MetronomeSDK::Models::CommitSpecifierInput>, nil] List of filters that determine what kind of customer usage draws down a commit o
        #
        #   @param request_options [MetronomeSDK::RequestOptions, Hash{Symbol=>Object}]

        class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute add_schedule_items
          #
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::AccessSchedule::AddScheduleItem>, nil]
          optional :add_schedule_items,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditCommitParams::AccessSchedule::AddScheduleItem] }

          # @!attribute remove_schedule_items
          #
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::AccessSchedule::RemoveScheduleItem>, nil]
          optional :remove_schedule_items,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditCommitParams::AccessSchedule::RemoveScheduleItem] }

          # @!attribute update_schedule_items
          #
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::AccessSchedule::UpdateScheduleItem>, nil]
          optional :update_schedule_items,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditCommitParams::AccessSchedule::UpdateScheduleItem] }

          # @!method initialize(add_schedule_items: nil, remove_schedule_items: nil, update_schedule_items: nil)
          #   @param add_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::AccessSchedule::AddScheduleItem>]
          #   @param remove_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::AccessSchedule::RemoveScheduleItem>]
          #   @param update_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::AccessSchedule::UpdateScheduleItem>]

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

        class InvoiceSchedule < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute add_schedule_items
          #
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule::AddScheduleItem>, nil]
          optional :add_schedule_items,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditCommitParams::InvoiceSchedule::AddScheduleItem] }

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
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule::RemoveScheduleItem>, nil]
          optional :remove_schedule_items,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditCommitParams::InvoiceSchedule::RemoveScheduleItem] }

          # @!attribute update_schedule_items
          #
          #   @return [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule::UpdateScheduleItem>, nil]
          optional :update_schedule_items,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::V2::ContractEditCommitParams::InvoiceSchedule::UpdateScheduleItem] }

          # @!method initialize(add_schedule_items: nil, quantity_to_fiat_conversion_rate: nil, remove_schedule_items: nil, update_schedule_items: nil)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule} for more
          #   details.
          #
          #   @param add_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule::AddScheduleItem>]
          #
          #   @param quantity_to_fiat_conversion_rate [Float] Updated fiat minor units (for example, USD cents) charged per unused native unit
          #
          #   @param remove_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule::RemoveScheduleItem>]
          #
          #   @param update_schedule_items [Array<MetronomeSDK::Models::V2::ContractEditCommitParams::InvoiceSchedule::UpdateScheduleItem>]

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
        module RateType
          extend MetronomeSDK::Internal::Type::Enum

          LIST_RATE = :LIST_RATE
          COMMIT_RATE = :COMMIT_RATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
