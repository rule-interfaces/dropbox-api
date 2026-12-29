import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricItemsModifiedOver1Year: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricItemsModifiedOver1Year.Tag

        public init() {
            self.tag = .itemsModifiedOver1Year
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricItemsModifiedOver1Year.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricItemsModifiedOver1Year.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricItemsModifiedOver1Year {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemsModifiedOver1Year = "items_modified_over_1_year"
    }
}
