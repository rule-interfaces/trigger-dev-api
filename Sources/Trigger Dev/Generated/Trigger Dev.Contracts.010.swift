public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            var latest: TriggerDevContracts.API.V1.Deployments.Latest { get }
            var skewProtectionThreshold: TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold { get }
            func list(_ query: TriggerDevContracts.API.V1.Deployments.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Deployments.Reply.List
            func get(deploymentId: String) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Deployments.Reply.Get
            func promote(version: String) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Deployments.Reply.Promote
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/deployments"
        HTTP.Query.form(TriggerDevContracts.API.V1.Deployments.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/deployments/latest", "api/v1/deployments/skew-protection-threshold")
        "api/v1/deployments"
        \.deploymentId
    }
}

extension TriggerDevContracts.API.V1.Deployments.Promote: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/deployments"
        \.version
        "promote"
    }
}

extension TriggerDevContracts.API.V1.Deployments {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("page[after]")
        public var pageAfter: String?
        @Named("page[size]")
        public var pageSize: Int64?
        public var status: TriggerDevContracts.API.V1.Deployments.Request.ListQuery.Status?
        public var period: String?
        public var from: String?
        public var to: String?

        public init(
            pageAfter: String? = nil,
            pageSize: Int64? = nil,
            status: TriggerDevContracts.API.V1.Deployments.Request.ListQuery.Status? = nil,
            period: String? = nil,
            from: String? = nil,
            to: String? = nil
        ) {
            self.pageAfter = pageAfter
            self.pageSize = pageSize
            self.status = status
            self.period = period
            self.from = from
            self.to = to
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDevContracts.API.V1.Deployments.Reply.List.Data]?
        public var pagination: TriggerDevContracts.API.V1.Deployments.Reply.List.Pagination?

        public init(data: [TriggerDevContracts.API.V1.Deployments.Reply.List.Data]? = nil, pagination: TriggerDevContracts.API.V1.Deployments.Reply.List.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: TriggerDevContracts.API.V1.Deployments.Reply.Get.Status?
        @Named("contentHash")
        public var contentHash: String?
        @Named("shortCode")
        public var shortCode: String?
        public var version: String?
        @Named("imageReference")
        public var imageReference: String?
        @Named("imagePlatform")
        public var imagePlatform: String?
        @Named("externalId")
        public var externalId: String?
        @Named("externalBuildData")
        public var externalBuildData: JSON?
        @Named("errorData")
        public var errorData: JSON?
        public var worker: TriggerDevContracts.API.V1.Deployments.Reply.Get.Worker?

        public init(
            id: String? = nil,
            status: TriggerDevContracts.API.V1.Deployments.Reply.Get.Status? = nil,
            contentHash: String? = nil,
            shortCode: String? = nil,
            version: String? = nil,
            imageReference: String? = nil,
            imagePlatform: String? = nil,
            externalId: String? = nil,
            externalBuildData: JSON? = nil,
            errorData: JSON? = nil,
            worker: TriggerDevContracts.API.V1.Deployments.Reply.Get.Worker? = nil
        ) {
            self.id = id
            self.status = status
            self.contentHash = contentHash
            self.shortCode = shortCode
            self.version = version
            self.imageReference = imageReference
            self.imagePlatform = imagePlatform
            self.externalId = externalId
            self.externalBuildData = externalBuildData
            self.errorData = errorData
            self.worker = worker
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Promote: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var version: String?
        @Named("shortCode")
        public var shortCode: String?
        @Named("skewProtectionThresholdCleared")
        public var skewProtectionThresholdCleared: TriggerDevContracts.API.V1.Deployments.Reply.Promote.SkewProtectionThresholdCleared?

        public init(
            id: String? = nil,
            version: String? = nil,
            shortCode: String? = nil,
            skewProtectionThresholdCleared: TriggerDevContracts.API.V1.Deployments.Reply.Promote.SkewProtectionThresholdCleared? = nil
        ) {
            self.id = id
            self.version = version
            self.shortCode = shortCode
            self.skewProtectionThresholdCleared = skewProtectionThresholdCleared
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TriggerDevContracts.API.V1.Deployments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case building = "BUILDING"
        case deploying = "DEPLOYING"
        case deployed = "DEPLOYED"
        case failed = "FAILED"
        case canceled = "CANCELED"
        case timedOut = "TIMED_OUT"
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply.List.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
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

extension TriggerDevContracts.API.V1.Deployments.Reply.List.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case building
        case deploying
        case deployed
        case failed
        case canceled
        case timedOut
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shortCode")
        public var shortCode: String?
        public var version: String?
        public var runtime: String?
        @Named("runtimeVersion")
        public var runtimeVersion: String?
        public var status: TriggerDevContracts.API.V1.Deployments.Reply.List.Data.Status?
        @Named("deployedAt")
        public var deployedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var git: JSON?
        public var error: JSON?
        @Named("externalId")
        public var externalId: String?

        public init(
            id: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shortCode: String? = nil,
            version: String? = nil,
            runtime: String? = nil,
            runtimeVersion: String? = nil,
            status: TriggerDevContracts.API.V1.Deployments.Reply.List.Data.Status? = nil,
            deployedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            git: JSON? = nil,
            error: JSON? = nil,
            externalId: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.shortCode = shortCode
            self.version = version
            self.runtime = runtime
            self.runtimeVersion = runtimeVersion
            self.status = status
            self.deployedAt = deployedAt
            self.git = git
            self.error = error
            self.externalId = externalId
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply.Get.Status {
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

extension TriggerDevContracts.API.V1.Deployments.Reply.Get.Worker {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var slug: String?
        @Named("filePath")
        public var filePath: String?
        @Named("exportName")
        public var exportName: String?

        public init(id: String? = nil, slug: String? = nil, filePath: String? = nil, exportName: String? = nil) {
            self.id = id
            self.slug = slug
            self.filePath = filePath
            self.exportName = exportName
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply.Get {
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

extension TriggerDevContracts.API.V1.Deployments.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Worker: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var version: String?
        public var tasks: [TriggerDevContracts.API.V1.Deployments.Reply.Get.Worker.Tasks]?

        public init(id: String? = nil, version: String? = nil, tasks: [TriggerDevContracts.API.V1.Deployments.Reply.Get.Worker.Tasks]? = nil) {
            self.id = id
            self.version = version
            self.tasks = tasks
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply.Promote.SkewProtectionThresholdCleared {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Threshold: Hashable, Sendable, JSON.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply.Promote.SkewProtectionThresholdCleared {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}

extension TriggerDevContracts.API.V1.Deployments.Reply.Promote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkewProtectionThresholdCleared: Hashable, Sendable, JSON.Coded {
        public var threshold: TriggerDevContracts.API.V1.Deployments.Reply.Promote.SkewProtectionThresholdCleared.Threshold?
        public var tasks: [String: TriggerDevContracts.API.V1.Deployments.Reply.Promote.SkewProtectionThresholdCleared.Tasks]?

        public init(
            threshold: TriggerDevContracts.API.V1.Deployments.Reply.Promote.SkewProtectionThresholdCleared.Threshold? = nil,
            tasks: [String: TriggerDevContracts.API.V1.Deployments.Reply.Promote.SkewProtectionThresholdCleared.Tasks]? = nil
        ) {
            self.threshold = threshold
            self.tasks = tasks
        }
    }
}
