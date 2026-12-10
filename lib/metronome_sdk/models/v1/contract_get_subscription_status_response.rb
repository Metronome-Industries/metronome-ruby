# frozen_string_literal: true

module MetronomeSDK
  module Models
    module V1
      # @see MetronomeSDK::Resources::V1::Contracts#get_subscription_status
      class ContractGetSubscriptionStatusResponse < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute data
        #
        #   @return [MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data]
        required :data, -> { MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data }

        # @!method initialize(data:)
        #   @param data [MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data]

        # @see MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse#data
        class Data < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute latest_cycle_invoice
          #
          #   @return [MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice, nil]
          required :latest_cycle_invoice,
                   -> { MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice },
                   nil?: true

          # @!attribute open_invoices
          #
          #   @return [Array<MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice>]
          required :open_invoices,
                   -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice] }

          # @!attribute paid_quantity
          #
          #   @return [Float]
          required :paid_quantity, Float

          # @!attribute status
          #
          #   @return [Symbol, MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status]
          required :status,
                   enum: -> { MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status }

          # @!method initialize(id:, latest_cycle_invoice:, open_invoices:, paid_quantity:, status:)
          #   @param id [String]
          #   @param latest_cycle_invoice [MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice, nil]
          #   @param open_invoices [Array<MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice>]
          #   @param paid_quantity [Float]
          #   @param status [Symbol, MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status]

          # @see MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data#latest_cycle_invoice
          class LatestCycleInvoice < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute end_timestamp
            #
            #   @return [Time]
            required :end_timestamp, Time

            # @!attribute external_invoice
            #
            #   @return [MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice, nil]
            required :external_invoice,
                     -> { MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice },
                     nil?: true

            # @!attribute quantity
            #
            #   @return [Float]
            required :quantity, Float

            # @!attribute start_timestamp
            #
            #   @return [Time]
            required :start_timestamp, Time

            # @!method initialize(id:, end_timestamp:, external_invoice:, quantity:, start_timestamp:)
            #   @param id [String]
            #   @param end_timestamp [Time]
            #   @param external_invoice [MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice, nil]
            #   @param quantity [Float]
            #   @param start_timestamp [Time]

            # @see MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice#external_invoice
            class ExternalInvoice < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute external_status
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus]
              required :external_status,
                       enum: -> { MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus }

              # @!attribute billing_provider_error
              #
              #   @return [String, nil]
              optional :billing_provider_error, String

              # @!attribute invoice_id
              #
              #   @return [String, nil]
              optional :invoice_id, String

              # @!method initialize(external_status:, billing_provider_error: nil, invoice_id: nil)
              #   @param external_status [Symbol, MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus]
              #   @param billing_provider_error [String]
              #   @param invoice_id [String]

              # @see MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice#external_status
              module ExternalStatus
                extend MetronomeSDK::Internal::Type::Enum

                DRAFT = :DRAFT
                FINALIZED = :FINALIZED
                PAID = :PAID
                PARTIALLY_PAID = :PARTIALLY_PAID
                UNCOLLECTIBLE = :UNCOLLECTIBLE
                VOID = :VOID
                DELETED = :DELETED
                PAYMENT_FAILED = :PAYMENT_FAILED
                INVALID_REQUEST_ERROR = :INVALID_REQUEST_ERROR
                SKIPPED = :SKIPPED
                SENT = :SENT
                QUEUED = :QUEUED

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end

          class OpenInvoice < MetronomeSDK::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute end_timestamp
            #
            #   @return [Time]
            required :end_timestamp, Time

            # @!attribute external_invoice
            #
            #   @return [MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice, nil]
            required :external_invoice,
                     -> { MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice },
                     nil?: true

            # @!attribute quantity
            #
            #   @return [Float]
            required :quantity, Float

            # @!attribute reason
            #
            #   @return [Symbol, MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason]
            required :reason,
                     enum: -> { MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason }

            # @!attribute start_timestamp
            #
            #   @return [Time]
            required :start_timestamp, Time

            # @!method initialize(id:, end_timestamp:, external_invoice:, quantity:, reason:, start_timestamp:)
            #   @param id [String]
            #   @param end_timestamp [Time]
            #   @param external_invoice [MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice, nil]
            #   @param quantity [Float]
            #   @param reason [Symbol, MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason]
            #   @param start_timestamp [Time]

            # @see MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice#external_invoice
            class ExternalInvoice < MetronomeSDK::Internal::Type::BaseModel
              # @!attribute external_status
              #
              #   @return [Symbol, MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus]
              required :external_status,
                       enum: -> { MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus }

              # @!attribute billing_provider_error
              #
              #   @return [String, nil]
              optional :billing_provider_error, String

              # @!attribute invoice_id
              #
              #   @return [String, nil]
              optional :invoice_id, String

              # @!method initialize(external_status:, billing_provider_error: nil, invoice_id: nil)
              #   @param external_status [Symbol, MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus]
              #   @param billing_provider_error [String]
              #   @param invoice_id [String]

              # @see MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice#external_status
              module ExternalStatus
                extend MetronomeSDK::Internal::Type::Enum

                DRAFT = :DRAFT
                FINALIZED = :FINALIZED
                PAID = :PAID
                PARTIALLY_PAID = :PARTIALLY_PAID
                UNCOLLECTIBLE = :UNCOLLECTIBLE
                VOID = :VOID
                DELETED = :DELETED
                PAYMENT_FAILED = :PAYMENT_FAILED
                INVALID_REQUEST_ERROR = :INVALID_REQUEST_ERROR
                SKIPPED = :SKIPPED
                SENT = :SENT
                QUEUED = :QUEUED

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice#reason
            module Reason
              extend MetronomeSDK::Internal::Type::Enum

              SUBSCRIPTION_CYCLE = :subscription_cycle
              SUBSCRIPTION_QUANTITY_UPDATE = :subscription_quantity_update

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data#status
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
end
