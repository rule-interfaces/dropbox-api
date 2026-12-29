import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileRequestsEmailsRestrictedToTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileRequestsEmailsRestrictedToTeamOnly.Tag

        public init() {
            self.tag = .fileRequestsEmailsRestrictedToTeamOnly
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileRequestsEmailsRestrictedToTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileRequestsEmailsRestrictedToTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileRequestsEmailsRestrictedToTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestsEmailsRestrictedToTeamOnly = "file_requests_emails_restricted_to_team_only"
    }
}
