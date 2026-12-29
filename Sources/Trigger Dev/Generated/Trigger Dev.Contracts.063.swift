public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Queues: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var queues: `Trigger Dev`.Path.V1.Queues { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Queues {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListQueuesResult {
        try await self.contract.v1.queues.list(TriggerDevContracts.API.V1.Queues.Request.ListQuery(page: page, perPage: perPage))
    }
}
