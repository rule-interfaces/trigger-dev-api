public import JSON
public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Waitpoints {
    public struct Token: Sendable {
        package let contract: TriggerDevContracts.API
        package let waitpointId: String
    }
}

extension `Trigger Dev`.Path.V1.Waitpoints {
    public func token(_ waitpointId: String) -> `Trigger Dev`.Path.V1.Waitpoints.Token { .init(contract: contract, waitpointId: waitpointId) }
}

extension `Trigger Dev`.Path.V1.Waitpoints.Token {
    public func complete(data: JSON? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CompleteWaitpointTokenResponse {
        try await self.contract.v1.waitpoints.tokens.complete(waitpointId: self.waitpointId, TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Complete(data: data))
    }

    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WaitpointTokenObject { try await self.contract.v1.waitpoints.tokens.get(waitpointId: self.waitpointId) }
}
