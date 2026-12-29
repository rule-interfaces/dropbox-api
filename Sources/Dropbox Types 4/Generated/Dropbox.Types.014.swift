import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeReplayTeamProjectCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeReplayTeamProjectCreated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .replayTeamProjectCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeReplayTeamProjectCreated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeReplayTeamProjectCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeReplayTeamProjectCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayTeamProjectCreated = "replay_team_project_created"
    }
}
