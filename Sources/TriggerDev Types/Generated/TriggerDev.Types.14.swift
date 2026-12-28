public import JSON
public import JSON_Macros

extension TriggerDev {
    public enum ExecuteQueryResponse: Hashable, Sendable, JSON.Coded {
        indirect case json(TriggerDev.ExecuteQueryResponse.Json)
        indirect case csv(TriggerDev.ExecuteQueryResponse.Csv)
        case other(JSON)
    }
}

extension TriggerDev.ExecuteQueryResponse {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .json(try TriggerDev.ExecuteQueryResponse.Json.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .csv(try TriggerDev.ExecuteQueryResponse.Csv.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .json(let value): try TriggerDev.ExecuteQueryResponse.Json.coder.json(value)
                case .csv(let value): try TriggerDev.ExecuteQueryResponse.Csv.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.ExecuteQueryResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Json: Hashable, Sendable, JSON.Coded {
        public var format: String?
        public var results: [JSON]?

        public init(format: String? = nil, results: [JSON]? = nil) {
            self.format = format
            self.results = results
        }
    }
}

extension TriggerDev.ExecuteQueryResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Csv: Hashable, Sendable, JSON.Coded {
        public var format: String?
        public var results: String?

        public init(format: String? = nil, results: String? = nil) {
            self.format = format
            self.results = results
        }
    }
}
