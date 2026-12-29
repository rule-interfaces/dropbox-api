import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamMergeRequestReminderShownToPrimaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToPrimaryTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamMergeRequestReminderShownToPrimaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToPrimaryTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToPrimaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestReminderShownToPrimaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestReminderShownToPrimaryTeam = "team_merge_request_reminder_shown_to_primary_team"
    }
}
