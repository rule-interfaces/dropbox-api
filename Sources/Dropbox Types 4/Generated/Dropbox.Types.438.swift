import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricItemsInternallyOwned: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricItemsInternallyOwned.Tag

        public init() {
            self.tag = .itemsInternallyOwned
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricItemsInternallyOwned.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricItemsInternallyOwned.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricItemsInternallyOwned {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemsInternallyOwned = "items_internally_owned"
    }
}
