# frozen_string_literal: true

module MetronomeSDK
  module Models
    class Subscription < MetronomeSDK::Internal::Type::BaseModel
      # @!attribute billing_periods
      #   Previous, current, and next billing periods for the subscription.
      #
      #   @return [MetronomeSDK::Models::Subscription::BillingPeriods]
      required :billing_periods, -> { MetronomeSDK::Subscription::BillingPeriods }

      # @!attribute collection_schedule
      #
      #   @return [Symbol, MetronomeSDK::Models::Subscription::CollectionSchedule]
      required :collection_schedule, enum: -> { MetronomeSDK::Subscription::CollectionSchedule }

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute proration
      #
      #   @return [MetronomeSDK::Models::Subscription::Proration]
      required :proration, -> { MetronomeSDK::Subscription::Proration }

      # @!attribute quantity_management_mode
      #   Determines how the subscription's quantity is controlled. Defaults to
      #   QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
      #   directly on the subscription. `initial_quantity` must be provided with this
      #   option. Compatible with recurring commits/credits that use POOLED allocation.
      #   **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
      #   user_123) to increment and decrement a subscription quantity, rather than
      #   directly providing the quantity. You must use a **SEAT_BASED** subscription to
      #   use a linked recurring credit with an allocation per seat. `seat_config` must be
      #   provided with this option.
      #
      #   @return [Symbol, MetronomeSDK::Models::Subscription::QuantityManagementMode]
      required :quantity_management_mode, enum: -> { MetronomeSDK::Subscription::QuantityManagementMode }

      # @!attribute quantity_schedule
      #   List of quantity schedule items for the subscription. Only includes the current
      #   quantity and future quantity changes.
      #
      #   @return [Array<MetronomeSDK::Models::Subscription::QuantitySchedule>]
      required :quantity_schedule,
               -> { MetronomeSDK::Internal::Type::ArrayOf[MetronomeSDK::Subscription::QuantitySchedule] }

      # @!attribute starting_at
      #
      #   @return [Time]
      required :starting_at, Time

      # @!attribute subscription_rate
      #
      #   @return [MetronomeSDK::Models::Subscription::SubscriptionRate]
      required :subscription_rate, -> { MetronomeSDK::Subscription::SubscriptionRate }

      # @!attribute id
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute billing_cycle_config
      #
      #   @return [MetronomeSDK::Models::Subscription::BillingCycleConfig, nil]
      optional :billing_cycle_config, -> { MetronomeSDK::Subscription::BillingCycleConfig }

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

      # @!attribute ending_before
      #
      #   @return [Time, nil]
      optional :ending_before, Time

      # @!attribute fiat_credit_type_id
      #
      #   @return [String, nil]
      optional :fiat_credit_type_id, String

      # @!attribute name
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute paid_quantity
      #
      #   @return [Float, nil]
      optional :paid_quantity, Float

      # @!attribute payment_gate_config
      #
      #   @return [MetronomeSDK::Models::Subscription::PaymentGateConfig, nil]
      optional :payment_gate_config, -> { MetronomeSDK::Subscription::PaymentGateConfig }

      # @!attribute product_custom_fields
      #   Custom fields from the subscription product referenced by
      #   `subscription_rate.product`. These are distinct from the subscription instance's
      #   `custom_fields`.
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :product_custom_fields, MetronomeSDK::Internal::Type::HashOf[String]

      # @!attribute seat_config
      #
      #   @return [MetronomeSDK::Models::Subscription::SeatConfig, nil]
      optional :seat_config, -> { MetronomeSDK::Subscription::SeatConfig }

      # @!attribute status
      #
      #   @return [Symbol, MetronomeSDK::Models::Subscription::Status, nil]
      optional :status, enum: -> { MetronomeSDK::Subscription::Status }

      # @!method initialize(billing_periods:, collection_schedule:, created_at:, proration:, quantity_management_mode:, quantity_schedule:, starting_at:, subscription_rate:, id: nil, billing_cycle_config: nil, custom_credit_type_id: nil, custom_fields: nil, description: nil, ending_before: nil, fiat_credit_type_id: nil, name: nil, paid_quantity: nil, payment_gate_config: nil, product_custom_fields: nil, seat_config: nil, status: nil)
      #   Some parameter documentations has been truncated, see
      #   {MetronomeSDK::Models::Subscription} for more details.
      #
      #   @param billing_periods [MetronomeSDK::Models::Subscription::BillingPeriods] Previous, current, and next billing periods for the subscription.
      #
      #   @param collection_schedule [Symbol, MetronomeSDK::Models::Subscription::CollectionSchedule]
      #
      #   @param created_at [Time]
      #
      #   @param proration [MetronomeSDK::Models::Subscription::Proration]
      #
      #   @param quantity_management_mode [Symbol, MetronomeSDK::Models::Subscription::QuantityManagementMode] Determines how the subscription's quantity is controlled. Defaults to QUANTITY_O
      #
      #   @param quantity_schedule [Array<MetronomeSDK::Models::Subscription::QuantitySchedule>] List of quantity schedule items for the subscription. Only includes the current
      #
      #   @param starting_at [Time]
      #
      #   @param subscription_rate [MetronomeSDK::Models::Subscription::SubscriptionRate]
      #
      #   @param id [String]
      #
      #   @param billing_cycle_config [MetronomeSDK::Models::Subscription::BillingCycleConfig]
      #
      #   @param custom_credit_type_id [String] If provided, the subscription's price will be in terms of this custom pricing un
      #
      #   @param custom_fields [Hash{Symbol=>String}] Custom fields to be added eg. { "key1": "value1", "key2": "value2" }
      #
      #   @param description [String]
      #
      #   @param ending_before [Time]
      #
      #   @param fiat_credit_type_id [String]
      #
      #   @param name [String]
      #
      #   @param paid_quantity [Float]
      #
      #   @param payment_gate_config [MetronomeSDK::Models::Subscription::PaymentGateConfig]
      #
      #   @param product_custom_fields [Hash{Symbol=>String}] Custom fields from the subscription product referenced by `subscription_rate.pro
      #
      #   @param seat_config [MetronomeSDK::Models::Subscription::SeatConfig]
      #
      #   @param status [Symbol, MetronomeSDK::Models::Subscription::Status]

      # @see MetronomeSDK::Models::Subscription#billing_periods
      class BillingPeriods < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute current
        #
        #   @return [MetronomeSDK::Models::Subscription::BillingPeriods::Current, nil]
        optional :current, -> { MetronomeSDK::Subscription::BillingPeriods::Current }

        # @!attribute next_
        #
        #   @return [MetronomeSDK::Models::Subscription::BillingPeriods::Next, nil]
        optional :next_, -> { MetronomeSDK::Subscription::BillingPeriods::Next }, api_name: :next

        # @!attribute previous
        #
        #   @return [MetronomeSDK::Models::Subscription::BillingPeriods::Previous, nil]
        optional :previous, -> { MetronomeSDK::Subscription::BillingPeriods::Previous }

        # @!method initialize(current: nil, next_: nil, previous: nil)
        #   Previous, current, and next billing periods for the subscription.
        #
        #   @param current [MetronomeSDK::Models::Subscription::BillingPeriods::Current]
        #   @param next_ [MetronomeSDK::Models::Subscription::BillingPeriods::Next]
        #   @param previous [MetronomeSDK::Models::Subscription::BillingPeriods::Previous]

        # @see MetronomeSDK::Models::Subscription::BillingPeriods#current
        class Current < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute ending_before
          #
          #   @return [Time]
          required :ending_before, Time

          # @!attribute starting_at
          #
          #   @return [Time]
          required :starting_at, Time

          # @!method initialize(ending_before:, starting_at:)
          #   @param ending_before [Time]
          #   @param starting_at [Time]
        end

        # @see MetronomeSDK::Models::Subscription::BillingPeriods#next_
        class Next < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute ending_before
          #
          #   @return [Time]
          required :ending_before, Time

          # @!attribute starting_at
          #
          #   @return [Time]
          required :starting_at, Time

          # @!method initialize(ending_before:, starting_at:)
          #   @param ending_before [Time]
          #   @param starting_at [Time]
        end

        # @see MetronomeSDK::Models::Subscription::BillingPeriods#previous
        class Previous < MetronomeSDK::Internal::Type::BaseModel
          # @!attribute ending_before
          #
          #   @return [Time]
          required :ending_before, Time

          # @!attribute starting_at
          #
          #   @return [Time]
          required :starting_at, Time

          # @!method initialize(ending_before:, starting_at:)
          #   @param ending_before [Time]
          #   @param starting_at [Time]
        end
      end

      # @see MetronomeSDK::Models::Subscription#collection_schedule
      module CollectionSchedule
        extend MetronomeSDK::Internal::Type::Enum

        ADVANCE = :ADVANCE
        ARREARS = :ARREARS

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see MetronomeSDK::Models::Subscription#proration
      class Proration < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute invoice_behavior
        #
        #   @return [Symbol, MetronomeSDK::Models::Subscription::Proration::InvoiceBehavior]
        required :invoice_behavior, enum: -> { MetronomeSDK::Subscription::Proration::InvoiceBehavior }

        # @!attribute is_prorated
        #
        #   @return [Boolean]
        required :is_prorated, MetronomeSDK::Internal::Type::Boolean

        # @!attribute rounding
        #
        #   @return [MetronomeSDK::Models::Subscription::Proration::Rounding, nil]
        optional :rounding, -> { MetronomeSDK::Subscription::Proration::Rounding }

        # @!method initialize(invoice_behavior:, is_prorated:, rounding: nil)
        #   @param invoice_behavior [Symbol, MetronomeSDK::Models::Subscription::Proration::InvoiceBehavior]
        #   @param is_prorated [Boolean]
        #   @param rounding [MetronomeSDK::Models::Subscription::Proration::Rounding]

        # @see MetronomeSDK::Models::Subscription::Proration#invoice_behavior
        module InvoiceBehavior
          extend MetronomeSDK::Internal::Type::Enum

          BILL_IMMEDIATELY = :BILL_IMMEDIATELY
          BILL_ON_NEXT_COLLECTION_DATE = :BILL_ON_NEXT_COLLECTION_DATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see MetronomeSDK::Models::Subscription::Proration#rounding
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
          #   @return [Symbol, MetronomeSDK::Models::Subscription::Proration::Rounding::RoundingMethod]
          required :rounding_method, enum: -> { MetronomeSDK::Subscription::Proration::Rounding::RoundingMethod }

          # @!method initialize(decimal_places:, rounding_method:)
          #   Some parameter documentations has been truncated, see
          #   {MetronomeSDK::Models::Subscription::Proration::Rounding} for more details.
          #
          #   @param decimal_places [Float] Number of decimal places to round to. Applied directly to the stored monetary re
          #
          #   @param rounding_method [Symbol, MetronomeSDK::Models::Subscription::Proration::Rounding::RoundingMethod]

          # @see MetronomeSDK::Models::Subscription::Proration::Rounding#rounding_method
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

      # Determines how the subscription's quantity is controlled. Defaults to
      # QUANTITY_ONLY. **QUANTITY_ONLY**: The subscription quantity is specified
      # directly on the subscription. `initial_quantity` must be provided with this
      # option. Compatible with recurring commits/credits that use POOLED allocation.
      # **SEAT_BASED**: Use when you want to pass specific seat identifiers (e.g. add
      # user_123) to increment and decrement a subscription quantity, rather than
      # directly providing the quantity. You must use a **SEAT_BASED** subscription to
      # use a linked recurring credit with an allocation per seat. `seat_config` must be
      # provided with this option.
      #
      # @see MetronomeSDK::Models::Subscription#quantity_management_mode
      module QuantityManagementMode
        extend MetronomeSDK::Internal::Type::Enum

        SEAT_BASED = :SEAT_BASED
        QUANTITY_ONLY = :QUANTITY_ONLY

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class QuantitySchedule < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute quantity
        #
        #   @return [Float]
        required :quantity, Float

        # @!attribute starting_at
        #
        #   @return [Time]
        required :starting_at, Time

        # @!attribute ending_before
        #
        #   @return [Time, nil]
        optional :ending_before, Time

        # @!method initialize(quantity:, starting_at:, ending_before: nil)
        #   @param quantity [Float]
        #   @param starting_at [Time]
        #   @param ending_before [Time]
      end

      # @see MetronomeSDK::Models::Subscription#subscription_rate
      class SubscriptionRate < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute billing_frequency
        #
        #   @return [Symbol, MetronomeSDK::Models::Subscription::SubscriptionRate::BillingFrequency]
        required :billing_frequency, enum: -> { MetronomeSDK::Subscription::SubscriptionRate::BillingFrequency }

        # @!attribute product
        #
        #   @return [MetronomeSDK::Models::Subscription::SubscriptionRate::Product]
        required :product, -> { MetronomeSDK::Subscription::SubscriptionRate::Product }

        # @!method initialize(billing_frequency:, product:)
        #   @param billing_frequency [Symbol, MetronomeSDK::Models::Subscription::SubscriptionRate::BillingFrequency]
        #   @param product [MetronomeSDK::Models::Subscription::SubscriptionRate::Product]

        # @see MetronomeSDK::Models::Subscription::SubscriptionRate#billing_frequency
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

        # @see MetronomeSDK::Models::Subscription::SubscriptionRate#product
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

      # @see MetronomeSDK::Models::Subscription#billing_cycle_config
      class BillingCycleConfig < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute anchor_date
        #   The date this subscription's billing cycle is anchored to.
        #
        #   @return [Time]
        required :anchor_date, Time

        # @!attribute invoice_placement
        #   Controls whether this subscription consolidates onto usage invoices or gets its
        #   own scheduled invoice.
        #
        #   @return [Symbol, MetronomeSDK::Models::Subscription::BillingCycleConfig::InvoicePlacement]
        required :invoice_placement, enum: -> { MetronomeSDK::Subscription::BillingCycleConfig::InvoicePlacement }

        # @!method initialize(anchor_date:, invoice_placement:)
        #   Some parameter documentations has been truncated, see
        #   {MetronomeSDK::Models::Subscription::BillingCycleConfig} for more details.
        #
        #   @param anchor_date [Time] The date this subscription's billing cycle is anchored to.
        #
        #   @param invoice_placement [Symbol, MetronomeSDK::Models::Subscription::BillingCycleConfig::InvoicePlacement] Controls whether this subscription consolidates onto usage invoices or gets its

        # Controls whether this subscription consolidates onto usage invoices or gets its
        # own scheduled invoice.
        #
        # @see MetronomeSDK::Models::Subscription::BillingCycleConfig#invoice_placement
        module InvoicePlacement
          extend MetronomeSDK::Internal::Type::Enum

          ON_SCHEDULED_INVOICE = :ON_SCHEDULED_INVOICE
          ON_USAGE_INVOICE = :ON_USAGE_INVOICE

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see MetronomeSDK::Models::Subscription#payment_gate_config
      class PaymentGateConfig < MetronomeSDK::Internal::Type::BaseModel
        # @!attribute payment_gate_type
        #   Successful Stripe payment gates access to the subscription.
        #
        #   @return [Symbol, MetronomeSDK::Models::Subscription::PaymentGateConfig::PaymentGateType]
        required :payment_gate_type, enum: -> { MetronomeSDK::Subscription::PaymentGateConfig::PaymentGateType }

        # @!attribute tax_type
        #   Determines whether Stripe calculates tax for the payment-gated subscription.
        #
        #   @return [Symbol, MetronomeSDK::Models::Subscription::PaymentGateConfig::TaxType, nil]
        optional :tax_type, enum: -> { MetronomeSDK::Subscription::PaymentGateConfig::TaxType }

        # @!method initialize(payment_gate_type:, tax_type: nil)
        #   @param payment_gate_type [Symbol, MetronomeSDK::Models::Subscription::PaymentGateConfig::PaymentGateType] Successful Stripe payment gates access to the subscription.
        #
        #   @param tax_type [Symbol, MetronomeSDK::Models::Subscription::PaymentGateConfig::TaxType] Determines whether Stripe calculates tax for the payment-gated subscription.

        # Successful Stripe payment gates access to the subscription.
        #
        # @see MetronomeSDK::Models::Subscription::PaymentGateConfig#payment_gate_type
        module PaymentGateType
          extend MetronomeSDK::Internal::Type::Enum

          STRIPE = :STRIPE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Determines whether Stripe calculates tax for the payment-gated subscription.
        #
        # @see MetronomeSDK::Models::Subscription::PaymentGateConfig#tax_type
        module TaxType
          extend MetronomeSDK::Internal::Type::Enum

          NONE = :NONE
          STRIPE = :STRIPE

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see MetronomeSDK::Models::Subscription#seat_config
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
        #   {MetronomeSDK::Models::Subscription::SeatConfig} for more details.
        #
        #   @param seat_group_key [String] The property name, sent on usage events, that identifies the seat ID associated
      end

      # @see MetronomeSDK::Models::Subscription#status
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
