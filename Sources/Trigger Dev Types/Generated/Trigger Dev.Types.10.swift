import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    public enum DashboardWidgetDisplay: Hashable, Sendable, JSON.Coded {
        indirect case table(`Trigger Dev`.DashboardWidgetDisplay.Table)
        indirect case chart(`Trigger Dev`.DashboardWidgetDisplay.Chart)
        indirect case bigNumber(`Trigger Dev`.DashboardWidgetDisplay.BigNumber)
        indirect case sectionTitle(`Trigger Dev`.DashboardWidgetDisplay.SectionTitle)
        case other(JSON)
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay.Table.TypeValue {
    public var description: String { rawValue }
}

extension `Trigger Dev`.DashboardWidgetDisplay.Table {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case table
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay.Table {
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

extension `Trigger Dev`.DashboardWidgetDisplay.Chart.TypeValue {
    public var description: String { rawValue }
}

extension `Trigger Dev`.DashboardWidgetDisplay.Chart.ChartType {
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

extension `Trigger Dev`.DashboardWidgetDisplay.Chart.SortDirection {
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

extension `Trigger Dev`.DashboardWidgetDisplay.Chart.Aggregation {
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

extension `Trigger Dev`.DashboardWidgetDisplay.Chart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chart
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay.Chart {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bar
        case line
        case other(String)
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay.Chart {
    public enum SortDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay.Chart {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case avg
        case count
        case min
        case max
        case other(String)
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay.BigNumber.TypeValue {
    public var description: String { rawValue }
}

extension `Trigger Dev`.DashboardWidgetDisplay.BigNumber.Aggregation {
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

extension `Trigger Dev`.DashboardWidgetDisplay.BigNumber.SortDirection {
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

extension `Trigger Dev`.DashboardWidgetDisplay.BigNumber {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bignumber
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay.BigNumber {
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

extension `Trigger Dev`.DashboardWidgetDisplay.BigNumber {
    public enum SortDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay.SectionTitle.TypeValue {
    public var description: String { rawValue }
}

extension `Trigger Dev`.DashboardWidgetDisplay.SectionTitle {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case title
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("chart") { return .chart(try `Trigger Dev`.DashboardWidgetDisplay.Chart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bignumber") { return .bigNumber(try `Trigger Dev`.DashboardWidgetDisplay.BigNumber.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("table") { return .table(try `Trigger Dev`.DashboardWidgetDisplay.Table.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("title") { return .sectionTitle(try `Trigger Dev`.DashboardWidgetDisplay.SectionTitle.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .table(let value): try `Trigger Dev`.DashboardWidgetDisplay.Table.coder.json(value)
                case .chart(let value): try `Trigger Dev`.DashboardWidgetDisplay.Chart.coder.json(value)
                case .bigNumber(let value): try `Trigger Dev`.DashboardWidgetDisplay.BigNumber.coder.json(value)
                case .sectionTitle(let value): try `Trigger Dev`.DashboardWidgetDisplay.SectionTitle.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Table: Hashable, Sendable, JSON.Coded {
        public let type: `Trigger Dev`.DashboardWidgetDisplay.Table.TypeValue
        @Named("prettyFormatting")
        public var prettyFormatting: Bool?
        public var sorting: [`Trigger Dev`.DashboardWidgetDisplay.Table.Sorting]?

        public init(prettyFormatting: Bool? = nil, sorting: [`Trigger Dev`.DashboardWidgetDisplay.Table.Sorting]? = nil) {
            self.prettyFormatting = prettyFormatting
            self.sorting = sorting
            self.type = .table
        }

        private init(type: `Trigger Dev`.DashboardWidgetDisplay.Table.TypeValue, prettyFormatting: Bool?, sorting: [`Trigger Dev`.DashboardWidgetDisplay.Table.Sorting]?) {
            self.type = type
            self.prettyFormatting = prettyFormatting
            self.sorting = sorting
        }
    }
}

extension `Trigger Dev`.DashboardWidgetDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chart: Hashable, Sendable, JSON.Coded {
        public let type: `Trigger Dev`.DashboardWidgetDisplay.Chart.TypeValue
        @Named("chartType")
        public var chartType: `Trigger Dev`.DashboardWidgetDisplay.Chart.ChartType
        @Named("yAxisColumns")
        public var yAxisColumns: [String]
        public var stacked: Bool
        @Named("sortDirection")
        public var sortDirection: `Trigger Dev`.DashboardWidgetDisplay.Chart.SortDirection
        public var aggregation: `Trigger Dev`.DashboardWidgetDisplay.Chart.Aggregation
        @Named("xAxisColumn")
        public var xAxisColumn: String?
        @Named("groupByColumn")
        public var groupByColumn: String?
        @Named("sortByColumn")
        public var sortByColumn: String?
        @Named("seriesColors")
        public var seriesColors: [String: String]?

        public init(
            chartType: `Trigger Dev`.DashboardWidgetDisplay.Chart.ChartType,
            yAxisColumns: [String],
            stacked: Bool,
            sortDirection: `Trigger Dev`.DashboardWidgetDisplay.Chart.SortDirection,
            aggregation: `Trigger Dev`.DashboardWidgetDisplay.Chart.Aggregation,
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
            type: `Trigger Dev`.DashboardWidgetDisplay.Chart.TypeValue,
            chartType: `Trigger Dev`.DashboardWidgetDisplay.Chart.ChartType,
            yAxisColumns: [String],
            stacked: Bool,
            sortDirection: `Trigger Dev`.DashboardWidgetDisplay.Chart.SortDirection,
            aggregation: `Trigger Dev`.DashboardWidgetDisplay.Chart.Aggregation,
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

extension `Trigger Dev`.DashboardWidgetDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigNumber: Hashable, Sendable, JSON.Coded {
        public let type: `Trigger Dev`.DashboardWidgetDisplay.BigNumber.TypeValue
        public var column: String
        public var aggregation: `Trigger Dev`.DashboardWidgetDisplay.BigNumber.Aggregation
        @Named("sortDirection")
        public var sortDirection: `Trigger Dev`.DashboardWidgetDisplay.BigNumber.SortDirection?
        public var abbreviate: Bool?
        public var prefix: String?
        public var suffix: String?

        public init(
            column: String,
            aggregation: `Trigger Dev`.DashboardWidgetDisplay.BigNumber.Aggregation,
            sortDirection: `Trigger Dev`.DashboardWidgetDisplay.BigNumber.SortDirection? = nil,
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
            type: `Trigger Dev`.DashboardWidgetDisplay.BigNumber.TypeValue,
            column: String,
            aggregation: `Trigger Dev`.DashboardWidgetDisplay.BigNumber.Aggregation,
            sortDirection: `Trigger Dev`.DashboardWidgetDisplay.BigNumber.SortDirection?,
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

extension `Trigger Dev`.DashboardWidgetDisplay {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SectionTitle: Hashable, Sendable, JSON.Coded {
        public let type: `Trigger Dev`.DashboardWidgetDisplay.SectionTitle.TypeValue

        public init() {
            self.type = .title
        }

        private init(type: `Trigger Dev`.DashboardWidgetDisplay.SectionTitle.TypeValue) {
            self.type = type
        }
    }
}
