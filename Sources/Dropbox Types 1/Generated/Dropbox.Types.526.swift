import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountCapturePolicyInvitedUsers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountCapturePolicyInvitedUsers.Tag

        public init() {
            self.tag = .invitedUsers
        }

        private init(tag: Dropbox.TeamLogAccountCapturePolicyInvitedUsers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountCapturePolicyInvitedUsers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountCapturePolicyInvitedUsers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitedUsers = "invited_users"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminEmailRemindersPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminEmailRemindersPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogAdminEmailRemindersPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminEmailRemindersPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminEmailRemindersPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
