import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestAcceptedShownToSecondaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToSecondaryTeamDetails.Tag
        public var primaryTeam: String
        public var sentBy: String

        public init(primaryTeam: String, sentBy: String) {
            self.primaryTeam = primaryTeam
            self.sentBy = sentBy
            self.tag = .teamMergeRequestAcceptedShownToSecondaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToSecondaryTeamDetails.Tag, primaryTeam: String, sentBy: String) {
            self.tag = tag
            self.primaryTeam = primaryTeam
            self.sentBy = sentBy
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToSecondaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedShownToSecondaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestAcceptedShownToSecondaryTeamDetails = "team_merge_request_accepted_shown_to_secondary_team_details"
    }
}
