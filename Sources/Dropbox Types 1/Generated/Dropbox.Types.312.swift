import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashAddedTeamEmailDomainAllowlistDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashAddedTeamEmailDomainAllowlistDetails.Tag
        public var emailDomain: String

        public init(emailDomain: String) {
            self.emailDomain = emailDomain
            self.tag = .dashAddedTeamEmailDomainAllowlistDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashAddedTeamEmailDomainAllowlistDetails.Tag, emailDomain: String) {
            self.tag = tag
            self.emailDomain = emailDomain
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashAddedTeamEmailDomainAllowlistDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashAddedTeamEmailDomainAllowlistDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedTeamEmailDomainAllowlistDetails = "dash_added_team_email_domain_allowlist_details"
    }
}
