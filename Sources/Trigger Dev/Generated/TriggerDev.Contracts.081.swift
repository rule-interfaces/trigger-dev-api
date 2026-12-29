public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Schedule: Sendable {
        package let contract: TriggerDevContracts.API
        package let scheduleId: String
    }
}

extension TriggerDev.Path.V1 {
    public func schedule(_ scheduleId: String) -> TriggerDev.Path.V1.Schedule { .init(contract: contract, scheduleId: scheduleId) }
}

extension TriggerDev.Path.V1.Schedule {
    public func get() async throws(TriggerDev.Failure) -> TriggerDev.ScheduleObject { try await self.contract.v1.schedules.get(scheduleId: self.scheduleId) }

    public func replace(task: String, cron: String, externalId: String? = nil, timezone: String? = nil) async throws(TriggerDev.Failure) -> TriggerDev.ScheduleObject {
        try await self.contract.v1.schedules.replace(
            scheduleId: self.scheduleId,
            TriggerDevContracts.API.V1.Schedules.Request.Replace(task: task, cron: cron, externalId: externalId, timezone: timezone)
        )
    }

    public func delete() async throws(TriggerDev.Failure) { try await self.contract.v1.schedules.delete(scheduleId: self.scheduleId) }

    public func deactivate() async throws(TriggerDev.Failure) -> TriggerDev.ScheduleObject { try await self.contract.v1.schedules.deactivate(scheduleId: self.scheduleId) }

    public func activate() async throws(TriggerDev.Failure) -> TriggerDev.ScheduleObject { try await self.contract.v1.schedules.activate(scheduleId: self.scheduleId) }
}
