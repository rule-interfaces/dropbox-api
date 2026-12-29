import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgReplayProjectTeamAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgReplayProjectTeamAdd.Tag

        public init() {
            self.tag = .replayProjectTeamAdd
        }

        private init(tag: Dropbox.TeamLogEventTypeArgReplayProjectTeamAdd.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgReplayProjectTeamAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgReplayProjectTeamAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayProjectTeamAdd = "replay_project_team_add"
    }
}
