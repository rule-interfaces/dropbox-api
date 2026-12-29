import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToYes: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToYes.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .domainInvitesSetInviteNewUserPrefToYes
        }

        private init(tag: Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToYes.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToYes.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToYes {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesSetInviteNewUserPrefToYes = "domain_invites_set_invite_new_user_pref_to_yes"
    }
}
