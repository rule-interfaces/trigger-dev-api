public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import JSON
public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Sessions: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var sessions: TriggerDev.Path.V1.Sessions { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Sessions {
    public func list(
        page: TriggerDevContracts.API.V1.Sessions.Request.ListQuery.Page? = nil,
        filter: TriggerDev.SessionsFilterIndexedForm? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDev.ListSessionsResult {
        try await self.contract.v1.sessions.list(TriggerDevContracts.API.V1.Sessions.Request.ListQuery(page: page, filter: filter))
    }

    public func create(
        type: String,
        taskIdentifier: String,
        triggerConfig: TriggerDev.SessionTriggerConfig,
        externalId: String? = nil,
        tags: [String]? = nil,
        metadata: JSON? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDev.CreatedSessionResponseBody {
        try await self.contract.v1.sessions.create(
            TriggerDevContracts.API.V1.Sessions.Request.Create(
                type: type,
                taskIdentifier: taskIdentifier,
                triggerConfig: triggerConfig,
                externalId: externalId,
                tags: tags,
                metadata: metadata,
                expiresAt: expiresAt
            )
        ).body
    }

    public func createReply(
        type: String,
        taskIdentifier: String,
        triggerConfig: TriggerDev.SessionTriggerConfig,
        externalId: String? = nil,
        tags: [String]? = nil,
        metadata: JSON? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(TriggerDev.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TriggerDev.CreatedSessionResponseBody> {
        try await self.contract.v1.sessions.create(
            TriggerDevContracts.API.V1.Sessions.Request.Create(
                type: type,
                taskIdentifier: taskIdentifier,
                triggerConfig: triggerConfig,
                externalId: externalId,
                tags: tags,
                metadata: metadata,
                expiresAt: expiresAt
            )
        )
    }
}
