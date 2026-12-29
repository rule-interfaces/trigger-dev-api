import Coder_Macros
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
    public struct Result: Result.Interface, Sendable {
        public protocol Interface {
            func get(runId: String) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Runs.Result.Reply.Get
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Result: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Runs.Result.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs"
        \.runId
        "result"
    }
}

extension TriggerDevContracts.API.V1.Runs.Result {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Runs.Result.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var ok: Bool
        public var id: String
        public var output: String?
        @Named("outputType")
        public var outputType: String?
        public var error: JSON?
        public var usage: TriggerDevContracts.API.V1.Runs.Result.Reply.Get.Usage?
        @Named("taskIdentifier")
        public var taskIdentifier: String?

        public init(
            ok: Bool,
            id: String,
            output: String? = nil,
            outputType: String? = nil,
            error: JSON? = nil,
            usage: TriggerDevContracts.API.V1.Runs.Result.Reply.Get.Usage? = nil,
            taskIdentifier: String? = nil
        ) {
            self.ok = ok
            self.id = id
            self.output = output
            self.outputType = outputType
            self.error = error
            self.usage = usage
            self.taskIdentifier = taskIdentifier
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Result.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Double?

        public init(durationMs: Double? = nil) {
            self.durationMs = durationMs
        }
    }
}
