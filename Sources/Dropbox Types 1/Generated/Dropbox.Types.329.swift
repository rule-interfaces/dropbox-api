import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToNoDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToNoDetails.Tag

        public init() {
            self.tag = .domainInvitesSetInviteNewUserPrefToNoDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToNoDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToNoDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToNoDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesSetInviteNewUserPrefToNoDetails = "domain_invites_set_invite_new_user_pref_to_no_details"
    }
}
