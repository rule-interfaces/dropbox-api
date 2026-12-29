import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplayTeamProjectCreatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplayTeamProjectCreatedDetails.Tag
        public var name: String

        public init(name: String) {
            self.name = name
            self.tag = .replayTeamProjectCreatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsReplayTeamProjectCreatedDetails.Tag, name: String) {
            self.tag = tag
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplayTeamProjectCreatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplayTeamProjectCreatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayTeamProjectCreatedDetails = "replay_team_project_created_details"
    }
}
