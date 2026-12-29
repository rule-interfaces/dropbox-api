import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToNo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToNo.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .domainInvitesSetInviteNewUserPrefToNo
        }

        private init(tag: Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToNo.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToNo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDomainInvitesSetInviteNewUserPrefToNo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesSetInviteNewUserPrefToNo = "domain_invites_set_invite_new_user_pref_to_no"
    }
}
