import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestsEmailsRestrictedToTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestsEmailsRestrictedToTeamOnly.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestsEmailsRestrictedToTeamOnly
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestsEmailsRestrictedToTeamOnly.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestsEmailsRestrictedToTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestsEmailsRestrictedToTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestsEmailsRestrictedToTeamOnly = "file_requests_emails_restricted_to_team_only"
    }
}
