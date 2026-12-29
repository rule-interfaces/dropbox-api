import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestCanceledShownToSecondaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToSecondaryTeamDetails.Tag
        public var sentBy: String
        public var sentTo: String

        public init(sentBy: String, sentTo: String) {
            self.sentBy = sentBy
            self.sentTo = sentTo
            self.tag = .teamMergeRequestCanceledShownToSecondaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToSecondaryTeamDetails.Tag, sentBy: String, sentTo: String) {
            self.tag = tag
            self.sentBy = sentBy
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToSecondaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToSecondaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestCanceledShownToSecondaryTeamDetails = "team_merge_request_canceled_shown_to_secondary_team_details"
    }
}
