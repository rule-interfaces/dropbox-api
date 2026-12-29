import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMergeRequestExpiredShownToSecondaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToSecondaryTeam.Tag

        public init() {
            self.tag = .teamMergeRequestExpiredShownToSecondaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToSecondaryTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToSecondaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestExpiredShownToSecondaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestExpiredShownToSecondaryTeam = "team_merge_request_expired_shown_to_secondary_team"
    }
}
