import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestReminderShownToPrimaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToPrimaryTeamDetails.Tag
        public var secondaryTeam: String
        public var sentTo: String

        public init(secondaryTeam: String, sentTo: String) {
            self.secondaryTeam = secondaryTeam
            self.sentTo = sentTo
            self.tag = .teamMergeRequestReminderShownToPrimaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToPrimaryTeamDetails.Tag, secondaryTeam: String, sentTo: String) {
            self.tag = tag
            self.secondaryTeam = secondaryTeam
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToPrimaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToPrimaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestReminderShownToPrimaryTeamDetails = "team_merge_request_reminder_shown_to_primary_team_details"
    }
}
