public import JSON
public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Waitpoints.Token {
    public struct CallbackStep: Sendable {
        package let contract: TriggerDevContracts.API
        package let waitpointId: String
        package let callbackHash: String
    }
}

extension `Trigger Dev`.Path.V1.Waitpoints.Token {
    public func callback(_ callbackHash: String) -> `Trigger Dev`.Path.V1.Waitpoints.Token.CallbackStep { .init(contract: contract, waitpointId: waitpointId, callbackHash: callbackHash) }
}

extension `Trigger Dev`.Path.V1.Waitpoints.Token.CallbackStep {
    public func complete(_ request: JSON) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CompleteWaitpointTokenResponse {
        try await self.contract.v1.waitpoints.tokens.callback.complete(waitpointId: self.waitpointId, callbackHash: self.callbackHash, request)
    }
}
