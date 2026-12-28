import Coder_Macros
public import JSON
public import JSON_Macros

extension TriggerDev {
    public enum DashboardWidgetDisplay: Hashable, Sendable, JSON.Coded {
        indirect case table(TriggerDev.DashboardWidgetDisplay.Table)
        indirect case chart(TriggerDev.DashboardWidgetDisplay.Chart)
        indirect case bigNumber(TriggerDev.DashboardWidgetDisplay.BigNumber)
        indirect case sectionTitle(TriggerDev.DashboardWidgetDisplay.SectionTitle)
        case other(JSON)
    }
}

extension TriggerDev.DashboardWidgetDisplay.Table.TypeValue {
    public var description: String { rawValue }
}

extension TriggerDev.DashboardWidgetDisplay.Table {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case table
    }
}

extension TriggerDev.DashboardWidgetDisplay.Table {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sorting: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var desc: Bool?

        public init(id: String? = nil, desc: Bool? = nil) {
            self.id = id
            self.desc = desc
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay.Chart.TypeValue {
    public var description: String { rawValue }
}

extension TriggerDev.DashboardWidgetDisplay.Chart.ChartType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bar": .bar
            case "line": .line
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bar: "bar"
        case .line: "line"
        case .other(let value): value
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay.Chart.SortDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay.Chart.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "avg": .avg
            case "count": .count
            case "min": .min
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .avg: "avg"
        case .count: "count"
        case .min: "min"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay.Chart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chart
    }
}

extension TriggerDev.DashboardWidgetDisplay.Chart {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bar
        case line
        case other(String)
    }
}

extension TriggerDev.DashboardWidgetDisplay.Chart {
    public enum SortDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension TriggerDev.DashboardWidgetDisplay.Chart {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case avg
        case count
        case min
        case max
        case other(String)
    }
}

extension TriggerDev.DashboardWidgetDisplay.BigNumber.TypeValue {
    public var description: String { rawValue }
}

extension TriggerDev.DashboardWidgetDisplay.BigNumber.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "avg": .avg
            case "count": .count
            case "min": .min
            case "max": .max
            case "first": .first
            case "last": .last
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .avg: "avg"
        case .count: "count"
        case .min: "min"
        case .max: "max"
        case .first: "first"
        case .last: "last"
        case .other(let value): value
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay.BigNumber.SortDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay.BigNumber {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bignumber
    }
}

extension TriggerDev.DashboardWidgetDisplay.BigNumber {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case avg
        case count
        case min
        case max
        case first
        case last
        case other(String)
    }
}

extension TriggerDev.DashboardWidgetDisplay.BigNumber {
    public enum SortDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension TriggerDev.DashboardWidgetDisplay.SectionTitle.TypeValue {
    public var description: String { rawValue }
}

extension TriggerDev.DashboardWidgetDisplay.SectionTitle {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case title
    }
}

