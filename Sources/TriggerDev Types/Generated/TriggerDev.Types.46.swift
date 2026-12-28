public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWebhookEndpointsResult: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDev.WebhookEndpointObject]

        public init(data: [TriggerDev.WebhookEndpointObject]) {
            self.data = data
        }
    }
}
