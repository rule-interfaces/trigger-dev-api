import Coder_Macros
public import JSON
public import JSON_Macros

extension TriggerDev {
    public enum CreateBulkActionRequestBody: Hashable, Sendable, JSON.Coded {
        indirect case cancelByFilter(TriggerDev.CreateBulkActionRequestBody.CancelByFilter)
        indirect case cancelByRunIds(TriggerDev.CreateBulkActionRequestBody.CancelByRunIds)
        indirect case replayByFilter(TriggerDev.CreateBulkActionRequestBody.ReplayByFilter)
        indirect case replayByRunIds(TriggerDev.CreateBulkActionRequestBody.ReplayByRunIds)
        case other(JSON)
    }
}

extension TriggerDev.CreateBulkActionRequestBody.CancelByFilter.Action {
    public var description: String { rawValue }
}

extension TriggerDev.CreateBulkActionRequestBody.CancelByFilter {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}

extension TriggerDev.CreateBulkActionRequestBody.CancelByRunIds.Action {
    public var description: String { rawValue }
}

extension TriggerDev.CreateBulkActionRequestBody.CancelByRunIds {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}

extension TriggerDev.CreateBulkActionRequestBody.ReplayByFilter.Action {
    public var description: String { rawValue }
}

extension TriggerDev.CreateBulkActionRequestBody.ReplayByFilter {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replay
    }
}

extension TriggerDev.CreateBulkActionRequestBody.ReplayByRunIds.Action {
    public var description: String { rawValue }
}

extension TriggerDev.CreateBulkActionRequestBody.ReplayByRunIds {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replay
    }
}

extension TriggerDev.CreateBulkActionRequestBody {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("cancel") {
                    do throws(JSON.Error) {
                        return .cancelByFilter(try TriggerDev.CreateBulkActionRequestBody.CancelByFilter.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["action"] == .string("cancel") { return .cancelByRunIds(try TriggerDev.CreateBulkActionRequestBody.CancelByRunIds.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("replay") {
                    do throws(JSON.Error) {
                        return .replayByFilter(try TriggerDev.CreateBulkActionRequestBody.ReplayByFilter.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["action"] == .string("replay") { return .replayByRunIds(try TriggerDev.CreateBulkActionRequestBody.ReplayByRunIds.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cancelByFilter(let value): try TriggerDev.CreateBulkActionRequestBody.CancelByFilter.coder.json(value)
                case .cancelByRunIds(let value): try TriggerDev.CreateBulkActionRequestBody.CancelByRunIds.coder.json(value)
                case .replayByFilter(let value): try TriggerDev.CreateBulkActionRequestBody.ReplayByFilter.coder.json(value)
                case .replayByRunIds(let value): try TriggerDev.CreateBulkActionRequestBody.ReplayByRunIds.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.CreateBulkActionRequestBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelByFilter: Hashable, Sendable, JSON.Coded {
        public let action: TriggerDev.CreateBulkActionRequestBody.CancelByFilter.Action
        public var filter: TriggerDev.BulkActionFilter
        public var name: String?

        public init(filter: TriggerDev.BulkActionFilter, name: String? = nil) {
            self.filter = filter
            self.name = name
            self.action = .cancel
        }

        private init(action: TriggerDev.CreateBulkActionRequestBody.CancelByFilter.Action, filter: TriggerDev.BulkActionFilter, name: String?) {
            self.action = action
            self.filter = filter
            self.name = name
        }
    }
}

extension TriggerDev.CreateBulkActionRequestBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelByRunIds: Hashable, Sendable, JSON.Coded {
        public let action: TriggerDev.CreateBulkActionRequestBody.CancelByRunIds.Action
        @Named("runIds")
        public var runIds: [String]
        public var name: String?

        public init(runIds: [String], name: String? = nil) {
            self.runIds = runIds
            self.name = name
            self.action = .cancel
        }

        private init(action: TriggerDev.CreateBulkActionRequestBody.CancelByRunIds.Action, runIds: [String], name: String?) {
            self.action = action
            self.runIds = runIds
            self.name = name
        }
    }
}

extension TriggerDev.CreateBulkActionRequestBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplayByFilter: Hashable, Sendable, JSON.Coded {
        public let action: TriggerDev.CreateBulkActionRequestBody.ReplayByFilter.Action
        public var filter: TriggerDev.BulkActionFilter
        public var name: String?
        @Named("targetRegion")
        public var targetRegion: String?

        public init(filter: TriggerDev.BulkActionFilter, name: String? = nil, targetRegion: String? = nil) {
            self.filter = filter
            self.name = name
            self.targetRegion = targetRegion
            self.action = .replay
        }

        private init(action: TriggerDev.CreateBulkActionRequestBody.ReplayByFilter.Action, filter: TriggerDev.BulkActionFilter, name: String?, targetRegion: String?) {
            self.action = action
            self.filter = filter
            self.name = name
            self.targetRegion = targetRegion
        }
    }
}

extension TriggerDev.CreateBulkActionRequestBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplayByRunIds: Hashable, Sendable, JSON.Coded {
        public let action: TriggerDev.CreateBulkActionRequestBody.ReplayByRunIds.Action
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

        private init(action: TriggerDev.CreateBulkActionRequestBody.ReplayByRunIds.Action, runIds: [String], name: String?, targetRegion: String?) {
            self.action = action
            self.runIds = runIds
            self.name = name
            self.targetRegion = targetRegion
        }
    }
}
