import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestSentShownToSecondaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToSecondaryTeamDetails.Tag
        public var sentTo: String

        public init(sentTo: String) {
            self.sentTo = sentTo
            self.tag = .teamMergeRequestSentShownToSecondaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToSecondaryTeamDetails.Tag, sentTo: String) {
            self.tag = tag
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToSecondaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestSentShownToSecondaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestSentShownToSecondaryTeamDetails = "team_merge_request_sent_shown_to_secondary_team_details"
    }
}
