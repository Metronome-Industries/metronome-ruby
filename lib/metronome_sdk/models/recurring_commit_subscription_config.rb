# frozen_string_literal: true

module MetronomeSDK
  module Models
    class RecurringCommitSubscriptionConfig < MetronomeSDK::Internal::Type::BaseModel
      # @!attribute allocation
      #
      #   @return [Symbol, MetronomeSDK::Models::RecurringCommitSubscriptionConfig::Allocation]
      required :allocation, enum: -> { MetronomeSDK::RecurringCommitSubscriptionConfig::Allocation }

      # @!attribute apply_seat_increase_config
      #
      #   @return [MetronomeSDK::Models::RecurringCommitSubscriptionConfig::ApplySeatIncreaseConfig]
      required :apply_seat_increase_config,
               -> { MetronomeSDK::RecurringCommitSubscriptionConfig::ApplySeatIncreaseConfig }

      # @!attribute subscription_id
      #
      #   @return [String]
      required :subscription_id, String

      # @!attribute access_policy
      #   Controls when a customer can access recurring commit or credit child balances
      #   when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
      #   each balance after payment for its billing period.
      #   `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
      #   payment.
      #
      #   @return [Symbol, MetronomeSDK::Models::RecurringCommitSubscriptionConfig::AccessPolicy, nil]
      optional :access_policy, enum: -> { MetronomeSDK::RecurringCommitSubscriptionConfig::AccessPolicy }

      # @!method initialize(allocation:, apply_seat_increase_config:, subscription_id:, access_policy: nil)
      #   Some parameter documentations has been truncated, see
      #   {MetronomeSDK::Models::RecurringCommitSubscriptionConfig} for more details.
      #
      #   @param allocation [Symbol, MetronomeSDK::Models::RecurringCommitSubscriptionConfig::Allocation]
      #
      #   @param apply_seat_increase_config [MetronomeSDK::Models::RecurringCommitSubscriptionConfig::ApplySeatIncreaseConfig]
      #
      #   @param subscription_id [String]
      #
      #   @param access_policy [Symbol, MetronomeSDK::Models::RecurringCommitSubscriptionConfig::AccessPolicy] Controls when a customer can access recurring commit or credit child balances wh

      # @see MetronomeSDK::Models::RecurringCommitSubscriptionConfig#allocation
      module Allocation
        extend MetronomeSDK::Internal::Type::Enum

        INDIVIDUAL = :INDIVIDUAL
        POOLED = :POOLED

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see MetronomeSDK::Models::RecurringCommitSubscriptionConfig#apply_seat_increase_config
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
      # when the attached subscription is payment-gated. `BILLING_PERIOD_PAID` releases
      # each balance after payment for its billing period.
      # `INITIAL_BILLING_PERIOD_PAID_ONLY` releases all balances after the first
      # payment.
      #
      # @see MetronomeSDK::Models::RecurringCommitSubscriptionConfig#access_policy
      module AccessPolicy
        extend MetronomeSDK::Internal::Type::Enum

        BILLING_PERIOD_PAID = :BILLING_PERIOD_PAID
        INITIAL_BILLING_PERIOD_PAID_ONLY = :INITIAL_BILLING_PERIOD_PAID_ONLY

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
