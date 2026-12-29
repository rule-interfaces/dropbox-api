import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperEnabledUsersGroupRemoval: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupRemoval.Tag

        public init() {
            self.tag = .paperEnabledUsersGroupRemoval
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupRemoval.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupRemoval.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperEnabledUsersGroupRemoval {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperEnabledUsersGroupRemoval = "paper_enabled_users_group_removal"
    }
}
