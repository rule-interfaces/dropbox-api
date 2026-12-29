import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestRevokedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestRevokedDetails.Tag
        public var team: String

        public init(team: String) {
            self.team = team
            self.tag = .teamMergeRequestRevokedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestRevokedDetails.Tag, team: String) {
            self.tag = tag
            self.team = team
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestRevokedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestRevokedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestRevokedDetails = "team_merge_request_revoked_details"
    }
}
