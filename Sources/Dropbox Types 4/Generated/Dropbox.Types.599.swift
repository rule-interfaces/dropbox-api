import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogInviteMethodInviteLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogInviteMethodInviteLink.Tag

        public init() {
            self.tag = .inviteLink
        }

        private init(tag: Dropbox.TeamLogInviteMethodInviteLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogInviteMethodInviteLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogInviteMethodInviteLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteLink = "invite_link"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogInviteMethodMemberInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogInviteMethodMemberInvite.Tag

        public init() {
            self.tag = .memberInvite
        }

        private init(tag: Dropbox.TeamLogInviteMethodMemberInvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogInviteMethodMemberInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogInviteMethodMemberInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberInvite = "member_invite"
    }
}
