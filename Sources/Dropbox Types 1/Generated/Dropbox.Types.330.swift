import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToYesDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToYesDetails.Tag

        public init() {
            self.tag = .domainInvitesSetInviteNewUserPrefToYesDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToYesDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToYesDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesSetInviteNewUserPrefToYesDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesSetInviteNewUserPrefToYesDetails = "domain_invites_set_invite_new_user_pref_to_yes_details"
    }
}
