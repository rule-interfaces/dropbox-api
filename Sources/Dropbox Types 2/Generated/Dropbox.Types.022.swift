import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashAddedTeamEmailDomainAllowlist: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashAddedTeamEmailDomainAllowlist.Tag

        public init() {
            self.tag = .dashAddedTeamEmailDomainAllowlist
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashAddedTeamEmailDomainAllowlist.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashAddedTeamEmailDomainAllowlist.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashAddedTeamEmailDomainAllowlist {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedTeamEmailDomainAllowlist = "dash_added_team_email_domain_allowlist"
    }
}
