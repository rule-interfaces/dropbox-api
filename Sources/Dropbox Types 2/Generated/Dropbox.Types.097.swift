import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainInvitesEmailExistingUsers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainInvitesEmailExistingUsers.Tag

        public init() {
            self.tag = .domainInvitesEmailExistingUsers
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainInvitesEmailExistingUsers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesEmailExistingUsers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesEmailExistingUsers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesEmailExistingUsers = "domain_invites_email_existing_users"
    }
}
