import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperEnabledUsersGroupAddition: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperEnabledUsersGroupAddition.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperEnabledUsersGroupAddition
        }

        private init(tag: Dropbox.TeamLogEventTypePaperEnabledUsersGroupAddition.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperEnabledUsersGroupAddition.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperEnabledUsersGroupAddition {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperEnabledUsersGroupAddition = "paper_enabled_users_group_addition"
    }
}
