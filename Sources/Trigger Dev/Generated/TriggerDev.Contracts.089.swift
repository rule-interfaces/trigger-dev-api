public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct BulkAction: Sendable {
        package let contract: TriggerDevContracts.API
        package let bulkActionId: String
    }
}

extension TriggerDev.Path.V1 {
    public func bulkAction(_ bulkActionId: String) -> TriggerDev.Path.V1.BulkAction { .init(contract: contract, bulkActionId: bulkActionId) }
}

extension TriggerDev.Path.V1.BulkAction {
    public func get() async throws(TriggerDev.Failure) -> TriggerDev.BulkActionObject { try await self.contract.v1.bulkActions.get(bulkActionId: self.bulkActionId) }

    public func abort() async throws(TriggerDev.Failure) -> TriggerDev.AbortBulkActionResponse { try await self.contract.v1.bulkActions.abort(bulkActionId: self.bulkActionId) }
}
