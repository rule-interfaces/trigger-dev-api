public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Deployment: Sendable {
        package let contract: TriggerDevContracts.API
        package let deploymentId: String
    }
}

extension `Trigger Dev`.Path.V1 {
    public func deployment(_ deploymentId: String) -> `Trigger Dev`.Path.V1.Deployment { .init(contract: contract, deploymentId: deploymentId) }
}

extension `Trigger Dev`.Path.V1.Deployment {
    public func get() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Deployments.Reply.Get { try await self.contract.v1.deployments.get(deploymentId: self.deploymentId) }
}
