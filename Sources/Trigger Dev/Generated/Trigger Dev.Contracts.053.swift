public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Query {
    public struct Schema: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Query {
    public var schema: `Trigger Dev`.Path.V1.Query.Schema { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Query.Schema {
    public func get() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Query.Schema.Reply.Get { try await self.contract.v1.query.schema.get() }
}
