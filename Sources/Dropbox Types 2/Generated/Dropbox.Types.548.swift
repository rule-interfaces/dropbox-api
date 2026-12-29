import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestsEmailsRestrictedToTeamOnlyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestsEmailsRestrictedToTeamOnlyDetails.Tag

        public init() {
            self.tag = .fileRequestsEmailsRestrictedToTeamOnlyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRequestsEmailsRestrictedToTeamOnlyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestsEmailsRestrictedToTeamOnlyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestsEmailsRestrictedToTeamOnlyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestsEmailsRestrictedToTeamOnlyDetails = "file_requests_emails_restricted_to_team_only_details"
    }
}
