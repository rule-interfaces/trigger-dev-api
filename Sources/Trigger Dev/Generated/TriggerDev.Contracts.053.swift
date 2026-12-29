public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Query {
    public struct Schema: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1.Query {
    public var schema: TriggerDev.Path.V1.Query.Schema { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Query.Schema {
    public func get() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Query.Schema.Reply.Get { try await self.contract.v1.query.schema.get() }
}
