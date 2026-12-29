import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeFromDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeFromDetails.Tag
        public var teamName: String

        public init(teamName: String) {
            self.teamName = teamName
            self.tag = .teamMergeFromDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeFromDetails.Tag, teamName: String) {
            self.tag = tag
            self.teamName = teamName
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeFromDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeFromDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeFromDetails = "team_merge_from_details"
    }
}
