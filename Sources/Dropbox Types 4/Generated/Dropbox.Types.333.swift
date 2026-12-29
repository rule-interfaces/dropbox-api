import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamMergeRequestSentShownToSecondaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToSecondaryTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamMergeRequestSentShownToSecondaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToSecondaryTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToSecondaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestSentShownToSecondaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestSentShownToSecondaryTeam = "team_merge_request_sent_shown_to_secondary_team"
    }
}
