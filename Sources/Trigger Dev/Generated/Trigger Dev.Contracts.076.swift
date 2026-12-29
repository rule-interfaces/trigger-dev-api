public import Coder
public import IETF_RFC_3339
public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Webhooks {
    public struct Deliveries: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Webhooks {
    public var deliveries: `Trigger Dev`.Path.V1.Webhooks.Deliveries { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Webhooks.Deliveries {
    public func list(
        pageSize: Int64? = nil,
        pageAfter: String? = nil,
        pageBefore: String? = nil,
        filterEndpoint: String? = nil,
        filterStatus: String? = nil,
        filterPeriod: String? = nil,
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListWebhookDeliveriesResult {
        try await self.contract.v1.webhooks.deliveries.list(
            TriggerDevContracts.API.V1.Webhooks.Deliveries.Request.ListQuery(
                pageSize: pageSize,
                pageAfter: pageAfter,
                pageBefore: pageBefore,
                filterEndpoint: filterEndpoint,
                filterStatus: filterStatus,
                filterPeriod: filterPeriod,
                filterFrom: filterFrom,
                filterTo: filterTo
            )
        )
    }
}
