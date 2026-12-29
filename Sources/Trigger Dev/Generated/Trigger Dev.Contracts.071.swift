public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import JSON
public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Sessions: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var sessions: `Trigger Dev`.Path.V1.Sessions { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Sessions {
    public func list(
        page: TriggerDevContracts.API.V1.Sessions.Request.ListQuery.Page? = nil,
        filter: `Trigger Dev`.SessionsFilterIndexedForm? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListSessionsResult {
        try await self.contract.v1.sessions.list(TriggerDevContracts.API.V1.Sessions.Request.ListQuery(page: page, filter: filter))
    }

    public func create(
        type: String,
        taskIdentifier: String,
        triggerConfig: `Trigger Dev`.SessionTriggerConfig,
        externalId: String? = nil,
        tags: [String]? = nil,
        metadata: JSON? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CreatedSessionResponseBody {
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
        triggerConfig: `Trigger Dev`.SessionTriggerConfig,
        externalId: String? = nil,
        tags: [String]? = nil,
        metadata: JSON? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(`Trigger Dev`.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, `Trigger Dev`.CreatedSessionResponseBody> {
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
