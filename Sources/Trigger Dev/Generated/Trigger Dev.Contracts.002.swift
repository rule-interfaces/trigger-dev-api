import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timezones: Timezones.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TriggerDevContracts.API.V1.Timezones.Request.GetQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.GetTimezonesResult
        }
    }
}

extension TriggerDevContracts.API.V1.Timezones: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Timezones.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/timezones"
        HTTP.Query.form(TriggerDevContracts.API.V1.Timezones.Request.GetQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Timezones {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Timezones.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("excludeUtc")
        public var excludeUtc: Bool?

        public init(excludeUtc: Bool? = nil) {
            self.excludeUtc = excludeUtc
        }
    }
}
