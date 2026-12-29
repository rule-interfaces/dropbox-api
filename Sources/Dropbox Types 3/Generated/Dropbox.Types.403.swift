import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashRemovedTeamEmailDomainAllowlist: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashRemovedTeamEmailDomainAllowlist.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashRemovedTeamEmailDomainAllowlist
        }

        private init(tag: Dropbox.TeamLogEventTypeDashRemovedTeamEmailDomainAllowlist.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashRemovedTeamEmailDomainAllowlist.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashRemovedTeamEmailDomainAllowlist {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedTeamEmailDomainAllowlist = "dash_removed_team_email_domain_allowlist"
    }
}
