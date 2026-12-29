import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMergeRequestCanceledShownToPrimaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToPrimaryTeam.Tag

        public init() {
            self.tag = .teamMergeRequestCanceledShownToPrimaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToPrimaryTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToPrimaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceledShownToPrimaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestCanceledShownToPrimaryTeam = "team_merge_request_canceled_shown_to_primary_team"
    }
}
