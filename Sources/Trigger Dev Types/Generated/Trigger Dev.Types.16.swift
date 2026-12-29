import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    public enum CreateBulkActionRequestBody: Hashable, Sendable, JSON.Coded {
        indirect case cancelByFilter(`Trigger Dev`.CreateBulkActionRequestBody.CancelByFilter)
        indirect case cancelByRunIds(`Trigger Dev`.CreateBulkActionRequestBody.CancelByRunIds)
        indirect case replayByFilter(`Trigger Dev`.CreateBulkActionRequestBody.ReplayByFilter)
        indirect case replayByRunIds(`Trigger Dev`.CreateBulkActionRequestBody.ReplayByRunIds)
        case other(JSON)
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody.CancelByFilter.Action {
    public var description: String { rawValue }
}

extension `Trigger Dev`.CreateBulkActionRequestBody.CancelByFilter {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody.CancelByRunIds.Action {
    public var description: String { rawValue }
}

extension `Trigger Dev`.CreateBulkActionRequestBody.CancelByRunIds {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody.ReplayByFilter.Action {
    public var description: String { rawValue }
}

extension `Trigger Dev`.CreateBulkActionRequestBody.ReplayByFilter {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replay
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody.ReplayByRunIds.Action {
    public var description: String { rawValue }
}

extension `Trigger Dev`.CreateBulkActionRequestBody.ReplayByRunIds {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replay
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("cancel") {
                    do throws(JSON.Error) {
                        return .cancelByFilter(try `Trigger Dev`.CreateBulkActionRequestBody.CancelByFilter.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["action"] == .string("cancel") { return .cancelByRunIds(try `Trigger Dev`.CreateBulkActionRequestBody.CancelByRunIds.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("replay") {
                    do throws(JSON.Error) {
                        return .replayByFilter(try `Trigger Dev`.CreateBulkActionRequestBody.ReplayByFilter.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["action"] == .string("replay") { return .replayByRunIds(try `Trigger Dev`.CreateBulkActionRequestBody.ReplayByRunIds.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cancelByFilter(let value): try `Trigger Dev`.CreateBulkActionRequestBody.CancelByFilter.coder.json(value)
                case .cancelByRunIds(let value): try `Trigger Dev`.CreateBulkActionRequestBody.CancelByRunIds.coder.json(value)
                case .replayByFilter(let value): try `Trigger Dev`.CreateBulkActionRequestBody.ReplayByFilter.coder.json(value)
                case .replayByRunIds(let value): try `Trigger Dev`.CreateBulkActionRequestBody.ReplayByRunIds.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelByFilter: Hashable, Sendable, JSON.Coded {
        public let action: `Trigger Dev`.CreateBulkActionRequestBody.CancelByFilter.Action
        public var filter: `Trigger Dev`.BulkActionFilter
        public var name: String?

        public init(filter: `Trigger Dev`.BulkActionFilter, name: String? = nil) {
            self.filter = filter
            self.name = name
            self.action = .cancel
        }

        private init(action: `Trigger Dev`.CreateBulkActionRequestBody.CancelByFilter.Action, filter: `Trigger Dev`.BulkActionFilter, name: String?) {
            self.action = action
            self.filter = filter
            self.name = name
        }
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelByRunIds: Hashable, Sendable, JSON.Coded {
        public let action: `Trigger Dev`.CreateBulkActionRequestBody.CancelByRunIds.Action
        @Named("runIds")
        public var runIds: [String]
        public var name: String?

        public init(runIds: [String], name: String? = nil) {
            self.runIds = runIds
            self.name = name
            self.action = .cancel
        }

        private init(action: `Trigger Dev`.CreateBulkActionRequestBody.CancelByRunIds.Action, runIds: [String], name: String?) {
            self.action = action
            self.runIds = runIds
            self.name = name
        }
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplayByFilter: Hashable, Sendable, JSON.Coded {
        public let action: `Trigger Dev`.CreateBulkActionRequestBody.ReplayByFilter.Action
        public var filter: `Trigger Dev`.BulkActionFilter
        public var name: String?
        @Named("targetRegion")
        public var targetRegion: String?

        public init(filter: `Trigger Dev`.BulkActionFilter, name: String? = nil, targetRegion: String? = nil) {
            self.filter = filter
            self.name = name
            self.targetRegion = targetRegion
            self.action = .replay
        }

        private init(action: `Trigger Dev`.CreateBulkActionRequestBody.ReplayByFilter.Action, filter: `Trigger Dev`.BulkActionFilter, name: String?, targetRegion: String?) {
            self.action = action
            self.filter = filter
            self.name = name
            self.targetRegion = targetRegion
        }
    }
}

extension `Trigger Dev`.CreateBulkActionRequestBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplayByRunIds: Hashable, Sendable, JSON.Coded {
        public let action: `Trigger Dev`.CreateBulkActionRequestBody.ReplayByRunIds.Action
        @Named("runIds")
        public var runIds: [String]
        public var name: String?
        @Named("targetRegion")
        public var targetRegion: String?

        public init(runIds: [String], name: String? = nil, targetRegion: String? = nil) {
            self.runIds = runIds
            self.name = name
            self.targetRegion = targetRegion
            self.action = .replay
        }

        private init(action: `Trigger Dev`.CreateBulkActionRequestBody.ReplayByRunIds.Action, runIds: [String], name: String?, targetRegion: String?) {
            self.action = action
            self.runIds = runIds
            self.name = name
            self.targetRegion = targetRegion
        }
    }
}
