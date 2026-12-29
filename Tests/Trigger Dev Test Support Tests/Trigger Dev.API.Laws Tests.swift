import Byte
import Testing
import Trigger_Dev
import Trigger_Dev_Test_Support

@Suite struct `Trigger Dev.API.Laws Tests` {}

extension `Trigger Dev.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: TriggerDev.API.Call = .v1(.schedules(.get(.init(scheduleId: "sched_1234"))))
        let api = TriggerDev.API(sending: { request in
            guard request.target.reference == "/api/v1/schedules/sched_1234" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"sched_1234"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try TriggerDev.API.router.request(for: call).target.reference == "/api/v1/schedules/sched_1234")
        #expect(try TriggerDev.API.Laws.reads(call))
        #expect(try await TriggerDev.Path(api).v1.schedule("sched_1234").get().id == "sched_1234")
    }
}
