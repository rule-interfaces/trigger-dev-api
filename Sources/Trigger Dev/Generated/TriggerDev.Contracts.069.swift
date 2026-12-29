public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Waitpoints.Token {
    public struct Callback: Sendable {
        package let contract: TriggerDevContracts.API
        package let waitpointId: String
    }
}

extension TriggerDev.Path.V1.Waitpoints.Token {
    public var callback: TriggerDev.Path.V1.Waitpoints.Token.Callback { .init(contract: contract, waitpointId: waitpointId) }
}
