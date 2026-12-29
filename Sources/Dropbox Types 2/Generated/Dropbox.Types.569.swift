import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestAcceptedShownToPrimaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToPrimaryTeamDetails.Tag
        public var secondaryTeam: String
        public var sentBy: String

        public init(secondaryTeam: String, sentBy: String) {
            self.secondaryTeam = secondaryTeam
            self.sentBy = sentBy
            self.tag = .teamMergeRequestAcceptedShownToPrimaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToPrimaryTeamDetails.Tag, secondaryTeam: String, sentBy: String) {
            self.tag = tag
            self.secondaryTeam = secondaryTeam
            self.sentBy = sentBy
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToPrimaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToPrimaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestAcceptedShownToPrimaryTeamDetails = "team_merge_request_accepted_shown_to_primary_team_details"
    }
}
