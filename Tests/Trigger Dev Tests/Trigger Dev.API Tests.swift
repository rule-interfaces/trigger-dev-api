import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing
import Trigger_Dev
import Trigger_Dev_Test_Support

@Suite struct `Trigger Dev.API Tests` {}

extension `Trigger Dev.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> TriggerDev.Path {
        TriggerDev.Path(
            TriggerDev.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the examples of a schedule are read`() async throws {
        let trigger = Self.answering(
            .ok,
            #"{"id":"sched_1234","task":"my-scheduled-task","type":"IMPERATIVE","active":true,"deduplicationKey":"dedup_key_1234","externalId":"user_1234","generator":{"type":"CRON","expression":"0 0 * * *","description":"Every day at midnight"},"timezone":"America/New_York","nextRun":"2024-04-01T00:00:00Z"}"#
        )
        let schedule = try await trigger.v1.schedule("sched_1234").get()

        #expect(schedule.task == "my-scheduled-task")
        #expect(schedule.deduplicationKey == "dedup_key_1234")
        #expect(schedule.nextRun?.text == "2024-04-01T00:00:00Z")
    }

    @Test
    func `the example of a new schedule is sent with the vendor's words`() async throws {
        let call = try TriggerDev.API.router.request(
            for: .v1(.schedules(.create(.init(.init(task: "my-task", cron: "0 0 * * *", deduplicationKey: "my-schedule", timezone: "America/New_York")))))
        )

        #expect(call.method == .post)
        #expect(call.target.reference == "/api/v1/schedules")
        #expect(
            try Self.members(Self.json(Self.text(call.content)))
                == Self.members(Self.json(#"{"task":"my-task","cron":"0 0 * * *","deduplicationKey":"my-schedule","timezone":"America/New_York"}"#))
        )
    }

    @Test
    func `the example of a waitpoint token is read`() async throws {
        let trigger = Self.answering(
            .ok,
            #"{"id":"waitpoint_abc123","isCached":false,"url":"https://api.trigger.dev/api/v1/waitpoints/tokens/waitpoint_abc123/callback/abc123hash"}"#
        )
        let token = try await trigger.v1.waitpoints.tokens.create(idempotencyKey: "approval-user-1234567")

        #expect(token.id == "waitpoint_abc123")
        #expect(token.isCached == false)
    }

    @Test(
        arguments: [
            (#"{"error":"Run not found"}"#, nil, "Run not found"),
            (#"{"error":"Query Error","details":[{"code":"custom","message":"Invalid status values: FOOBAR","path":["filter[status]"]}]}"#, "custom", "Query Error"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Trigger.dev's words and code`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let trigger = Self.answering(.notFound, body)

        await #expect(throws: TriggerDev.Failure.refused(.notFound, code: code, reason: reason)) {
            _ = try await trigger.v1.schedule("sched_1234").get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = TriggerDev.Failure.refused(.badRequest, code: "custom", reason: "Query Error")
        var response = HTTP.Router.Response(status: .ok)
        try TriggerDev.Failure.refusal.serialize(failure, into: &response)

        #expect(try TriggerDev.Failure.refusal.parse(&response) == failure)
    }

    @Test(arguments: [
        (TriggerDev.API.Call.v1(.deployments(.latest(.get(.init())))), "/api/v1/deployments/latest"),
        (TriggerDev.API.Call.v1(.deployments(.skewProtectionThreshold(.get(.init())))), "/api/v1/deployments/skew-protection-threshold"),
        (TriggerDev.API.Call.v1(.deployments(.get(.init(deploymentId: "dep_1")))), "/api/v1/deployments/dep_1"),
        (TriggerDev.API.Call.v1(.query(.schema(.get(.init())))), "/api/v1/query/schema"),
    ])
    func `calls with similar addresses are each read back`(call: TriggerDev.API.Call, reference: Swift.String) throws {
        #expect(try TriggerDev.API.router.request(for: call).target.reference == reference)
        #expect(try TriggerDev.API.Laws.reads(call))
    }

    @Test
    func `a call that gets no answer is unreachable`() async {
        struct Offline: Swift.Error {}
        let api = TriggerDev.API(sending: { _ in throw Offline() })

        await #expect(throws: TriggerDev.Failure.unreachable) {
            _ = try await TriggerDev.Path(api).v1.schedule("sched_1234").get()
        }
    }

    @Test
    func `an answer that cannot be read is unreadable`() async {
        await #expect(throws: TriggerDev.Failure.unreadable) {
            _ = try await Self.answering(.ok, "not JSON").v1.schedule("sched_1234").get()
        }
    }
}
