public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Envvars: Envvars.Interface, Sendable {
        public protocol Interface {
            func list(projectRef: String, env: String) async throws(`Trigger Dev`.Failure) -> [`Trigger Dev`.EnvVar]
            func create(projectRef: String, env: String, _ request: TriggerDevContracts.API.V1.Projects.Envvars.Request.Create) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SucceedResponse
            func `import`(projectRef: String, env: String, _ request: TriggerDevContracts.API.V1.Projects.Envvars.Request.Import) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SucceedResponse
            func get(projectRef: String, env: String, name: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.EnvVarValue
            func replace(
                projectRef: String,
                env: String,
                name: String,
                _ request: TriggerDevContracts.API.V1.Projects.Envvars.Request.Replace
            ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SucceedResponse
            func delete(projectRef: String, env: String, name: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SucceedResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Projects.Envvars.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/projects"
        \.projectRef
        "envvars"
        \.env
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/projects"
        \.projectRef
        "envvars"
        \.env
        HTTP.Body.json(TriggerDevContracts.API.V1.Projects.Envvars.Request.Create.self)
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/projects"
        \.projectRef
        "envvars"
        \.env
        "import"
        HTTP.Body.json(TriggerDevContracts.API.V1.Projects.Envvars.Request.Import.self)
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/projects"
        \.projectRef
        "envvars"
        \.env
        \.name
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/projects"
        \.projectRef
        "envvars"
        \.env
        \.name
        HTTP.Body.json(TriggerDevContracts.API.V1.Projects.Envvars.Request.Replace.self)
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/projects"
        \.projectRef
        "envvars"
        \.env
        \.name
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Projects.Envvars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var availability: `Trigger Dev`.EnvVarAvailability?

        public init(name: String, value: String, availability: `Trigger Dev`.EnvVarAvailability? = nil) {
            self.name = name
            self.value = value
            self.availability = availability
        }
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        public var variables: [String: String]
        public var override: Bool?
        public var availability: `Trigger Dev`.EnvVarAvailability?

        public init(variables: [String: String], override: Bool? = nil, availability: `Trigger Dev`.EnvVarAvailability? = nil) {
            self.variables = variables
            self.override = override
            self.availability = availability
        }
    }
}

extension TriggerDevContracts.API.V1.Projects.Envvars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var availability: `Trigger Dev`.EnvVarAvailability?

        public init(value: String, availability: `Trigger Dev`.EnvVarAvailability? = nil) {
            self.value = value
            self.availability = availability
        }
    }
}
