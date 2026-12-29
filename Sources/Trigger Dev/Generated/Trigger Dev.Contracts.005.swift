public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func replace(
                runId: String,
                _ request: TriggerDevContracts.API.V1.Runs.Metadata.Request.Replace
            ) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Runs.Metadata.Reply.Replace
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Metadata: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Runs.Metadata.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/runs"
        \.runId
        "metadata"
        HTTP.Body.json(TriggerDevContracts.API.V1.Runs.Metadata.Request.Replace.self)
    }
}

extension TriggerDevContracts.API.V1.Runs.Metadata {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Runs.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Metadata {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Runs.Metadata.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
        }
    }
}
