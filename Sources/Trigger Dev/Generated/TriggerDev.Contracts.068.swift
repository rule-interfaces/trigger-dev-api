public import JSON
public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Waitpoints {
    public struct Token: Sendable {
        package let contract: TriggerDevContracts.API
        package let waitpointId: String
    }
}

extension TriggerDev.Path.V1.Waitpoints {
    public func token(_ waitpointId: String) -> TriggerDev.Path.V1.Waitpoints.Token { .init(contract: contract, waitpointId: waitpointId) }
}

extension TriggerDev.Path.V1.Waitpoints.Token {
    public func complete(data: JSON? = nil) async throws(TriggerDev.Failure) -> TriggerDev.CompleteWaitpointTokenResponse {
        try await self.contract.v1.waitpoints.tokens.complete(waitpointId: self.waitpointId, TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Complete(data: data))
    }

    public func get() async throws(TriggerDev.Failure) -> TriggerDev.WaitpointTokenObject { try await self.contract.v1.waitpoints.tokens.get(waitpointId: self.waitpointId) }
}
