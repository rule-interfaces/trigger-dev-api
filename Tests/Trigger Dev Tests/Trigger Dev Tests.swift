#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Trigger_Dev
    import Trigger_Dev_HTTP_Client

    @Suite struct `Trigger Dev Tests` {}

    extension `Trigger Dev Tests` {
        @Test
        func `the client sends a whole request to Trigger.dev, with the key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"run_1234"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try TriggerDev.client(at: TriggerDev.origin(), key: "tr_dev_sk_test", over: network)
            let run = try await TriggerDev.Path(TriggerDev.API(over: client)).v1.task("my-task").trigger(options: .init(idempotencyKey: "user_1234"))
            let request = try #require(asked.withLock { $0.first })

            #expect(run.id == "run_1234")
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.trigger.dev/api/v1/tasks/my-task/trigger")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer tr_dev_sk_test"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"options":{"idempotencyKey":"user_1234"}}"#)
        }
    }
#endif
