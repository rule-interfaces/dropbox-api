import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashRemovedTeamEmailDomainAllowlistDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashRemovedTeamEmailDomainAllowlistDetails.Tag
        public var emailDomain: String

        public init(emailDomain: String) {
            self.emailDomain = emailDomain
            self.tag = .dashRemovedTeamEmailDomainAllowlistDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashRemovedTeamEmailDomainAllowlistDetails.Tag, emailDomain: String) {
            self.tag = tag
            self.emailDomain = emailDomain
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashRemovedTeamEmailDomainAllowlistDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashRemovedTeamEmailDomainAllowlistDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedTeamEmailDomainAllowlistDetails = "dash_removed_team_email_domain_allowlist_details"
    }
}
