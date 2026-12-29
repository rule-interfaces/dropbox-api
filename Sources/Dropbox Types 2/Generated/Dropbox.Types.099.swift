import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToNo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToNo.Tag

        public init() {
            self.tag = .domainInvitesSetInviteNewUserPrefToNo
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToNo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToNo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesSetInviteNewUserPrefToNo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesSetInviteNewUserPrefToNo = "domain_invites_set_invite_new_user_pref_to_no"
    }
}
