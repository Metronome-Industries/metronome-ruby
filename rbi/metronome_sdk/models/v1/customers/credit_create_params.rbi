# typed: strong

module MetronomeSDK
  module Models
    module V1
      module Customers
        class CreditCreateParams < MetronomeSDK::Internal::Type::BaseModel
          extend MetronomeSDK::Internal::Type::RequestParameters::Converter
          include MetronomeSDK::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::Customers::CreditCreateParams,
                MetronomeSDK::Internal::AnyHash
              )
            end

          # Schedule for distributing the credit to the customer.
          sig do
            returns(
              MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule
            )
          end
          attr_reader :access_schedule

          sig do
            params(
              access_schedule:
                MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::OrHash
            ).void
          end
          attr_writer :access_schedule

          sig { returns(String) }
          attr_accessor :customer_id

          # If multiple credits or commits are applicable, the one with the lower priority
          # will apply first. To consume credits and commits in earliest-expiration-first
          # order, see
          # [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
          sig { returns(Float) }
          attr_accessor :priority

          sig { returns(String) }
          attr_accessor :product_id

          # Which contract the credit applies to. If not provided, the credit applies to all
          # contracts.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :applicable_contract_ids

          sig { params(applicable_contract_ids: T::Array[String]).void }
          attr_writer :applicable_contract_ids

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

          # This field's availability is dependent on your client's configuration.
          sig { returns(T.nilable(String)) }
          attr_reader :netsuite_sales_order_id

          sig { params(netsuite_sales_order_id: String).void }
          attr_writer :netsuite_sales_order_id

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::Customers::CreditCreateParams::RateType::OrSymbol
              )
            )
          end
          attr_reader :rate_type

          sig do
            params(
              rate_type:
                MetronomeSDK::V1::Customers::CreditCreateParams::RateType::OrSymbol
            ).void
          end
          attr_writer :rate_type

          # This field's availability is dependent on your client's configuration.
          sig { returns(T.nilable(String)) }
          attr_reader :salesforce_opportunity_id

          sig { params(salesforce_opportunity_id: String).void }
          attr_writer :salesforce_opportunity_id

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

          # Prevents the creation of duplicates. If a request to create a commit or credit
          # is made with a uniqueness key that was previously used to create a commit or
          # credit, a new record will not be created and the request will fail with a 409
          # error.
          sig { returns(T.nilable(String)) }
          attr_reader :uniqueness_key

          sig { params(uniqueness_key: String).void }
          attr_writer :uniqueness_key

          sig do
            params(
              access_schedule:
                MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::OrHash,
              customer_id: String,
              priority: Float,
              product_id: String,
              applicable_contract_ids: T::Array[String],
              applicable_product_ids: T::Array[String],
              applicable_product_tags: T::Array[String],
              custom_fields: T::Hash[Symbol, String],
              description: String,
              name: String,
              netsuite_sales_order_id: String,
              rate_type:
                MetronomeSDK::V1::Customers::CreditCreateParams::RateType::OrSymbol,
              salesforce_opportunity_id: String,
              specifiers: T::Array[MetronomeSDK::CommitSpecifierInput::OrHash],
              uniqueness_key: String,
              request_options: MetronomeSDK::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Schedule for distributing the credit to the customer.
            access_schedule:,
            customer_id:,
            # If multiple credits or commits are applicable, the one with the lower priority
            # will apply first. To consume credits and commits in earliest-expiration-first
            # order, see
            # [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
            priority:,
            product_id:,
            # Which contract the credit applies to. If not provided, the credit applies to all
            # contracts.
            applicable_contract_ids: nil,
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
            # This field's availability is dependent on your client's configuration.
            netsuite_sales_order_id: nil,
            rate_type: nil,
            # This field's availability is dependent on your client's configuration.
            salesforce_opportunity_id: nil,
            # List of filters that determine what kind of customer usage draws down a commit
            # or credit. A customer's usage needs to meet the condition of at least one of the
            # specifiers to contribute to a commit's or credit's drawdown. This field cannot
            # be used together with `applicable_product_ids` or `applicable_product_tags`.
            specifiers: nil,
            # Prevents the creation of duplicates. If a request to create a commit or credit
            # is made with a uniqueness key that was previously used to create a commit or
            # credit, a new record will not be created and the request will fail with a 409
            # error.
            uniqueness_key: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                access_schedule:
                  MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule,
                customer_id: String,
                priority: Float,
                product_id: String,
                applicable_contract_ids: T::Array[String],
                applicable_product_ids: T::Array[String],
                applicable_product_tags: T::Array[String],
                custom_fields: T::Hash[Symbol, String],
                description: String,
                name: String,
                netsuite_sales_order_id: String,
                rate_type:
                  MetronomeSDK::V1::Customers::CreditCreateParams::RateType::OrSymbol,
                salesforce_opportunity_id: String,
                specifiers: T::Array[MetronomeSDK::CommitSpecifierInput],
                uniqueness_key: String,
                request_options: MetronomeSDK::RequestOptions
              }
            )
          end
          def to_hash
          end

          class AccessSchedule < MetronomeSDK::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule,
                  MetronomeSDK::Internal::AnyHash
                )
              end

            sig do
              returns(
                T::Array[
                  MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::ScheduleItem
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
                  MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::AccessType::OrSymbol
                )
              )
            end
            attr_reader :access_type

            sig do
              params(
                access_type:
                  MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::AccessType::OrSymbol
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
                    MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::ScheduleItem::OrHash
                  ],
                access_type:
                  MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::AccessType::OrSymbol,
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
                      MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::ScheduleItem
                    ],
                  access_type:
                    MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::AccessType::OrSymbol,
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
                    MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::ScheduleItem,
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
                    MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::AccessType
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SPEND =
                T.let(
                  :SPEND,
                  MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::AccessType::TaggedSymbol
                )
              QUANTITY =
                T.let(
                  :QUANTITY,
                  MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::AccessType::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    MetronomeSDK::V1::Customers::CreditCreateParams::AccessSchedule::AccessType::TaggedSymbol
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
                  MetronomeSDK::V1::Customers::CreditCreateParams::RateType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMMIT_RATE =
              T.let(
                :COMMIT_RATE,
                MetronomeSDK::V1::Customers::CreditCreateParams::RateType::TaggedSymbol
              )
            LIST_RATE =
              T.let(
                :LIST_RATE,
                MetronomeSDK::V1::Customers::CreditCreateParams::RateType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::Customers::CreditCreateParams::RateType::TaggedSymbol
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
