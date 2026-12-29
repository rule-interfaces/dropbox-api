import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToYes: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToYes.Tag

        public init() {
            self.tag = .domainInvitesSetInviteNewUserPrefToYes
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToYes.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToYes.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToYes {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesSetInviteNewUserPrefToYes = "domain_invites_set_invite_new_user_pref_to_yes"
    }
}
