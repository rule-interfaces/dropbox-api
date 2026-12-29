import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricItemsOutsideAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricItemsOutsideAccess.Tag

        public init() {
            self.tag = .itemsOutsideAccess
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricItemsOutsideAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricItemsOutsideAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricItemsOutsideAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemsOutsideAccess = "items_outside_access"
    }
}
