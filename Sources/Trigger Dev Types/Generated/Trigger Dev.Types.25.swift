import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchTriggerTaskResponse: Hashable, Sendable, JSON.Coded {
        @Named("batchId")
        public var batchId: String
        public var runs: [String]

        public init(batchId: String, runs: [String]) {
            self.batchId = batchId
            self.runs = runs
        }
    }
}
