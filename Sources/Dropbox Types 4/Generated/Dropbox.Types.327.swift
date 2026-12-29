import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamMergeRequestRejectedShownToSecondaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToSecondaryTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamMergeRequestRejectedShownToSecondaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToSecondaryTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToSecondaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestRejectedShownToSecondaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestRejectedShownToSecondaryTeam = "team_merge_request_rejected_shown_to_secondary_team"
    }
}
