public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Timezones: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var timezones: TriggerDev.Path.V1.Timezones { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Timezones {
    public func get(excludeUtc: Bool? = nil) async throws(TriggerDev.Failure) -> TriggerDev.GetTimezonesResult {
        try await self.contract.v1.timezones.get(TriggerDevContracts.API.V1.Timezones.Request.GetQuery(excludeUtc: excludeUtc))
    }
}
