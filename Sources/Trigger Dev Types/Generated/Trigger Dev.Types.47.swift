public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhookEndpointsResult: Hashable, Sendable, JSON.Coded {
        public var data: [`Trigger Dev`.WebhookEndpointObject]

        public init(data: [`Trigger Dev`.WebhookEndpointObject]) {
            self.data = data
        }
    }
}
