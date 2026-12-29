import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMergeRequestExpiredShownToPrimaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToPrimaryTeam.Tag

        public init() {
            self.tag = .teamMergeRequestExpiredShownToPrimaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToPrimaryTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToPrimaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToPrimaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestExpiredShownToPrimaryTeam = "team_merge_request_expired_shown_to_primary_team"
    }
}
