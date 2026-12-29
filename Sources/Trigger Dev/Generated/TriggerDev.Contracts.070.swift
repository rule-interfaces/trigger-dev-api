public import JSON
public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Waitpoints.Token {
    public struct CallbackStep: Sendable {
        package let contract: TriggerDevContracts.API
        package let waitpointId: String
        package let callbackHash: String
    }
}

extension TriggerDev.Path.V1.Waitpoints.Token {
    public func callback(_ callbackHash: String) -> TriggerDev.Path.V1.Waitpoints.Token.CallbackStep { .init(contract: contract, waitpointId: waitpointId, callbackHash: callbackHash) }
}

extension TriggerDev.Path.V1.Waitpoints.Token.CallbackStep {
    public func complete(_ request: JSON) async throws(TriggerDev.Failure) -> TriggerDev.CompleteWaitpointTokenResponse {
        try await self.contract.v1.waitpoints.tokens.callback.complete(waitpointId: self.waitpointId, callbackHash: self.callbackHash, request)
    }
}
