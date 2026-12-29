public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Deployments {
    public struct SkewProtectionThreshold: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1.Deployments {
    public var skewProtectionThreshold: TriggerDev.Path.V1.Deployments.SkewProtectionThreshold { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Deployments.SkewProtectionThreshold {
    public func get() async throws(TriggerDev.Failure) -> TriggerDev.SkewProtectionThresholdState { try await self.contract.v1.deployments.skewProtectionThreshold.get() }

    public func replace(version: String, task: String? = nil) async throws(TriggerDev.Failure) -> TriggerDev.SkewProtectionThresholdState {
        try await self.contract.v1.deployments.skewProtectionThreshold.replace(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request.Replace(version: version, task: task))
    }

    public func delete(task: String? = nil) async throws(TriggerDev.Failure) -> TriggerDev.SkewProtectionThresholdState {
        try await self.contract.v1.deployments.skewProtectionThreshold.delete(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request.DeleteQuery(task: task))
    }
}
