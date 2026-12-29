import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestCanceledShownToPrimaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToPrimaryTeamDetails.Tag
        public var secondaryTeam: String
        public var sentBy: String

        public init(secondaryTeam: String, sentBy: String) {
            self.secondaryTeam = secondaryTeam
            self.sentBy = sentBy
            self.tag = .teamMergeRequestCanceledShownToPrimaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToPrimaryTeamDetails.Tag, secondaryTeam: String, sentBy: String) {
            self.tag = tag
            self.secondaryTeam = secondaryTeam
            self.sentBy = sentBy
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToPrimaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledShownToPrimaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestCanceledShownToPrimaryTeamDetails = "team_merge_request_canceled_shown_to_primary_team_details"
    }
}
