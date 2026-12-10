# typed: strong

module MetronomeSDK
  module Resources
    class V1
      class Customers
        # [Customers](https://docs.metronome.com/provisioning/create-customers/) in
        # Metronome represent your users for all billing and reporting. Use these
        # endpoints to create, retrieve, update, and archive customers and their billing
        # configuration.
        class BillingConfig
          # Set the billing configuration for a given customer. This is a Plans (deprecated)
          # endpoint. New clients should implement using Contracts.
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
            ).void
          end
          def create(
            # Path param
            customer_id:,
            # Path param: The billing provider (e.g. stripe)
            billing_provider_type:,
            # Body param: The customer ID in the billing provider's system. For Azure, this is
            # the subscription ID.
            billing_provider_customer_id:,
            # Body param: Deprecated. Ignored and not stored by the server. Plans don't
            # support AWS Concurrent Agreements and don't take an AWS account ID or a License
            # ARN. To send them, use the `setCustomerBillingProviderConfigurations` endpoint
            # on contracts.
            aws_customer_account_id: nil,
            # Body param: Deprecated and ignored by the server. The customer ID comes from
            # `billing_provider_customer_id`.
            aws_customer_id: nil,
            # Body param
            aws_product_code: nil,
            # Body param
            aws_region: nil,
            # Body param: The collection method for the customer's invoices.
            stripe_collection_method: nil,
            request_options: {}
          )
          end

          # Fetch the billing configuration for the given customer. This is a Plans
          # (deprecated) endpoint. New clients should implement using Contracts.
          sig do
            params(
              customer_id: String,
              billing_provider_type:
                MetronomeSDK::V1::Customers::BillingConfigRetrieveParams::BillingProviderType::OrSymbol,
              request_options: MetronomeSDK::RequestOptions::OrHash
            ).returns(
              MetronomeSDK::Models::V1::Customers::BillingConfigRetrieveResponse
            )
          end
          def retrieve(
            customer_id:,
            # The billing provider (e.g. stripe)
            billing_provider_type:,
            request_options: {}
          )
          end

          # Delete the billing configuration for a given customer. Note: this is unsupported
          # for Azure and AWS Marketplace customers. This is a Plans (deprecated) endpoint.
          # New clients should implement using Contracts.
          sig do
            params(
              customer_id: String,
              billing_provider_type:
                MetronomeSDK::V1::Customers::BillingConfigDeleteParams::BillingProviderType::OrSymbol,
              request_options: MetronomeSDK::RequestOptions::OrHash
            ).void
          end
          def delete(
            customer_id:,
            # The billing provider (e.g. stripe)
            billing_provider_type:,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: MetronomeSDK::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
