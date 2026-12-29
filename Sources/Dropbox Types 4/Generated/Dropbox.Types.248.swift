import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperEnabledUsersGroupRemoval: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperEnabledUsersGroupRemoval.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperEnabledUsersGroupRemoval
        }

        private init(tag: Dropbox.TeamLogEventTypePaperEnabledUsersGroupRemoval.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperEnabledUsersGroupRemoval.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperEnabledUsersGroupRemoval {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperEnabledUsersGroupRemoval = "paper_enabled_users_group_removal"
    }
}
