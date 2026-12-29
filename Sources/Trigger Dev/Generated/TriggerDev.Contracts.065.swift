public import Trigger_Dev_Types

extension TriggerDev.Path.V1.ConcurrencyLimits {
    public struct Item: Sendable {
        package let contract: TriggerDevContracts.API
        package let name: String
    }
}

extension TriggerDev.Path.V1.ConcurrencyLimits {
    public func callAsFunction(_ name: String) -> TriggerDev.Path.V1.ConcurrencyLimits.Item { .init(contract: contract, name: name) }
}

extension TriggerDev.Path.V1.ConcurrencyLimits.Item {
    public func get(concurrencyKey: String? = nil) async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Get {
        try await self.contract.v1.concurrencyLimits.get(name: self.name, TriggerDevContracts.API.V1.ConcurrencyLimits.Request.GetQuery(concurrencyKey: concurrencyKey))
    }

    public func override(_ request: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody) async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Override {
        try await self.contract.v1.concurrencyLimits.override(name: self.name, request)
    }

    public func pause(action: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Pause.Action) async throws(TriggerDev.Failure) -> TriggerDev.ConcurrencyLimitObject {
        try await self.contract.v1.concurrencyLimits.pause(name: self.name, TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Pause(action: action))
    }

    public func reset(concurrencyKey: String? = nil) async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Reset {
        try await self.contract.v1.concurrencyLimits.reset(name: self.name, TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Reset(concurrencyKey: concurrencyKey))
    }
}
