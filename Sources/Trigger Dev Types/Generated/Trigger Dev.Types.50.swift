public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWebhookWaiterResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("isCached")
        public var isCached: Bool
        public var url: String?

        public init(id: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isCached: Bool, url: String? = nil) {
            self.id = id
            self.expiresAt = expiresAt
            self.isCached = isCached
            self.url = url
        }
    }
}
