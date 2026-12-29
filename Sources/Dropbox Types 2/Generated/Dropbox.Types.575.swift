import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestExpiredShownToSecondaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToSecondaryTeamDetails.Tag
        public var sentTo: String

        public init(sentTo: String) {
            self.sentTo = sentTo
            self.tag = .teamMergeRequestExpiredShownToSecondaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToSecondaryTeamDetails.Tag, sentTo: String) {
            self.tag = tag
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToSecondaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredShownToSecondaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestExpiredShownToSecondaryTeamDetails = "team_merge_request_expired_shown_to_secondary_team_details"
    }
}
