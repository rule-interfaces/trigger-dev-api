#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import Trigger_Dev
    import Trigger_Dev_HTTP_Client

    extension Allocations {
        @Test
        func `Origin of Trigger.dev`() {
            Self.record("TriggerDev.origin()", expected: 1) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try TriggerDev.origin())
                } catch {}
            }
        }

        @Test
        func `Client with the key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.trigger.dev")
            let key: TriggerDev.Key = "tr_dev_sk_test"
            Self.record("TriggerDev.client(at:key:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try TriggerDev.client(at: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
