public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Deployment: Sendable {
        package let contract: TriggerDevContracts.API
        package let deploymentId: String
    }
}

extension TriggerDev.Path.V1 {
    public func deployment(_ deploymentId: String) -> TriggerDev.Path.V1.Deployment { .init(contract: contract, deploymentId: deploymentId) }
}

extension TriggerDev.Path.V1.Deployment {
    public func get() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Deployments.Reply.Get { try await self.contract.v1.deployments.get(deploymentId: self.deploymentId) }
}
