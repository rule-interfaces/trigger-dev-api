import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Deployments.Latest.Reply.Get
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Latest: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Deployments.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/deployments/latest"
    }
}

extension TriggerDevContracts.API.V1.Deployments.Latest {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Deployments.Latest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: TriggerDevContracts.API.V1.Deployments.Latest.Reply.Get.Status?
        @Named("contentHash")
        public var contentHash: String?
        @Named("shortCode")
        public var shortCode: String?
        public var version: String?
        @Named("imageReference")
        public var imageReference: String?
        @Named("errorData")
        public var errorData: JSON?

        public init(
            id: String? = nil,
            status: TriggerDevContracts.API.V1.Deployments.Latest.Reply.Get.Status? = nil,
            contentHash: String? = nil,
            shortCode: String? = nil,
            version: String? = nil,
            imageReference: String? = nil,
            errorData: JSON? = nil
        ) {
            self.id = id
            self.status = status
            self.contentHash = contentHash
            self.shortCode = shortCode
            self.version = version
            self.imageReference = imageReference
            self.errorData = errorData
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Latest.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "INSTALLING": .installing
            case "BUILDING": .building
            case "DEPLOYING": .deploying
            case "DEPLOYED": .deployed
            case "FAILED": .failed
            case "CANCELED": .canceled
            case "TIMED_OUT": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .installing: "INSTALLING"
        case .building: "BUILDING"
        case .deploying: "DEPLOYING"
        case .deployed: "DEPLOYED"
        case .failed: "FAILED"
        case .canceled: "CANCELED"
        case .timedOut: "TIMED_OUT"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Latest.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case installing
        case building
        case deploying
        case deployed
        case failed
        case canceled
        case timedOut
        case other(String)
    }
}
