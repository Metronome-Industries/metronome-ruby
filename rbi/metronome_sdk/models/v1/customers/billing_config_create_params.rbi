# typed: strong

module MetronomeSDK
  module Models
    module V1
      module Customers
        class BillingConfigCreateParams < MetronomeSDK::Internal::Type::BaseModel
          extend MetronomeSDK::Internal::Type::RequestParameters::Converter
          include MetronomeSDK::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                MetronomeSDK::V1::Customers::BillingConfigCreateParams,
                MetronomeSDK::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :customer_id

          sig do
            returns(
              MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::OrSymbol
            )
          end
          attr_accessor :billing_provider_type

          # The customer ID in the billing provider's system. For Azure, this is the
          # subscription ID.
          sig { returns(String) }
          attr_accessor :billing_provider_customer_id

          # Deprecated. Ignored and not stored by the server. Plans don't support AWS
          # Concurrent Agreements and don't take an AWS account ID or a License ARN. To send
          # them, use the `setCustomerBillingProviderConfigurations` endpoint on contracts.
          sig { returns(T.nilable(String)) }
          attr_reader :aws_customer_account_id

          sig { params(aws_customer_account_id: String).void }
          attr_writer :aws_customer_account_id

          # Deprecated and ignored by the server. The customer ID comes from
          # `billing_provider_customer_id`.
          sig { returns(T.nilable(String)) }
          attr_reader :aws_customer_id

          sig { params(aws_customer_id: String).void }
          attr_writer :aws_customer_id

          sig { returns(T.nilable(String)) }
          attr_reader :aws_product_code

          sig { params(aws_product_code: String).void }
          attr_writer :aws_product_code

          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::OrSymbol
              )
            )
          end
          attr_reader :aws_region

          sig do
            params(
              aws_region:
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::OrSymbol
            ).void
          end
          attr_writer :aws_region

          # The collection method for the customer's invoices.
          sig do
            returns(
              T.nilable(
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::StripeCollectionMethod::OrSymbol
              )
            )
          end
          attr_reader :stripe_collection_method

          sig do
            params(
              stripe_collection_method:
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::StripeCollectionMethod::OrSymbol
            ).void
          end
          attr_writer :stripe_collection_method

          sig do
            params(
              customer_id: String,
              billing_provider_type:
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::OrSymbol,
              billing_provider_customer_id: String,
              aws_customer_account_id: String,
              aws_customer_id: String,
              aws_product_code: String,
              aws_region:
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::OrSymbol,
              stripe_collection_method:
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::StripeCollectionMethod::OrSymbol,
              request_options: MetronomeSDK::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            customer_id:,
            billing_provider_type:,
            # The customer ID in the billing provider's system. For Azure, this is the
            # subscription ID.
            billing_provider_customer_id:,
            # Deprecated. Ignored and not stored by the server. Plans don't support AWS
            # Concurrent Agreements and don't take an AWS account ID or a License ARN. To send
            # them, use the `setCustomerBillingProviderConfigurations` endpoint on contracts.
            aws_customer_account_id: nil,
            # Deprecated and ignored by the server. The customer ID comes from
            # `billing_provider_customer_id`.
            aws_customer_id: nil,
            aws_product_code: nil,
            aws_region: nil,
            # The collection method for the customer's invoices.
            stripe_collection_method: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                customer_id: String,
                billing_provider_type:
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::OrSymbol,
                billing_provider_customer_id: String,
                aws_customer_account_id: String,
                aws_customer_id: String,
                aws_product_code: String,
                aws_region:
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::OrSymbol,
                stripe_collection_method:
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::StripeCollectionMethod::OrSymbol,
                request_options: MetronomeSDK::RequestOptions
              }
            )
          end
          def to_hash
          end

          module BillingProviderType
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AWS_MARKETPLACE =
              T.let(
                :aws_marketplace,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )
            STRIPE =
              T.let(
                :stripe,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )
            NETSUITE =
              T.let(
                :netsuite,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )
            CUSTOM =
              T.let(
                :custom,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )
            AZURE_MARKETPLACE =
              T.let(
                :azure_marketplace,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )
            QUICKBOOKS_ONLINE =
              T.let(
                :quickbooks_online,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )
            WORKDAY =
              T.let(
                :workday,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )
            GCP_MARKETPLACE =
              T.let(
                :gcp_marketplace,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )
            METRONOME =
              T.let(
                :metronome,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::BillingProviderType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module AwsRegion
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AF_SOUTH_1 =
              T.let(
                :"af-south-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            AP_EAST_1 =
              T.let(
                :"ap-east-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            AP_NORTHEAST_1 =
              T.let(
                :"ap-northeast-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            AP_NORTHEAST_2 =
              T.let(
                :"ap-northeast-2",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            AP_NORTHEAST_3 =
              T.let(
                :"ap-northeast-3",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            AP_SOUTH_1 =
              T.let(
                :"ap-south-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            AP_SOUTHEAST_1 =
              T.let(
                :"ap-southeast-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            AP_SOUTHEAST_2 =
              T.let(
                :"ap-southeast-2",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            CA_CENTRAL_1 =
              T.let(
                :"ca-central-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            CN_NORTH_1 =
              T.let(
                :"cn-north-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            CN_NORTHWEST_1 =
              T.let(
                :"cn-northwest-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            EU_CENTRAL_1 =
              T.let(
                :"eu-central-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            EU_NORTH_1 =
              T.let(
                :"eu-north-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            EU_SOUTH_1 =
              T.let(
                :"eu-south-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            EU_WEST_1 =
              T.let(
                :"eu-west-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            EU_WEST_2 =
              T.let(
                :"eu-west-2",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            EU_WEST_3 =
              T.let(
                :"eu-west-3",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            ME_SOUTH_1 =
              T.let(
                :"me-south-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            SA_EAST_1 =
              T.let(
                :"sa-east-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            US_EAST_1 =
              T.let(
                :"us-east-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            US_EAST_2 =
              T.let(
                :"us-east-2",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            US_GOV_EAST_1 =
              T.let(
                :"us-gov-east-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            US_GOV_WEST_1 =
              T.let(
                :"us-gov-west-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            US_WEST_1 =
              T.let(
                :"us-west-1",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )
            US_WEST_2 =
              T.let(
                :"us-west-2",
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::AwsRegion::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The collection method for the customer's invoices.
          module StripeCollectionMethod
            extend MetronomeSDK::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::StripeCollectionMethod
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CHARGE_AUTOMATICALLY =
              T.let(
                :charge_automatically,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::StripeCollectionMethod::TaggedSymbol
              )
            SEND_INVOICE =
              T.let(
                :send_invoice,
                MetronomeSDK::V1::Customers::BillingConfigCreateParams::StripeCollectionMethod::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  MetronomeSDK::V1::Customers::BillingConfigCreateParams::StripeCollectionMethod::TaggedSymbol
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
