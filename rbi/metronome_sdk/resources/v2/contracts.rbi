# typed: strong

module MetronomeSDK
  module Resources
    class V2
      class Contracts
        # Gets the details for a specific contract, including contract term, rate card
        # information, credits and commits, and more.
        #
        # ### Use this endpoint to:
        #
        # - Check the duration of a customer's current contract
        # - Get details on contract terms, including access schedule amounts for
        #   commitments and credits
        # - Understand the state of a contract at a past time. As you can evolve the terms
        #   of a contract over time through editing, use the `as_of_date` parameter to
        #   view the full contract configuration as of that point in time.
        #
        # ### Usage guidelines:
        #
        # - Optionally, use the `include_balance` and `include_ledger` fields to include
        #   balances and ledgers in the credit and commit responses. Using these fields
        #   will cause the query to be slower.
        sig do
          params(
            contract_id: String,
            customer_id: String,
            as_of_date: Time,
            include_balance: T::Boolean,
            include_ledgers: T::Boolean,
            request_options: MetronomeSDK::RequestOptions::OrHash
          ).returns(MetronomeSDK::Models::V2::ContractRetrieveResponse)
        end
        def retrieve(
          contract_id:,
          customer_id:,
          # Optional RFC 3339 timestamp. Return the contract as of this date. Cannot be used
          # with include_ledgers parameter.
          as_of_date: nil,
          # Include the balance of credits and commits in the response. Setting this flag
          # may cause the query to be slower.
          include_balance: nil,
          # Include commit/credit ledgers in the response. Setting this flag may cause the
          # query to be slower. Cannot be used with as_of_date parameter.
          include_ledgers: nil,
          request_options: {}
        )
        end

        # For a given customer, lists a page of their contracts in chronological order.
        #
        # ### Use this endpoint to:
        #
        # - Check if a customer is provisioned with any contract, and at which tier
        # - Check the duration and terms of a customer's current contract
        # - Power a page in your end customer experience that shows the customer's history
        #   of tiers (e.g. this customer started out on the Pro Plan, then downgraded to
        #   the Starter plan).
        #
        # ### Usage guidelines:
        #
        # Use the `starting_at`, `covering_date`, and `include_archived` parameters to
        # filter the list of returned contracts. For example, to list only currently
        # active contracts, pass `covering_date` equal to the current time.
        #
        # Results are limited to 20 contracts per page. When the response includes a
        # non-null `cursor`, pass it back as the `cursor` parameter to fetch the next
        # page.
        sig do
          params(
            customer_id: String,
            covering_date: Time,
            cursor: String,
            include_archived: T::Boolean,
            include_balance: T::Boolean,
            include_ledgers: T::Boolean,
            limit: Float,
            starting_at: Time,
            request_options: MetronomeSDK::RequestOptions::OrHash
          ).returns(
            MetronomeSDK::Internal::BodyCursorPageCursorField[
              MetronomeSDK::ContractV2
            ]
          )
        end
        def list(
          customer_id:,
          # Optional RFC 3339 timestamp. Only include contracts active on the provided date.
          # This cannot be provided if starting_at filter is provided.
          covering_date: nil,
          # Cursor from a previous response to fetch the next page of contracts.
          cursor: nil,
          # Include archived contracts in the response.
          include_archived: nil,
          # Include the balance of credits and commits in the response. Setting this flag
          # may cause the response to be slower.
          include_balance: nil,
          # Include commit/credit ledgers in the response. Setting this flag may cause the
          # response to be slower.
          include_ledgers: nil,
          # Max number of contracts to return per page. Range: 1-20. Default: 20.
          limit: nil,
          # Optional RFC 3339 timestamp. Only include contracts that started on or after
          # this date. This cannot be provided if covering_date filter is provided.
          starting_at: nil,
          request_options: {}
        )
        end

        # The ability to edit a contract helps you react quickly to the needs of your
        # customers and your business.
        #
        # ### Use this endpoint to:
        #
        # - Encode mid-term commitment and discount changes
        # - Fix configuration mistakes and easily roll back packaging changes
        #
        # ### Key response fields:
        #
        # - The `id` of the edit
        # - Complete edit details. For example, if you edited the contract to add new
        #   overrides and credits, you will receive the IDs of those overrides and credits
        #   in the response.
        #
        # ### Usage guidelines:
        #
        # - When you edit a contract, any draft invoices update immediately to reflect
        #   that edit. Finalized invoices remain unchanged - you must void and regenerate
        #   them in the UI or API to reflect the edit.
        # - Contract editing must be enabled to use this endpoint. Contact us via the
        #   [Metronome support portal](https://app.metronome.com/support) to learn more.
        sig do
          params(
            contract_id: String,
            customer_id: String,
            add_billing_provider_configuration_update:
              MetronomeSDK::V2::ContractEditParams::AddBillingProviderConfigurationUpdate::OrHash,
            add_commits:
              T::Array[MetronomeSDK::V2::ContractEditParams::AddCommit::OrHash],
            add_credits:
              T::Array[MetronomeSDK::V2::ContractEditParams::AddCredit::OrHash],
            add_discounts:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddDiscount::OrHash
              ],
            add_overrides:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddOverride::OrHash
              ],
            add_prepaid_balance_threshold_configuration:
              MetronomeSDK::PrepaidBalanceThresholdConfigurationV2::OrHash,
            add_professional_services:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddProfessionalService::OrHash
              ],
            add_recurring_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddRecurringCommit::OrHash
              ],
            add_recurring_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddRecurringCredit::OrHash
              ],
            add_reseller_royalties:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddResellerRoyalty::OrHash
              ],
            add_revenue_system_configuration_update:
              MetronomeSDK::V2::ContractEditParams::AddRevenueSystemConfigurationUpdate::OrHash,
            add_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddScheduledCharge::OrHash
              ],
            add_spend_threshold_configuration:
              MetronomeSDK::SpendThresholdConfigurationV2::OrHash,
            add_spend_trackers:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddSpendTracker::OrHash
              ],
            add_subscriptions:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::AddSubscription::OrHash
              ],
            allow_contract_ending_before_finalized_invoice: T::Boolean,
            allow_subhour_alignment: T::Boolean,
            archive_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveCommit::OrHash
              ],
            archive_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveCredit::OrHash
              ],
            archive_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::ArchiveScheduledCharge::OrHash
              ],
            archive_spend_trackers: T::Array[String],
            remove_overrides:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::RemoveOverride::OrHash
              ],
            uniqueness_key: String,
            update_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateCommit::OrHash
              ],
            update_contract_end_date: T.nilable(Time),
            update_contract_name: T.nilable(String),
            update_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateCredit::OrHash
              ],
            update_net_payment_terms_days: T.nilable(Float),
            update_prepaid_balance_threshold_configuration:
              MetronomeSDK::V2::ContractEditParams::UpdatePrepaidBalanceThresholdConfiguration::OrHash,
            update_recurring_commits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCommit::OrHash
              ],
            update_recurring_credits:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateRecurringCredit::OrHash
              ],
            update_scheduled_charges:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateScheduledCharge::OrHash
              ],
            update_spend_threshold_configuration:
              MetronomeSDK::V2::ContractEditParams::UpdateSpendThresholdConfiguration::OrHash,
            update_subscriptions:
              T::Array[
                MetronomeSDK::V2::ContractEditParams::UpdateSubscription::OrHash
              ],
            request_options: MetronomeSDK::RequestOptions::OrHash
          ).returns(MetronomeSDK::Models::V2::ContractEditResponse)
        end
        def edit(
          # ID of the contract being edited
          contract_id:,
          # ID of the customer whose contract is being edited
          customer_id:,
          # Update the billing provider configuration on the contract.
          add_billing_provider_configuration_update: nil,
          add_commits: nil,
          add_credits: nil,
          add_discounts: nil,
          add_overrides: nil,
          add_prepaid_balance_threshold_configuration: nil,
          # This field's availability is dependent on your client's configuration.
          add_professional_services: nil,
          add_recurring_commits: nil,
          add_recurring_credits: nil,
          add_reseller_royalties: nil,
          # Update the revenue system configuration on the contract. Currently only supports
          # adding a revenue system configuration to a contract that does not already have
          # one.
          add_revenue_system_configuration_update: nil,
          add_scheduled_charges: nil,
          add_spend_threshold_configuration: nil,
          # Spend trackers to add to this contract. Aliases must be unique within a
          # contract.
          add_spend_trackers: nil,
          # Optional list of
          # [subscriptions](https://docs.metronome.com/manage-product-access/create-subscription/)
          # to add to the contract.
          add_subscriptions: nil,
          # If true, allows setting the contract end date earlier than the end_timestamp of
          # existing finalized invoices. Finalized invoices will be unchanged; if you want
          # to incorporate the new end date, you can void and regenerate finalized usage
          # invoices. Defaults to true.
          allow_contract_ending_before_finalized_invoice: nil,
          # If true, `update_contract_end_date` may fall off an hour boundary (e.g. 1:30
          # instead of 1:00). Defaults to false, which requires it to be on an hour
          # boundary.
          allow_subhour_alignment: nil,
          # IDs of commits to archive
          archive_commits: nil,
          # IDs of credits to archive
          archive_credits: nil,
          # IDs of scheduled charges to archive
          archive_scheduled_charges: nil,
          # Aliases of spend trackers to archive.
          archive_spend_trackers: nil,
          # IDs of overrides to remove
          remove_overrides: nil,
          # Optional uniqueness key to prevent duplicate contract edits.
          uniqueness_key: nil,
          update_commits: nil,
          # RFC 3339 timestamp indicating when the contract will end (exclusive).
          update_contract_end_date: nil,
          # Value to update the contract name to. If not provided, the contract name will
          # remain unchanged.
          update_contract_name: nil,
          update_credits: nil,
          # Number of days after issuance of invoice after which the invoice is due (e.g.
          # Net 30).
          update_net_payment_terms_days: nil,
          update_prepaid_balance_threshold_configuration: nil,
          # Edits to these recurring commits will only affect commits whose access schedules
          # has not started. Expired commits, and commits with an active access schedule
          # will remain unchanged.
          update_recurring_commits: nil,
          # Edits to these recurring credits will only affect credits whose access schedules
          # has not started. Expired credits, and credits with an active access schedule
          # will remain unchanged.
          update_recurring_credits: nil,
          update_scheduled_charges: nil,
          update_spend_threshold_configuration: nil,
          # Optional list of subscriptions to update.
          update_subscriptions: nil,
          request_options: {}
        )
        end

        # Edit specific details for a contract-level or customer-level commit. Use this
        # endpoint to modify individual commit access schedules, invoice schedules,
        # applicable products, invoicing contracts, or other fields.
        #
        # ### Usage guidelines:
        #
        # - As with all edits in Metronome, draft invoices will reflect the edit
        #   immediately, while finalized invoices are untouched unless voided and
        #   regenerated.
        # - If a commit's invoice schedule item is associated with a finalized invoice,
        #   you cannot remove or update the invoice schedule item.
        # - If a commit's invoice schedule item is associated with a voided invoice, you
        #   cannot remove the invoice schedule item.
        # - You cannot remove an commit access schedule segment that was applied to a
        #   finalized invoice. You can void the invoice beforehand and then remove the
        #   access schedule segment.
        sig do
          params(
            commit_id: String,
            customer_id: String,
            access_schedule:
              MetronomeSDK::V2::ContractEditCommitParams::AccessSchedule::OrHash,
            applicable_contract_ids: T.nilable(T::Array[String]),
            applicable_product_ids: T.nilable(T::Array[String]),
            applicable_product_tags: T.nilable(T::Array[String]),
            description: String,
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash,
            invoice_contract_id: String,
            invoice_schedule:
              MetronomeSDK::V2::ContractEditCommitParams::InvoiceSchedule::OrHash,
            name: String,
            priority: T.nilable(Float),
            product_id: String,
            rate_type:
              MetronomeSDK::V2::ContractEditCommitParams::RateType::OrSymbol,
            specifiers:
              T.nilable(T::Array[MetronomeSDK::CommitSpecifierInput::OrHash]),
            request_options: MetronomeSDK::RequestOptions::OrHash
          ).returns(MetronomeSDK::Models::V2::ContractEditCommitResponse)
        end
        def edit_commit(
          # ID of the commit to edit
          commit_id:,
          # ID of the customer whose commit is being edited
          customer_id:,
          access_schedule: nil,
          # Which contracts the customer-level commit applies to. If set to null, the commit
          # applies to all of the customer's contracts. This field cannot be edited for
          # POSTPAID commits or contract-level commits.
          applicable_contract_ids: nil,
          # Which products the commit applies to. If applicable_product_ids,
          # applicable_product_tags or specifiers are not provided, the commit applies to
          # all products.
          applicable_product_ids: nil,
          # Which tags the commit applies to. If applicable_product_ids,
          # applicable_product_tags or specifiers are not provided, the commit applies to
          # all products.
          applicable_product_tags: nil,
          # Updated description for the commit
          description: nil,
          # Optional configuration for commit hierarchy access control
          hierarchy_configuration: nil,
          # ID of contract to use for invoicing
          invoice_contract_id: nil,
          invoice_schedule: nil,
          # Updated name for the commit
          name: nil,
          # If multiple commits are applicable, the one with the lower priority will apply
          # first. To consume credits and commits in earliest-expiration-first order, see
          # [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
          priority: nil,
          product_id: nil,
          # If provided, updates the commit to use the specified rate type for current and
          # future invoices. Previously finalized invoices will need to be voided and
          # regenerated to reflect the rate type change.
          rate_type: nil,
          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown. This field cannot
          # be used together with `applicable_product_ids` or `applicable_product_tags`.
          # Instead, to target usage by product or product tag, pass those values in the
          # body of `specifiers`.
          specifiers: nil,
          request_options: {}
        )
        end

        # Edit details for a contract-level or customer-level credit.
        #
        # ### Use this endpoint to:
        #
        # - Extend the duration or the amount of an existing free credit like a trial
        # - Modify individual credit access schedules, applicable products, priority, or
        #   other fields.
        #
        # ### Usage guidelines:
        #
        # - As with all edits in Metronome, draft invoices will reflect the edit
        #   immediately, while finalized invoices are untouched unless voided and
        #   regenerated.
        # - You cannot remove an access schedule segment that was applied to a finalized
        #   invoice. You can void the invoice beforehand and then remove the access
        #   schedule segment.
        sig do
          params(
            credit_id: String,
            customer_id: String,
            access_schedule:
              MetronomeSDK::V2::ContractEditCreditParams::AccessSchedule::OrHash,
            applicable_contract_ids: T.nilable(T::Array[String]),
            applicable_product_ids: T.nilable(T::Array[String]),
            applicable_product_tags: T.nilable(T::Array[String]),
            description: String,
            hierarchy_configuration:
              MetronomeSDK::CommitHierarchyConfiguration::OrHash,
            name: String,
            priority: T.nilable(Float),
            product_id: String,
            rate_type:
              MetronomeSDK::V2::ContractEditCreditParams::RateType::OrSymbol,
            specifiers:
              T.nilable(T::Array[MetronomeSDK::CommitSpecifierInput::OrHash]),
            request_options: MetronomeSDK::RequestOptions::OrHash
          ).returns(MetronomeSDK::Models::V2::ContractEditCreditResponse)
        end
        def edit_credit(
          # ID of the credit to edit
          credit_id:,
          # ID of the customer whose credit is being edited
          customer_id:,
          access_schedule: nil,
          # Which contracts the customer-level credit applies to. If set to null, the credit
          # applies to all of the customer's contracts. This field cannot be set on a
          # contract-level credit.
          applicable_contract_ids: nil,
          # Which products the credit applies to. If both applicable_product_ids and
          # applicable_product_tags are not provided, the credit applies to all products.
          applicable_product_ids: nil,
          # Which tags the credit applies to. If both applicable_product_ids and
          # applicable_product_tags are not provided, the credit applies to all products.
          applicable_product_tags: nil,
          # Updated description for the credit
          description: nil,
          # Optional configuration for credit hierarchy access control
          hierarchy_configuration: nil,
          # Updated name for the credit
          name: nil,
          # If multiple commits are applicable, the one with the lower priority will apply
          # first. To consume credits and commits in earliest-expiration-first order, see
          # [Controlling the order credits are consumed](https://docs.metronome.com/guides/pricing-packaging/apply-credits-and-commits/prioritization-rules#controlling-the-order-credits-are-consumed).
          priority: nil,
          product_id: nil,
          # If provided, updates the credit to use the specified rate type for current and
          # future invoices. Previously finalized invoices will need to be voided and
          # regenerated to reflect the rate type change.
          rate_type: nil,
          # List of filters that determine what kind of customer usage draws down a commit
          # or credit. A customer's usage needs to meet the condition of at least one of the
          # specifiers to contribute to a commit's or credit's drawdown. This field cannot
          # be used together with `applicable_product_ids` or `applicable_product_tags`.
          # Instead, to target usage by product or product tag, pass those values in the
          # body of `specifiers`.
          specifiers: nil,
          request_options: {}
        )
        end

        # List all the edits made to a contract over time. In Metronome, you can edit a
        # contract at any point after it's created to fix mistakes or reflect changes in
        # terms. Metronome stores a full history of all edits that were ever made to a
        # contract, whether through the UI, `editContract` endpoint, or other endpoints
        # like `updateContractEndDate`.
        #
        # ### Use this endpoint to:
        #
        # - Understand what changes were made to a contract, when, and by who
        #
        # ### Key response fields:
        #
        # - An array of every edit ever made to the contract
        # - Details on each individual edit - for example showing that in one edit, a user
        #   added two discounts and incremented a subscription quantity.
        sig do
          params(
            contract_id: String,
            customer_id: String,
            request_options: MetronomeSDK::RequestOptions::OrHash
          ).returns(MetronomeSDK::Models::V2::ContractGetEditHistoryResponse)
        end
        def get_edit_history(contract_id:, customer_id:, request_options: {})
        end

        # @api private
        sig { params(client: MetronomeSDK::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
