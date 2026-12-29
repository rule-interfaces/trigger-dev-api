public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliveries: Deliveries.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TriggerDevContracts.API.V1.Webhooks.Deliveries.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListWebhookDeliveriesResult
            func get(deliveryId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WebhookDeliveryObject
            func replay(
                deliveryId: String,
                _ query: TriggerDevContracts.API.V1.Webhooks.Deliveries.Request.ReplayQuery
            ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ReplayWebhookDeliveryResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Deliveries: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Webhooks.Deliveries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/webhooks/deliveries"
        HTTP.Query.form(TriggerDevContracts.API.V1.Webhooks.Deliveries.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Deliveries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/webhooks/deliveries"
        \.deliveryId
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Deliveries.Replay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/webhooks/deliveries"
        \.deliveryId
        "replay"
        HTTP.Query.form(TriggerDevContracts.API.V1.Webhooks.Deliveries.Request.ReplayQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Deliveries {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Webhooks.Deliveries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[after]")
        public var pageAfter: String?
        @Named("page[before]")
        public var pageBefore: String?
        @Named("filter[endpoint]")
        public var filterEndpoint: String?
        @Named("filter[status]")
        public var filterStatus: String?
        @Named("filter[period]")
        public var filterPeriod: String?
        @Named("filter[from]")
        public var filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[to]")
        public var filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            pageSize: Int64? = nil,
            pageAfter: String? = nil,
            pageBefore: String? = nil,
            filterEndpoint: String? = nil,
            filterStatus: String? = nil,
            filterPeriod: String? = nil,
            filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.pageSize = pageSize
            self.pageAfter = pageAfter
            self.pageBefore = pageBefore
            self.filterEndpoint = filterEndpoint
            self.filterStatus = filterStatus
            self.filterPeriod = filterPeriod
            self.filterFrom = filterFrom
            self.filterTo = filterTo
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Deliveries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplayQuery: Hashable, Sendable, Form.Coded {
        @Named("targetId")
        public var targetId: String?

        public init(targetId: String? = nil) {
            self.targetId = targetId
        }
    }
}
