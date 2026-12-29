public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Deployments {
    public struct Latest: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1.Deployments {
    public var latest: TriggerDev.Path.V1.Deployments.Latest { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Deployments.Latest {
    public func get() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Deployments.Latest.Reply.Get { try await self.contract.v1.deployments.latest.get() }
}
