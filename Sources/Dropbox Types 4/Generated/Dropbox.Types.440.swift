import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricItemsModifiedOver3Years: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricItemsModifiedOver3Years.Tag

        public init() {
            self.tag = .itemsModifiedOver3Years
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricItemsModifiedOver3Years.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricItemsModifiedOver3Years.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricItemsModifiedOver3Years {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemsModifiedOver3Years = "items_modified_over_3_years"
    }
}
