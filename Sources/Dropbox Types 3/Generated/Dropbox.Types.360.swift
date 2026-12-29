import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMergeRequestRejectedShownToSecondaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToSecondaryTeam.Tag

        public init() {
            self.tag = .teamMergeRequestRejectedShownToSecondaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToSecondaryTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToSecondaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToSecondaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestRejectedShownToSecondaryTeam = "team_merge_request_rejected_shown_to_secondary_team"
    }
}
