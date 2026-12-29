import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestReminderDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestReminderDetails.Tag
        public var requestReminderDetails: Dropbox.TeamLogTeamMergeRequestReminderExtraDetails

        public init(requestReminderDetails: Dropbox.TeamLogTeamMergeRequestReminderExtraDetails) {
            self.requestReminderDetails = requestReminderDetails
            self.tag = .teamMergeRequestReminderDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestReminderDetails.Tag, requestReminderDetails: Dropbox.TeamLogTeamMergeRequestReminderExtraDetails) {
            self.tag = tag
            self.requestReminderDetails = requestReminderDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestReminderDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestReminderDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestReminderDetails = "team_merge_request_reminder_details"
    }
}
