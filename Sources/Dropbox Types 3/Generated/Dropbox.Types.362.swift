import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMergeRequestReminderShownToPrimaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToPrimaryTeam.Tag

        public init() {
            self.tag = .teamMergeRequestReminderShownToPrimaryTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToPrimaryTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToPrimaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestReminderShownToPrimaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestReminderShownToPrimaryTeam = "team_merge_request_reminder_shown_to_primary_team"
    }
}