extension TriggerDev.DashboardWidgetDisplay {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("chart") { return .chart(try TriggerDev.DashboardWidgetDisplay.Chart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bignumber") { return .bigNumber(try TriggerDev.DashboardWidgetDisplay.BigNumber.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("table") { return .table(try TriggerDev.DashboardWidgetDisplay.Table.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("title") { return .sectionTitle(try TriggerDev.DashboardWidgetDisplay.SectionTitle.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .table(let value): try TriggerDev.DashboardWidgetDisplay.Table.coder.json(value)
                case .chart(let value): try TriggerDev.DashboardWidgetDisplay.Chart.coder.json(value)
                case .bigNumber(let value): try TriggerDev.DashboardWidgetDisplay.BigNumber.coder.json(value)
                case .sectionTitle(let value): try TriggerDev.DashboardWidgetDisplay.SectionTitle.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.DashboardWidgetDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Table: Hashable, Sendable, JSON.Coded {
        public let type: TriggerDev.DashboardWidgetDisplay.Table.TypeValue
        @Named("prettyFormatting")
        public var prettyFormatting: Bool?
        public var sorting: [TriggerDev.DashboardWidgetDisplay.Table.Sorting]?

        public init(prettyFormatting: Bool? = nil, sorting: [TriggerDev.DashboardWidgetDisplay.Table.Sorting]? = nil) {
            self.prettyFormatting = prettyFormatting
            self.sorting = sorting
            self.type = .table
        }

        private init(type: TriggerDev.DashboardWidgetDisplay.Table.TypeValue, prettyFormatting: Bool?, sorting: [TriggerDev.DashboardWidgetDisplay.Table.Sorting]?) {
            self.type = type
            self.prettyFormatting = prettyFormatting
            self.sorting = sorting
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chart: Hashable, Sendable, JSON.Coded {
        public let type: TriggerDev.DashboardWidgetDisplay.Chart.TypeValue
        @Named("chartType")
        public var chartType: TriggerDev.DashboardWidgetDisplay.Chart.ChartType
        @Named("yAxisColumns")
        public var yAxisColumns: [String]
        public var stacked: Bool
        @Named("sortDirection")
        public var sortDirection: TriggerDev.DashboardWidgetDisplay.Chart.SortDirection
        public var aggregation: TriggerDev.DashboardWidgetDisplay.Chart.Aggregation
        @Named("xAxisColumn")
        public var xAxisColumn: String?
        @Named("groupByColumn")
        public var groupByColumn: String?
        @Named("sortByColumn")
        public var sortByColumn: String?
        @Named("seriesColors")
        public var seriesColors: [String: String]?

        public init(
            chartType: TriggerDev.DashboardWidgetDisplay.Chart.ChartType,
            yAxisColumns: [String],
            stacked: Bool,
            sortDirection: TriggerDev.DashboardWidgetDisplay.Chart.SortDirection,
            aggregation: TriggerDev.DashboardWidgetDisplay.Chart.Aggregation,
            xAxisColumn: String? = nil,
            groupByColumn: String? = nil,
            sortByColumn: String? = nil,
            seriesColors: [String: String]? = nil
        ) {
            self.chartType = chartType
            self.yAxisColumns = yAxisColumns
            self.stacked = stacked
            self.sortDirection = sortDirection
            self.aggregation = aggregation
            self.xAxisColumn = xAxisColumn
            self.groupByColumn = groupByColumn
            self.sortByColumn = sortByColumn
            self.seriesColors = seriesColors
            self.type = .chart
        }

        private init(
            type: TriggerDev.DashboardWidgetDisplay.Chart.TypeValue,
            chartType: TriggerDev.DashboardWidgetDisplay.Chart.ChartType,
            yAxisColumns: [String],
            stacked: Bool,
            sortDirection: TriggerDev.DashboardWidgetDisplay.Chart.SortDirection,
            aggregation: TriggerDev.DashboardWidgetDisplay.Chart.Aggregation,
            xAxisColumn: String?,
            groupByColumn: String?,
            sortByColumn: String?,
            seriesColors: [String: String]?
        ) {
            self.type = type
            self.chartType = chartType
            self.yAxisColumns = yAxisColumns
            self.stacked = stacked
            self.sortDirection = sortDirection
            self.aggregation = aggregation
            self.xAxisColumn = xAxisColumn
            self.groupByColumn = groupByColumn
            self.sortByColumn = sortByColumn
            self.seriesColors = seriesColors
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigNumber: Hashable, Sendable, JSON.Coded {
        public let type: TriggerDev.DashboardWidgetDisplay.BigNumber.TypeValue
        public var column: String
        public var aggregation: TriggerDev.DashboardWidgetDisplay.BigNumber.Aggregation
        @Named("sortDirection")
        public var sortDirection: TriggerDev.DashboardWidgetDisplay.BigNumber.SortDirection?
        public var abbreviate: Bool?
        public var prefix: String?
        public var suffix: String?

        public init(
            column: String,
            aggregation: TriggerDev.DashboardWidgetDisplay.BigNumber.Aggregation,
            sortDirection: TriggerDev.DashboardWidgetDisplay.BigNumber.SortDirection? = nil,
            abbreviate: Bool? = nil,
            prefix: String? = nil,
            suffix: String? = nil
        ) {
            self.column = column
            self.aggregation = aggregation
            self.sortDirection = sortDirection
            self.abbreviate = abbreviate
            self.prefix = prefix
            self.suffix = suffix
            self.type = .bignumber
        }

        private init(
            type: TriggerDev.DashboardWidgetDisplay.BigNumber.TypeValue,
            column: String,
            aggregation: TriggerDev.DashboardWidgetDisplay.BigNumber.Aggregation,
            sortDirection: TriggerDev.DashboardWidgetDisplay.BigNumber.SortDirection?,
            abbreviate: Bool?,
            prefix: String?,
            suffix: String?
        ) {
            self.type = type
            self.column = column
            self.aggregation = aggregation
            self.sortDirection = sortDirection
            self.abbreviate = abbreviate
            self.prefix = prefix
            self.suffix = suffix
        }
    }
}

extension TriggerDev.DashboardWidgetDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SectionTitle: Hashable, Sendable, JSON.Coded {
        public let type: TriggerDev.DashboardWidgetDisplay.SectionTitle.TypeValue

        public init() {
            self.type = .title
        }

        private init(type: TriggerDev.DashboardWidgetDisplay.SectionTitle.TypeValue) {
            self.type = type
        }
    }
}
