import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelWebhookWaiterResponse: Hashable, Sendable, JSON.Coded {
        public var cancelled: Bool
        public var reason: String?
        @Named("deliveryId")
        public var deliveryId: String?

        public init(cancelled: Bool, reason: String? = nil, deliveryId: String? = nil) {
            self.cancelled = cancelled
            self.reason = reason
            self.deliveryId = deliveryId
        }
    }
}
