#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Trigger_Dev

    extension `Trigger Dev` {
        public static func origin() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.trigger.dev")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: `Trigger Dev`.Key,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            return try client.origin(origin).bearer(token: key.description)
        }
    }
#endif
