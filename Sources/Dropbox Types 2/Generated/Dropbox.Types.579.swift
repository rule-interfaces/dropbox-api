import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestReminderShownToSecondaryTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToSecondaryTeamDetails.Tag
        public var sentTo: String

        public init(sentTo: String) {
            self.sentTo = sentTo
            self.tag = .teamMergeRequestReminderShownToSecondaryTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToSecondaryTeamDetails.Tag, sentTo: String) {
            self.tag = tag
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToSecondaryTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestReminderShownToSecondaryTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestReminderShownToSecondaryTeamDetails = "team_merge_request_reminder_shown_to_secondary_team_details"
    }
}
