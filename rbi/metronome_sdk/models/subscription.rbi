# typed: strong

module MetronomeSDK
  module Models
    class Subscription < MetronomeSDK::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(MetronomeSDK::Subscription, MetronomeSDK::Internal::AnyHash)
        end

      # Previous, current, and next billing periods for the subscription.
      sig { returns(MetronomeSDK::Subscription::BillingPeriods) }
      attr_reader :billing_periods

      sig do
        params(
          billing_periods: MetronomeSDK::Subscription::BillingPeriods::OrHash
        ).void
      end
      attr_writer :billing_periods

      sig do
        returns(MetronomeSDK::Subscription::CollectionSchedule::TaggedSymbol)
      end
      attr_accessor :collection_schedule

      sig { returns(Time) }
      attr_accessor :created_at

      sig { returns(MetronomeSDK::Subscription::Proration) }
      attr_reader :proration

      sig do
        params(proration: MetronomeSDK::Subscription::Proration::OrHash).void
      end
      attr_writer :proration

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
          MetronomeSDK::Subscription::QuantityManagementMode::TaggedSymbol
        )
      end
      attr_accessor :quantity_management_mode

      # List of quantity schedule items for the subscription. Only includes the current
      # quantity and future quantity changes.
      sig { returns(T::Array[MetronomeSDK::Subscription::QuantitySchedule]) }
      attr_accessor :quantity_schedule

      sig { returns(Time) }
      attr_accessor :starting_at

      sig { returns(MetronomeSDK::Subscription::SubscriptionRate) }
      attr_reader :subscription_rate

      sig do
        params(
          subscription_rate:
            MetronomeSDK::Subscription::SubscriptionRate::OrHash
        ).void
      end
      attr_writer :subscription_rate

      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      sig { returns(T.nilable(MetronomeSDK::Subscription::BillingCycleConfig)) }
      attr_reader :billing_cycle_config

      sig do
        params(
          billing_cycle_config:
            MetronomeSDK::Subscription::BillingCycleConfig::OrHash
        ).void
      end
      attr_writer :billing_cycle_config

      # If provided, the subscription's price will be in terms of this custom pricing
      # unit instead of the fiat currency.
      sig { returns(T.nilable(String)) }
      attr_reader :custom_credit_type_id

      sig { params(custom_credit_type_id: String).void }
      attr_writer :custom_credit_type_id

      # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :custom_fields

      sig { params(custom_fields: T::Hash[Symbol, String]).void }
      attr_writer :custom_fields

      sig { returns(T.nilable(String)) }
      attr_reader :description

      sig { params(description: String).void }
      attr_writer :description

      sig { returns(T.nilable(Time)) }
      attr_reader :ending_before

      sig { params(ending_before: Time).void }
      attr_writer :ending_before

      sig { returns(T.nilable(String)) }
      attr_reader :fiat_credit_type_id

      sig { params(fiat_credit_type_id: String).void }
      attr_writer :fiat_credit_type_id

      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      sig { returns(T.nilable(Float)) }
      attr_reader :paid_quantity

      sig { params(paid_quantity: Float).void }
      attr_writer :paid_quantity

      sig { returns(T.nilable(MetronomeSDK::Subscription::PaymentGateConfig)) }
      attr_reader :payment_gate_config

      sig do
        params(
          payment_gate_config:
            MetronomeSDK::Subscription::PaymentGateConfig::OrHash
        ).void
      end
      attr_writer :payment_gate_config

      # Custom fields from the subscription product referenced by
      # `subscription_rate.product`. These are distinct from the subscription instance's
      # `custom_fields`.
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :product_custom_fields

      sig { params(product_custom_fields: T::Hash[Symbol, String]).void }
      attr_writer :product_custom_fields

      sig { returns(T.nilable(MetronomeSDK::Subscription::SeatConfig)) }
      attr_reader :seat_config

      sig do
        params(seat_config: MetronomeSDK::Subscription::SeatConfig::OrHash).void
      end
      attr_writer :seat_config

      sig do
        returns(T.nilable(MetronomeSDK::Subscription::Status::TaggedSymbol))
      end
      attr_reader :status

      sig { params(status: MetronomeSDK::Subscription::Status::OrSymbol).void }
      attr_writer :status

      sig do
        params(
          billing_periods: MetronomeSDK::Subscription::BillingPeriods::OrHash,
          collection_schedule:
            MetronomeSDK::Subscription::CollectionSchedule::OrSymbol,
          created_at: Time,
          proration: MetronomeSDK::Subscription::Proration::OrHash,
          quantity_management_mode:
            MetronomeSDK::Subscription::QuantityManagementMode::OrSymbol,
          quantity_schedule:
            T::Array[MetronomeSDK::Subscription::QuantitySchedule::OrHash],
          starting_at: Time,
          subscription_rate:
            MetronomeSDK::Subscription::SubscriptionRate::OrHash,
          id: String,
          billing_cycle_config:
            MetronomeSDK::Subscription::BillingCycleConfig::OrHash,
          custom_credit_type_id: String,
          custom_fields: T::Hash[Symbol, String],
          description: String,
          ending_before: Time,
          fiat_credit_type_id: String,
          name: String,
          paid_quantity: Float,
          payment_gate_config:
            MetronomeSDK::Subscription::PaymentGateConfig::OrHash,
          product_custom_fields: T::Hash[Symbol, String],
          seat_config: MetronomeSDK::Subscription::SeatConfig::OrHash,
          status: MetronomeSDK::Subscription::Status::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # Previous, current, and next billing periods for the subscription.
        billing_periods:,
        collection_schedule:,
        created_at:,
        proration:,
        # Determines how the subscription's quantity is controlled. Defaults to
        # QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
        # directly on the subscription. `initial_quantity` must be provided with this
        # option. Compatible with recurring commits/credits that use POOLED allocation.
        # **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
        # user_123) to increment and decrement a subscription quantity, rather than
        # directly providing the quantity. You must use a **SEAT_BASED** subscription to
        # use a linked recurring credit with an allocation per seat. `seat_config` must be
        # provided with this option.
        quantity_management_mode:,
        # List of quantity schedule items for the subscription. Only includes the current
        # quantity and future quantity changes.
        quantity_schedule:,
        starting_at:,
        subscription_rate:,
        id: nil,
        billing_cycle_config: nil,
        # If provided, the subscription's price will be in terms of this custom pricing
        # unit instead of the fiat currency.
        custom_credit_type_id: nil,
        # Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
        custom_fields: nil,
        description: nil,
        ending_before: nil,
        fiat_credit_type_id: nil,
        name: nil,
        paid_quantity: nil,
        payment_gate_config: nil,
        # Custom fields from the subscription product referenced by
        # `subscription_rate.product`. These are distinct from the subscription instance's
        # `custom_fields`.
        product_custom_fields: nil,
        seat_config: nil,
        status: nil
      )
      end

      sig do
        override.returns(
          {
            billing_periods: MetronomeSDK::Subscription::BillingPeriods,
            collection_schedule:
              MetronomeSDK::Subscription::CollectionSchedule::TaggedSymbol,
            created_at: Time,
            proration: MetronomeSDK::Subscription::Proration,
            quantity_management_mode:
              MetronomeSDK::Subscription::QuantityManagementMode::TaggedSymbol,
            quantity_schedule:
              T::Array[MetronomeSDK::Subscription::QuantitySchedule],
            starting_at: Time,
            subscription_rate: MetronomeSDK::Subscription::SubscriptionRate,
            id: String,
            billing_cycle_config:
              MetronomeSDK::Subscription::BillingCycleConfig,
            custom_credit_type_id: String,
            custom_fields: T::Hash[Symbol, String],
            description: String,
            ending_before: Time,
            fiat_credit_type_id: String,
            name: String,
            paid_quantity: Float,
            payment_gate_config: MetronomeSDK::Subscription::PaymentGateConfig,
            product_custom_fields: T::Hash[Symbol, String],
            seat_config: MetronomeSDK::Subscription::SeatConfig,
            status: MetronomeSDK::Subscription::Status::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      class BillingPeriods < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::Subscription::BillingPeriods,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig do
          returns(
            T.nilable(MetronomeSDK::Subscription::BillingPeriods::Current)
          )
        end
        attr_reader :current

        sig do
          params(
            current: MetronomeSDK::Subscription::BillingPeriods::Current::OrHash
          ).void
        end
        attr_writer :current

        sig do
          returns(T.nilable(MetronomeSDK::Subscription::BillingPeriods::Next))
        end
        attr_reader :next_

        sig do
          params(
            next_: MetronomeSDK::Subscription::BillingPeriods::Next::OrHash
          ).void
        end
        attr_writer :next_

        sig do
          returns(
            T.nilable(MetronomeSDK::Subscription::BillingPeriods::Previous)
          )
        end
        attr_reader :previous

        sig do
          params(
            previous:
              MetronomeSDK::Subscription::BillingPeriods::Previous::OrHash
          ).void
        end
        attr_writer :previous

        # Previous, current, and next billing periods for the subscription.
        sig do
          params(
            current:
              MetronomeSDK::Subscription::BillingPeriods::Current::OrHash,
            next_: MetronomeSDK::Subscription::BillingPeriods::Next::OrHash,
            previous:
              MetronomeSDK::Subscription::BillingPeriods::Previous::OrHash
          ).returns(T.attached_class)
        end
        def self.new(current: nil, next_: nil, previous: nil)
        end

        sig do
          override.returns(
            {
              current: MetronomeSDK::Subscription::BillingPeriods::Current,
              next_: MetronomeSDK::Subscription::BillingPeriods::Next,
              previous: MetronomeSDK::Subscription::BillingPeriods::Previous
            }
          )
        end
        def to_hash
        end

        class Current < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::Subscription::BillingPeriods::Current,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(Time) }
          attr_accessor :ending_before

          sig { returns(Time) }
          attr_accessor :starting_at

          sig do
            params(ending_before: Time, starting_at: Time).returns(
              T.attached_class
            )
          end
          def self.new(ending_before:, starting_at:)
          end

          sig { override.returns({ ending_before: Time, starting_at: Time }) }
          def to_hash
          end
        end

        class Next < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::Subscription::BillingPeriods::Next,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(Time) }
          attr_accessor :ending_before

          sig { returns(Time) }
          attr_accessor :starting_at

          sig do
            params(ending_before: Time, starting_at: Time).returns(
              T.attached_class
            )
          end
          def self.new(ending_before:, starting_at:)
          end

          sig { override.returns({ ending_before: Time, starting_at: Time }) }
          def to_hash
          end
        end

        class Previous < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::Subscription::BillingPeriods::Previous,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(Time) }
          attr_accessor :ending_before

          sig { returns(Time) }
          attr_accessor :starting_at

          sig do
            params(ending_before: Time, starting_at: Time).returns(
              T.attached_class
            )
          end
          def self.new(ending_before:, starting_at:)
          end

          sig { override.returns({ ending_before: Time, starting_at: Time }) }
          def to_hash
          end
        end
      end

      module CollectionSchedule
        extend MetronomeSDK::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, MetronomeSDK::Subscription::CollectionSchedule)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ADVANCE =
          T.let(
            :ADVANCE,
            MetronomeSDK::Subscription::CollectionSchedule::TaggedSymbol
          )
        ARREARS =
          T.let(
            :ARREARS,
            MetronomeSDK::Subscription::CollectionSchedule::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              MetronomeSDK::Subscription::CollectionSchedule::TaggedSymbol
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
              MetronomeSDK::Subscription::Proration,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig do
          returns(
            MetronomeSDK::Subscription::Proration::InvoiceBehavior::TaggedSymbol
          )
        end
        attr_accessor :invoice_behavior

        sig { returns(T::Boolean) }
        attr_accessor :is_prorated

        sig do
          returns(T.nilable(MetronomeSDK::Subscription::Proration::Rounding))
        end
        attr_reader :rounding

        sig do
          params(
            rounding: MetronomeSDK::Subscription::Proration::Rounding::OrHash
          ).void
        end
        attr_writer :rounding

        sig do
          params(
            invoice_behavior:
              MetronomeSDK::Subscription::Proration::InvoiceBehavior::OrSymbol,
            is_prorated: T::Boolean,
            rounding: MetronomeSDK::Subscription::Proration::Rounding::OrHash
          ).returns(T.attached_class)
        end
        def self.new(invoice_behavior:, is_prorated:, rounding: nil)
        end

        sig do
          override.returns(
            {
              invoice_behavior:
                MetronomeSDK::Subscription::Proration::InvoiceBehavior::TaggedSymbol,
              is_prorated: T::Boolean,
              rounding: MetronomeSDK::Subscription::Proration::Rounding
            }
          )
        end
        def to_hash
        end

        module InvoiceBehavior
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::Subscription::Proration::InvoiceBehavior
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          BILL_IMMEDIATELY =
            T.let(
              :BILL_IMMEDIATELY,
              MetronomeSDK::Subscription::Proration::InvoiceBehavior::TaggedSymbol
            )
          BILL_ON_NEXT_COLLECTION_DATE =
            T.let(
              :BILL_ON_NEXT_COLLECTION_DATE,
              MetronomeSDK::Subscription::Proration::InvoiceBehavior::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::Subscription::Proration::InvoiceBehavior::TaggedSymbol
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
                MetronomeSDK::Subscription::Proration::Rounding,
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
              MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
            )
          end
          attr_accessor :rounding_method

          sig do
            params(
              decimal_places: Float,
              rounding_method:
                MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod::OrSymbol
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
                  MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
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
                  MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            HALF_UP =
              T.let(
                :HALF_UP,
                MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
              )
            FLOOR =
              T.let(
                :FLOOR,
                MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
              )
            CEILING =
              T.let(
                :CEILING,
                MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod::TaggedSymbol
                ]
              )
            end
            def self.values
            end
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
            T.all(Symbol, MetronomeSDK::Subscription::QuantityManagementMode)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SEAT_BASED =
          T.let(
            :SEAT_BASED,
            MetronomeSDK::Subscription::QuantityManagementMode::TaggedSymbol
          )
        QUANTITY_ONLY =
          T.let(
            :QUANTITY_ONLY,
            MetronomeSDK::Subscription::QuantityManagementMode::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              MetronomeSDK::Subscription::QuantityManagementMode::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class QuantitySchedule < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::Subscription::QuantitySchedule,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig { returns(Float) }
        attr_accessor :quantity

        sig { returns(Time) }
        attr_accessor :starting_at

        sig { returns(T.nilable(Time)) }
        attr_reader :ending_before

        sig { params(ending_before: Time).void }
        attr_writer :ending_before

        sig do
          params(
            quantity: Float,
            starting_at: Time,
            ending_before: Time
          ).returns(T.attached_class)
        end
        def self.new(quantity:, starting_at:, ending_before: nil)
        end

        sig do
          override.returns(
            { quantity: Float, starting_at: Time, ending_before: Time }
          )
        end
        def to_hash
        end
      end

      class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::Subscription::SubscriptionRate,
              MetronomeSDK::Internal::AnyHash
            )
          end

        sig do
          returns(
            MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
          )
        end
        attr_accessor :billing_frequency

        sig { returns(MetronomeSDK::Subscription::SubscriptionRate::Product) }
        attr_reader :product

        sig do
          params(
            product:
              MetronomeSDK::Subscription::SubscriptionRate::Product::OrHash
          ).void
        end
        attr_writer :product

        sig do
          params(
            billing_frequency:
              MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::OrSymbol,
            product:
              MetronomeSDK::Subscription::SubscriptionRate::Product::OrHash
          ).returns(T.attached_class)
        end
        def self.new(billing_frequency:, product:)
        end

        sig do
          override.returns(
            {
              billing_frequency:
                MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol,
              product: MetronomeSDK::Subscription::SubscriptionRate::Product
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
                MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MONTHLY =
            T.let(
              :MONTHLY,
              MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
            )
          QUARTERLY =
            T.let(
              :QUARTERLY,
              MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
            )
          SEMI_ANNUAL =
            T.let(
              :SEMI_ANNUAL,
              MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
            )
          ANNUAL =
            T.let(
              :ANNUAL,
              MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
            )
          WEEKLY =
            T.let(
              :WEEKLY,
              MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class Product < MetronomeSDK::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::Subscription::SubscriptionRate::Product,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(String) }
          attr_accessor :name

          sig { params(id: String, name: String).returns(T.attached_class) }
          def self.new(id:, name:)
          end

          sig { override.returns({ id: String, name: String }) }
          def to_hash
          end
        end
      end

      class BillingCycleConfig < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::Subscription::BillingCycleConfig,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # The date this subscription's billing cycle is anchored to.
        sig { returns(Time) }
        attr_accessor :anchor_date

        # Controls whether this subscription consolidates onto usage invoices or gets its
        # own scheduled invoice.
        sig do
          returns(
            MetronomeSDK::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
          )
        end
        attr_accessor :invoice_placement

        sig do
          params(
            anchor_date: Time,
            invoice_placement:
              MetronomeSDK::Subscription::BillingCycleConfig::InvoicePlacement::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The date this subscription's billing cycle is anchored to.
          anchor_date:,
          # Controls whether this subscription consolidates onto usage invoices or gets its
          # own scheduled invoice.
          invoice_placement:
        )
        end

        sig do
          override.returns(
            {
              anchor_date: Time,
              invoice_placement:
                MetronomeSDK::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # Controls whether this subscription consolidates onto usage invoices or gets its
        # own scheduled invoice.
        module InvoicePlacement
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::Subscription::BillingCycleConfig::InvoicePlacement
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ON_SCHEDULED_INVOICE =
            T.let(
              :ON_SCHEDULED_INVOICE,
              MetronomeSDK::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
            )
          ON_USAGE_INVOICE =
            T.let(
              :ON_USAGE_INVOICE,
              MetronomeSDK::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::Subscription::BillingCycleConfig::InvoicePlacement::TaggedSymbol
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
              MetronomeSDK::Subscription::PaymentGateConfig,
              MetronomeSDK::Internal::AnyHash
            )
          end

        # Successful Stripe payment gates access to the subscription.
        sig do
          returns(
            MetronomeSDK::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
          )
        end
        attr_accessor :payment_gate_type

        # Determines whether Stripe calculates tax for the payment-gated subscription.
        sig do
          returns(
            T.nilable(
              MetronomeSDK::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
            )
          )
        end
        attr_reader :tax_type

        sig do
          params(
            tax_type:
              MetronomeSDK::Subscription::PaymentGateConfig::TaxType::OrSymbol
          ).void
        end
        attr_writer :tax_type

        sig do
          params(
            payment_gate_type:
              MetronomeSDK::Subscription::PaymentGateConfig::PaymentGateType::OrSymbol,
            tax_type:
              MetronomeSDK::Subscription::PaymentGateConfig::TaxType::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Successful Stripe payment gates access to the subscription.
          payment_gate_type:,
          # Determines whether Stripe calculates tax for the payment-gated subscription.
          tax_type: nil
        )
        end

        sig do
          override.returns(
            {
              payment_gate_type:
                MetronomeSDK::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol,
              tax_type:
                MetronomeSDK::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # Successful Stripe payment gates access to the subscription.
        module PaymentGateType
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::Subscription::PaymentGateConfig::PaymentGateType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          STRIPE =
            T.let(
              :STRIPE,
              MetronomeSDK::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::Subscription::PaymentGateConfig::PaymentGateType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        # Determines whether Stripe calculates tax for the payment-gated subscription.
        module TaxType
          extend MetronomeSDK::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                MetronomeSDK::Subscription::PaymentGateConfig::TaxType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          NONE =
            T.let(
              :NONE,
              MetronomeSDK::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
            )
          STRIPE =
            T.let(
              :STRIPE,
              MetronomeSDK::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                MetronomeSDK::Subscription::PaymentGateConfig::TaxType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class SeatConfig < MetronomeSDK::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              MetronomeSDK::Subscription::SeatConfig,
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

        sig { params(seat_group_key: String).returns(T.attached_class) }
        def self.new(
          # The property name, sent on usage events, that identifies the seat ID associated
          # with the usage event. For example, the property name might be seat_id or
          # user_id. The property must be set as a group key on billable metrics and a
          # presentation/pricing group key on contract products. This allows linked
          # recurring credits with an allocation per seat to be consumed by only one seat's
          # usage.
          seat_group_key:
        )
        end

        sig { override.returns({ seat_group_key: String }) }
        def to_hash
        end
      end

      module Status
        extend MetronomeSDK::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, MetronomeSDK::Subscription::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        NOT_STARTED =
          T.let(:NOT_STARTED, MetronomeSDK::Subscription::Status::TaggedSymbol)
        INCOMPLETE =
          T.let(:INCOMPLETE, MetronomeSDK::Subscription::Status::TaggedSymbol)
        ACTIVE =
          T.let(:ACTIVE, MetronomeSDK::Subscription::Status::TaggedSymbol)
        UNPAID =
          T.let(:UNPAID, MetronomeSDK::Subscription::Status::TaggedSymbol)
        ENDED = T.let(:ENDED, MetronomeSDK::Subscription::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[MetronomeSDK::Subscription::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
