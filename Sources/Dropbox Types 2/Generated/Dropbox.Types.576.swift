import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestRejectedShownToPrimaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToPrimaryTeamDetails.Tag
        public var secondaryTeam: String
        public var sentBy: String

        public init(secondaryTeam: String, sentBy: String) {
            self.secondaryTeam = secondaryTeam
            self.sentBy = sentBy
            self.tag = .teamMergeRequestRejectedShownToPrimaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToPrimaryTeamDetails.Tag, secondaryTeam: String, sentBy: String) {
            self.tag = tag
            self.secondaryTeam = secondaryTeam
            self.sentBy = sentBy
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToPrimaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToPrimaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestRejectedShownToPrimaryTeamDetails = "team_merge_request_rejected_shown_to_primary_team_details"
    }
}
