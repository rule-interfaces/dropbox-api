import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeReplayProjectTeamDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeReplayProjectTeamDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .replayProjectTeamDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeReplayProjectTeamDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeReplayProjectTeamDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeReplayProjectTeamDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayProjectTeamDelete = "replay_project_team_delete"
    }
}
