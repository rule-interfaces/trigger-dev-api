public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SkewProtectionThreshold: SkewProtectionThreshold.Interface, Sendable {
        public protocol Interface {
            func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SkewProtectionThresholdState
            func replace(_ request: TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request.Replace) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SkewProtectionThresholdState
            func delete(_ query: TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request.DeleteQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SkewProtectionThresholdState
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/deployments/skew-protection-threshold"
    }
}

extension TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/deployments/skew-protection-threshold"
        HTTP.Body.json(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request.Replace.self)
    }
}

extension TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/deployments/skew-protection-threshold"
        HTTP.Query.form(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request.DeleteQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var task: String?

        public init(version: String, task: String? = nil) {
            self.version = version
            self.task = task
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var task: String?

        public init(task: String? = nil) {
            self.task = task
        }
    }
}
