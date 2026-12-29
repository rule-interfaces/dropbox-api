import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestRejectedShownToSecondaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToSecondaryTeamDetails.Tag
        public var sentBy: String

        public init(sentBy: String) {
            self.sentBy = sentBy
            self.tag = .teamMergeRequestRejectedShownToSecondaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToSecondaryTeamDetails.Tag, sentBy: String) {
            self.tag = tag
            self.sentBy = sentBy
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToSecondaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestRejectedShownToSecondaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestRejectedShownToSecondaryTeamDetails = "team_merge_request_rejected_shown_to_secondary_team_details"
    }
}
