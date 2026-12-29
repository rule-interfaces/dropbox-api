import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportCategoryStaleAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportCategoryStaleAccess.Tag

        public init() {
            self.tag = .staleAccess
        }

        private init(tag: Dropbox.TeamLogProtectReportCategoryStaleAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportCategoryStaleAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportCategoryStaleAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case staleAccess = "stale_access"
    }
}
