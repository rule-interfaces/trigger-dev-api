import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplayWebhookDeliveryResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliveryId")
        public var deliveryId: String
        @Named("replayedFrom")
        public var replayedFrom: String

        public init(deliveryId: String, replayedFrom: String) {
            self.deliveryId = deliveryId
            self.replayedFrom = replayedFrom
        }
    }
}
