import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgReplayTeamProjectCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgReplayTeamProjectCreated.Tag

        public init() {
            self.tag = .replayTeamProjectCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgReplayTeamProjectCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgReplayTeamProjectCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgReplayTeamProjectCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayTeamProjectCreated = "replay_team_project_created"
    }
}
