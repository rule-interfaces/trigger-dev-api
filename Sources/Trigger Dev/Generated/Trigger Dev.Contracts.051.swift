public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Deployments {
    public struct SkewProtectionThreshold: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Deployments {
    public var skewProtectionThreshold: `Trigger Dev`.Path.V1.Deployments.SkewProtectionThreshold { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Deployments.SkewProtectionThreshold {
    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SkewProtectionThresholdState { try await self.contract.v1.deployments.skewProtectionThreshold.get() }

    public func replace(version: String, task: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SkewProtectionThresholdState {
        try await self.contract.v1.deployments.skewProtectionThreshold.replace(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request.Replace(version: version, task: task))
    }

    public func delete(task: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SkewProtectionThresholdState {
        try await self.contract.v1.deployments.skewProtectionThreshold.delete(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request.DeleteQuery(task: task))
    }
}
