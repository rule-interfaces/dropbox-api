import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamMergeRequestRejectedShownToPrimaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToPrimaryTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamMergeRequestRejectedShownToPrimaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToPrimaryTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToPrimaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToPrimaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestRejectedShownToPrimaryTeam = "team_merge_request_rejected_shown_to_primary_team"
    }
}
