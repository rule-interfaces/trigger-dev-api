public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Version: Sendable {
        package let contract: TriggerDevContracts.API
        package let version: String
    }
}

extension `Trigger Dev`.Path.V1 {
    public func version(_ version: String) -> `Trigger Dev`.Path.V1.Version { .init(contract: contract, version: version) }
}

extension `Trigger Dev`.Path.V1.Version {
    public func promote() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Deployments.Reply.Promote { try await self.contract.v1.deployments.promote(version: self.version) }
}
