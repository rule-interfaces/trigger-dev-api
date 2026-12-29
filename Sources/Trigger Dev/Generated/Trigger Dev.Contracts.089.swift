public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct BulkAction: Sendable {
        package let contract: TriggerDevContracts.API
        package let bulkActionId: String
    }
}

extension `Trigger Dev`.Path.V1 {
    public func bulkAction(_ bulkActionId: String) -> `Trigger Dev`.Path.V1.BulkAction { .init(contract: contract, bulkActionId: bulkActionId) }
}

extension `Trigger Dev`.Path.V1.BulkAction {
    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.BulkActionObject { try await self.contract.v1.bulkActions.get(bulkActionId: self.bulkActionId) }

    public func abort() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.AbortBulkActionResponse { try await self.contract.v1.bulkActions.abort(bulkActionId: self.bulkActionId) }
}
