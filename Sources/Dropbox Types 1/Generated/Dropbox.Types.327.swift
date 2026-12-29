import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainInvitesEmailExistingUsersDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainInvitesEmailExistingUsersDetails.Tag
        public var domainName: String
        public var numRecipients: UInt64

        public init(domainName: String, numRecipients: UInt64) {
            self.domainName = domainName
            self.numRecipients = numRecipients
            self.tag = .domainInvitesEmailExistingUsersDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainInvitesEmailExistingUsersDetails.Tag, domainName: String, numRecipients: UInt64) {
            self.tag = tag
            self.domainName = domainName
            self.numRecipients = numRecipients
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesEmailExistingUsersDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesEmailExistingUsersDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesEmailExistingUsersDetails = "domain_invites_email_existing_users_details"
    }
}
