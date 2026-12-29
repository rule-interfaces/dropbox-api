import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplayProjectTeamAddDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplayProjectTeamAddDetails.Tag

        public init() {
            self.tag = .replayProjectTeamAddDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsReplayProjectTeamAddDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplayProjectTeamAddDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplayProjectTeamAddDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayProjectTeamAddDetails = "replay_project_team_add_details"
    }
}
