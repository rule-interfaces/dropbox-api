import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamMergeRequestReminder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamMergeRequestReminder.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamMergeRequestReminder
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamMergeRequestReminder.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestReminder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestReminder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestReminder = "team_merge_request_reminder"
    }
}
