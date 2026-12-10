# typed: strong

module MetronomeSDK
  module Models
    module V1
      class ContractGetSubscriptionStatusResponse < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig do
          returns(
            MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data
          )
        end
        attr_reader :data

        sig do
          params(
            data:
              MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OrHash
          ).void
        end
        attr_writer :data

        sig do
          params(
            data:
              MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OrHash
          ).returns(T.attached_class)
        end
        def self.new(data:)
        end

        sig do
          override.returns(
            {
              data:
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data
            }
          )
        end
        def to_hash
        end

        class Data < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig do
            returns(
              T.nilable(
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice
              )
            )
          end
          attr_reader :latest_cycle_invoice

          sig do
            params(
              latest_cycle_invoice:
                T.nilable(
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::OrHash
                )
            ).void
          end
          attr_writer :latest_cycle_invoice

          sig do
            returns(
              T::Array[
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice
              ]
            )
          end
          attr_accessor :open_invoices

          sig { returns(Float) }
          attr_accessor :paid_quantity

          sig do
            returns(
              MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          sig do
            params(
              id: String,
              latest_cycle_invoice:
                T.nilable(
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::OrHash
                ),
              open_invoices:
                T::Array[
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::OrHash
                ],
              paid_quantity: Float,
              status:
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            id:,
            latest_cycle_invoice:,
            open_invoices:,
            paid_quantity:,
            status:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                latest_cycle_invoice:
                  T.nilable(
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice
                  ),
                open_invoices:
                  T::Array[
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice
                  ],
                paid_quantity: Float,
                status:
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          class LatestCycleInvoice < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(Time) }
            attr_accessor :end_timestamp

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice
                )
              )
            end
            attr_reader :external_invoice

            sig do
              params(
                external_invoice:
                  T.nilable(
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::OrHash
                  )
              ).void
            end
            attr_writer :external_invoice

            sig { returns(Float) }
            attr_accessor :quantity

            sig { returns(Time) }
            attr_accessor :start_timestamp

            sig do
              params(
                id: String,
                end_timestamp: Time,
                external_invoice:
                  T.nilable(
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::OrHash
                  ),
                quantity: Float,
                start_timestamp: Time
              ).returns(T.attached_class)
            end
            def self.new(
              id:,
              end_timestamp:,
              external_invoice:,
              quantity:,
              start_timestamp:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  end_timestamp: Time,
                  external_invoice:
                    T.nilable(
                      MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice
                    ),
                  quantity: Float,
                  start_timestamp: Time
                }
              )
            end
            def to_hash
            end

            class ExternalInvoice < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                )
              end
              attr_accessor :external_status

              sig { returns(T.nilable(String)) }
              attr_reader :billing_provider_error

              sig { params(billing_provider_error: String).void }
              attr_writer :billing_provider_error

              sig { returns(T.nilable(String)) }
              attr_reader :invoice_id

              sig { params(invoice_id: String).void }
              attr_writer :invoice_id

              sig do
                params(
                  external_status:
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::OrSymbol,
                  billing_provider_error: String,
                  invoice_id: String
                ).returns(T.attached_class)
              end
              def self.new(
                external_status:,
                billing_provider_error: nil,
                invoice_id: nil
              )
              end

              sig do
                override.returns(
                  {
                    external_status:
                      MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol,
                    billing_provider_error: String,
                    invoice_id: String
                  }
                )
              end
              def to_hash
              end

              module ExternalStatus
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DRAFT =
                  T.let(
                    :DRAFT,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                FINALIZED =
                  T.let(
                    :FINALIZED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                PAID =
                  T.let(
                    :PAID,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                PARTIALLY_PAID =
                  T.let(
                    :PARTIALLY_PAID,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                UNCOLLECTIBLE =
                  T.let(
                    :UNCOLLECTIBLE,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                VOID =
                  T.let(
                    :VOID,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                DELETED =
                  T.let(
                    :DELETED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                PAYMENT_FAILED =
                  T.let(
                    :PAYMENT_FAILED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                INVALID_REQUEST_ERROR =
                  T.let(
                    :INVALID_REQUEST_ERROR,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                SKIPPED =
                  T.let(
                    :SKIPPED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                SENT =
                  T.let(
                    :SENT,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                QUEUED =
                  T.let(
                    :QUEUED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::LatestCycleInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end
          end

          class OpenInvoice < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(Time) }
            attr_accessor :end_timestamp

            sig do
              returns(
                T.nilable(
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice
                )
              )
            end
            attr_reader :external_invoice

            sig do
              params(
                external_invoice:
                  T.nilable(
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::OrHash
                  )
              ).void
            end
            attr_writer :external_invoice

            sig { returns(Float) }
            attr_accessor :quantity

            sig do
              returns(
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason::TaggedSymbol
              )
            end
            attr_accessor :reason

            sig { returns(Time) }
            attr_accessor :start_timestamp

            sig do
              params(
                id: String,
                end_timestamp: Time,
                external_invoice:
                  T.nilable(
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::OrHash
                  ),
                quantity: Float,
                reason:
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason::OrSymbol,
                start_timestamp: Time
              ).returns(T.attached_class)
            end
            def self.new(
              id:,
              end_timestamp:,
              external_invoice:,
              quantity:,
              reason:,
              start_timestamp:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  end_timestamp: Time,
                  external_invoice:
                    T.nilable(
                      MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice
                    ),
                  quantity: Float,
                  reason:
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason::TaggedSymbol,
                  start_timestamp: Time
                }
              )
            end
            def to_hash
            end

            class ExternalInvoice < MetronomeSDK::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice,
                    MetronomeSDK::Internal::AnyHash
                  )
                end

              sig do
                returns(
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                )
              end
              attr_accessor :external_status

              sig { returns(T.nilable(String)) }
              attr_reader :billing_provider_error

              sig { params(billing_provider_error: String).void }
              attr_writer :billing_provider_error

              sig { returns(T.nilable(String)) }
              attr_reader :invoice_id

              sig { params(invoice_id: String).void }
              attr_writer :invoice_id

              sig do
                params(
                  external_status:
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::OrSymbol,
                  billing_provider_error: String,
                  invoice_id: String
                ).returns(T.attached_class)
              end
              def self.new(
                external_status:,
                billing_provider_error: nil,
                invoice_id: nil
              )
              end

              sig do
                override.returns(
                  {
                    external_status:
                      MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol,
                    billing_provider_error: String,
                    invoice_id: String
                  }
                )
              end
              def to_hash
              end

              module ExternalStatus
                extend MetronomeSDK::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DRAFT =
                  T.let(
                    :DRAFT,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                FINALIZED =
                  T.let(
                    :FINALIZED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                PAID =
                  T.let(
                    :PAID,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                PARTIALLY_PAID =
                  T.let(
                    :PARTIALLY_PAID,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                UNCOLLECTIBLE =
                  T.let(
                    :UNCOLLECTIBLE,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                VOID =
                  T.let(
                    :VOID,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                DELETED =
                  T.let(
                    :DELETED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                PAYMENT_FAILED =
                  T.let(
                    :PAYMENT_FAILED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                INVALID_REQUEST_ERROR =
                  T.let(
                    :INVALID_REQUEST_ERROR,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                SKIPPED =
                  T.let(
                    :SKIPPED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                SENT =
                  T.let(
                    :SENT,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )
                QUEUED =
                  T.let(
                    :QUEUED,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::ExternalInvoice::ExternalStatus::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end
            end

            module Reason
              extend MetronomeSDK::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SUBSCRIPTION_CYCLE =
                T.let(
                  :subscription_cycle,
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason::TaggedSymbol
                )
              SUBSCRIPTION_QUANTITY_UPDATE =
                T.let(
                  :subscription_quantity_update,
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::OpenInvoice::Reason::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          module Status
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NOT_STARTED =
              T.let(
                :NOT_STARTED,
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::TaggedSymbol
              )
            INCOMPLETE =
              T.let(
                :INCOMPLETE,
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::TaggedSymbol
              )
            ACTIVE =
              T.let(
                :ACTIVE,
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::TaggedSymbol
              )
            UNPAID =
              T.let(
                :UNPAID,
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::TaggedSymbol
              )
            ENDED =
              T.let(
                :ENDED,
                MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::Models::V1::ContractGetSubscriptionStatusResponse::Data::Status::TaggedSymbol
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
