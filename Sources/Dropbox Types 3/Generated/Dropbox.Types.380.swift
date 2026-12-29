import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashAddedTeamEmailDomainAllowlist: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashAddedTeamEmailDomainAllowlist.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashAddedTeamEmailDomainAllowlist
        }

        private init(tag: Dropbox.TeamLogEventTypeDashAddedTeamEmailDomainAllowlist.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashAddedTeamEmailDomainAllowlist.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashAddedTeamEmailDomainAllowlist {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedTeamEmailDomainAllowlist = "dash_added_team_email_domain_allowlist"
    }
}
