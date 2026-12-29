public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleObject: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var task: String?
        public var type: String?
        public var active: Bool?
        @Named("deduplicationKey")
        public var deduplicationKey: String?
        @Named("externalId")
        public var externalId: String?
        public var generator: `Trigger Dev`.ScheduleObject.Generator?
        public var timezone: String?
        @Named("nextRun")
        public var nextRun: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var environments: [`Trigger Dev`.ScheduleEnvironment]?

        public init(
            id: String? = nil,
            task: String? = nil,
            type: String? = nil,
            active: Bool? = nil,
            deduplicationKey: String? = nil,
            externalId: String? = nil,
            generator: `Trigger Dev`.ScheduleObject.Generator? = nil,
            timezone: String? = nil,
            nextRun: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            environments: [`Trigger Dev`.ScheduleEnvironment]? = nil
        ) {
            self.id = id
            self.task = task
            self.type = type
            self.active = active
            self.deduplicationKey = deduplicationKey
            self.externalId = externalId
            self.generator = generator
            self.timezone = timezone
            self.nextRun = nextRun
            self.environments = environments
        }
    }
}

extension `Trigger Dev`.ScheduleObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generator: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var expression: String?
        public var description: String?

        public init(type: String? = nil, expression: String? = nil, description: String? = nil) {
            self.type = type
            self.expression = expression
            self.description = description
        }
    }
}
