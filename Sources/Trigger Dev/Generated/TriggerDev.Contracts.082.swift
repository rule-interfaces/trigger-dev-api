public import JSON
public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Run: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension TriggerDev.Path.V1 {
    public func run(_ runId: String) -> TriggerDev.Path.V1.Run { .init(contract: contract, runId: runId) }
}

extension TriggerDev.Path.V1.Run {
    public func replay(
        payload: JSON? = nil,
        payloadType: TriggerDevContracts.API.V1.Runs.Request.Replay.PayloadType? = nil,
        metadata: JSON? = nil,
        tags: TriggerDev.RunTags? = nil,
        queue: String? = nil,
        concurrencyKey: String? = nil,
        machine: TriggerDevContracts.API.V1.Runs.Request.Replay.Machine? = nil,
        version: String? = nil,
        region: String? = nil,
        delay: String? = nil,
        ttl: TriggerDevContracts.API.V1.Runs.Request.Replay.Ttl? = nil,
        idempotencyKey: String? = nil,
        idempotencyKeyTtl: String? = nil,
        maxAttempts: Int64? = nil,
        maxDuration: Double? = nil,
        priority: Double? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Runs.Reply.Replay {
        try await self.contract.v1.runs.replay(
            runId: self.runId,
            TriggerDevContracts.API.V1.Runs.Request.Replay(
                payload: payload,
                payloadType: payloadType,
                metadata: metadata,
                tags: tags,
                queue: queue,
                concurrencyKey: concurrencyKey,
                machine: machine,
                version: version,
                region: region,
                delay: delay,
                ttl: ttl,
                idempotencyKey: idempotencyKey,
                idempotencyKeyTtl: idempotencyKeyTtl,
                maxAttempts: maxAttempts,
                maxDuration: maxDuration,
                priority: priority
            )
        )
    }

    public func tags(tags: TriggerDev.RunTags) async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Runs.Reply.Tags {
        try await self.contract.v1.runs.tags(runId: self.runId, TriggerDevContracts.API.V1.Runs.Request.Tags(tags: tags))
    }

    public func reschedule(delay: TriggerDevContracts.API.V1.Runs.Request.Reschedule.Delay? = nil) async throws(TriggerDev.Failure) -> TriggerDev.RetrieveRunResponse {
        try await self.contract.v1.runs.reschedule(runId: self.runId, TriggerDevContracts.API.V1.Runs.Request.Reschedule(delay: delay))
    }
}
