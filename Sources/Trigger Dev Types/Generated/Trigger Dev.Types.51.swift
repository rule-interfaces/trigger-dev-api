public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhookDeliveriesResult: Hashable, Sendable, JSON.Coded {
        public var data: [`Trigger Dev`.WebhookDeliveryListItem]
        public var pagination: `Trigger Dev`.ListWebhookDeliveriesResult.Pagination

        public init(data: [`Trigger Dev`.WebhookDeliveryListItem], pagination: `Trigger Dev`.ListWebhookDeliveriesResult.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension `Trigger Dev`.ListWebhookDeliveriesResult {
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
