import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricItemsAll: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricItemsAll.Tag

        public init() {
            self.tag = .itemsAll
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricItemsAll.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricItemsAll.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricItemsAll {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemsAll = "items_all"
    }
}
