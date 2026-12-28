public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhookDeliveriesResult: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDev.WebhookDeliveryListItem]
        public var pagination: TriggerDev.ListWebhookDeliveriesResult.Pagination

        public init(data: [TriggerDev.WebhookDeliveryListItem], pagination: TriggerDev.ListWebhookDeliveriesResult.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension TriggerDev.ListWebhookDeliveriesResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var previous: String?

        public init(next: String? = nil, previous: String? = nil) {
            self.next = next
            self.previous = previous
        }
    }
}
