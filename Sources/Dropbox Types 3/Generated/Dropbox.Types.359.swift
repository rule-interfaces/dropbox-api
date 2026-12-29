import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMergeRequestRejectedShownToPrimaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToPrimaryTeam.Tag

        public init() {
            self.tag = .teamMergeRequestRejectedShownToPrimaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToPrimaryTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToPrimaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestRejectedShownToPrimaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestRejectedShownToPrimaryTeam = "team_merge_request_rejected_shown_to_primary_team"
    }
}
