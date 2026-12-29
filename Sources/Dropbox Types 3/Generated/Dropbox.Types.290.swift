import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperEnabledUsersGroupAddition: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupAddition.Tag

        public init() {
            self.tag = .paperEnabledUsersGroupAddition
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupAddition.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupAddition.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupAddition {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperEnabledUsersGroupAddition = "paper_enabled_users_group_addition"
    }
}
