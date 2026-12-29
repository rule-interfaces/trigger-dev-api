public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Schedules: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var schedules: `Trigger Dev`.Path.V1.Schedules { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Schedules {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListSchedulesResult {
        try await self.contract.v1.schedules.list(TriggerDevContracts.API.V1.Schedules.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(task: String, cron: String, deduplicationKey: String, externalId: String? = nil, timezone: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ScheduleObject {
        try await self.contract.v1.schedules.create(
            TriggerDevContracts.API.V1.Schedules.Request.Create(task: task, cron: cron, deduplicationKey: deduplicationKey, externalId: externalId, timezone: timezone)
        )
    }
}
