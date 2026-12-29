import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamUserSelectorArgTeamMemberId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUserSelectorArgTeamMemberId.Tag
        public var teamMemberId: String?

        public init(teamMemberId: String? = nil) {
            self.teamMemberId = teamMemberId
            self.tag = .teamMemberId
        }

        private init(tag: Dropbox.TeamUserSelectorArgTeamMemberId.Tag, teamMemberId: String?) {
            self.tag = tag
            self.teamMemberId = teamMemberId
        }
    }
}

extension Dropbox.TeamUserSelectorArgTeamMemberId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUserSelectorArgTeamMemberId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberId = "team_member_id"
    }
}
