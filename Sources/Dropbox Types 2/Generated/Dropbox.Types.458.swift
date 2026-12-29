import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplayProjectTeamDeleteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplayProjectTeamDeleteDetails.Tag

        public init() {
            self.tag = .replayProjectTeamDeleteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsReplayProjectTeamDeleteDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplayProjectTeamDeleteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplayProjectTeamDeleteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayProjectTeamDeleteDetails = "replay_project_team_delete_details"
    }
}
