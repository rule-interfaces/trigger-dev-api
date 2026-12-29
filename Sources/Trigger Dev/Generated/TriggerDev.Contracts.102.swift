public import JSON
public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Session: Sendable {
        package let contract: TriggerDevContracts.API
        package let session: String
    }
}

extension TriggerDev.Path.V1 {
    public func session(_ session: String) -> TriggerDev.Path.V1.Session { .init(contract: contract, session: session) }
}

extension TriggerDev.Path.V1.Session {
    public func get() async throws(TriggerDev.Failure) -> TriggerDev.SessionObject { try await self.contract.v1.sessions.get(session: self.session) }

    public func update(tags: [String]? = nil, metadata: JSON? = nil, externalId: String? = nil) async throws(TriggerDev.Failure) -> TriggerDev.SessionObject {
        try await self.contract.v1.sessions.update(session: self.session, TriggerDevContracts.API.V1.Sessions.Request.Update(tags: tags, metadata: metadata, externalId: externalId))
    }

    public func close(reason: String? = nil) async throws(TriggerDev.Failure) -> TriggerDev.SessionObject {
        try await self.contract.v1.sessions.close(session: self.session, TriggerDevContracts.API.V1.Sessions.Request.Close(reason: reason))
    }
}
