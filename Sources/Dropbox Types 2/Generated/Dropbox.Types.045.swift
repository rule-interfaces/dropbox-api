import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashRemovedTeamEmailDomainAllowlist: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashRemovedTeamEmailDomainAllowlist.Tag

        public init() {
            self.tag = .dashRemovedTeamEmailDomainAllowlist
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashRemovedTeamEmailDomainAllowlist.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashRemovedTeamEmailDomainAllowlist.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashRemovedTeamEmailDomainAllowlist {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedTeamEmailDomainAllowlist = "dash_removed_team_email_domain_allowlist"
    }
}
