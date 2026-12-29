public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Timezones: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var timezones: `Trigger Dev`.Path.V1.Timezones { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Timezones {
    public func get(excludeUtc: Bool? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.GetTimezonesResult {
        try await self.contract.v1.timezones.get(TriggerDevContracts.API.V1.Timezones.Request.GetQuery(excludeUtc: excludeUtc))
    }
}
