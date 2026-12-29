import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryAdminAlerting: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryAdminAlerting.Tag

        public init() {
            self.tag = .adminAlerting
        }

        private init(tag: Dropbox.TeamLogEventCategoryAdminAlerting.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryAdminAlerting.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryAdminAlerting {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlerting = "admin_alerting"
    }
}
