import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamMergeRequestAutoCanceled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamMergeRequestAutoCanceled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamMergeRequestAutoCanceled
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamMergeRequestAutoCanceled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestAutoCanceled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamMergeRequestAutoCanceled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestAutoCanceled = "team_merge_request_auto_canceled"
    }
}
