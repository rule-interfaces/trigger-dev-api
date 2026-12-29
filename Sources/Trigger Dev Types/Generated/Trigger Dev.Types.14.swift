public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    public enum ExecuteQueryResponse: Hashable, Sendable, JSON.Coded {
        indirect case json(`Trigger Dev`.ExecuteQueryResponse.Json)
        indirect case csv(`Trigger Dev`.ExecuteQueryResponse.Csv)
        case other(JSON)
    }
}

extension `Trigger Dev`.ExecuteQueryResponse {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .json(try `Trigger Dev`.ExecuteQueryResponse.Json.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .csv(try `Trigger Dev`.ExecuteQueryResponse.Csv.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .json(let value): try `Trigger Dev`.ExecuteQueryResponse.Json.coder.json(value)
                case .csv(let value): try `Trigger Dev`.ExecuteQueryResponse.Csv.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension `Trigger Dev`.ExecuteQueryResponse {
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

extension `Trigger Dev`.ExecuteQueryResponse {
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
