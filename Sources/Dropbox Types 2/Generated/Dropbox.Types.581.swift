import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestSentShownToPrimaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToPrimaryTeamDetails.Tag
        public var secondaryTeam: String
        public var sentTo: String

        public init(secondaryTeam: String, sentTo: String) {
            self.secondaryTeam = secondaryTeam
            self.sentTo = sentTo
            self.tag = .teamMergeRequestSentShownToPrimaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToPrimaryTeamDetails.Tag, secondaryTeam: String, sentTo: String) {
            self.tag = tag
            self.secondaryTeam = secondaryTeam
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToPrimaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToPrimaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestSentShownToPrimaryTeamDetails = "team_merge_request_sent_shown_to_primary_team_details"
    }
}
