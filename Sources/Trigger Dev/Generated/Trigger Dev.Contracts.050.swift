public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Deployments {
    public struct Latest: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Deployments {
    public var latest: `Trigger Dev`.Path.V1.Deployments.Latest { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Deployments.Latest {
    public func get() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Deployments.Latest.Reply.Get { try await self.contract.v1.deployments.latest.get() }
}
