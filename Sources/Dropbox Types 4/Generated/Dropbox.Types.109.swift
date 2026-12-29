import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeReplayProjectTeamAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeReplayProjectTeamAdd.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .replayProjectTeamAdd
        }

        private init(tag: Dropbox.TeamLogEventTypeReplayProjectTeamAdd.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeReplayProjectTeamAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeReplayProjectTeamAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayProjectTeamAdd = "replay_project_team_add"
    }
}
