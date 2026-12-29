import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDomainInvitesEmailExistingUsers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDomainInvitesEmailExistingUsers.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .domainInvitesEmailExistingUsers
        }

        private init(tag: Dropbox.TeamLogEventTypeDomainInvitesEmailExistingUsers.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDomainInvitesEmailExistingUsers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDomainInvitesEmailExistingUsers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesEmailExistingUsers = "domain_invites_email_existing_users"
    }
}
