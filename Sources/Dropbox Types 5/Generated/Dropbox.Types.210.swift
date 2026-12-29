import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContextLogInfoTeamMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContextLogInfoTeamMember.Tag
        public var accountId: String?
        public var displayName: String?
        public var email: String?
        public var memberExternalId: String?
        public var team: Dropbox.TeamLogTeamLogInfo?
        public var teamMemberId: String?

        public init(accountId: String? = nil, displayName: String? = nil, email: String? = nil, memberExternalId: String? = nil, team: Dropbox.TeamLogTeamLogInfo? = nil, teamMemberId: String? = nil) {
            self.accountId = accountId
            self.displayName = displayName
            self.email = email
            self.memberExternalId = memberExternalId
            self.team = team
            self.teamMemberId = teamMemberId
            self.tag = .teamMember
        }

        private init(
            tag: Dropbox.TeamLogContextLogInfoTeamMember.Tag,
            accountId: String?,
            displayName: String?,
            email: String?,
            memberExternalId: String?,
            team: Dropbox.TeamLogTeamLogInfo?,
            teamMemberId: String?
        ) {
            self.tag = tag
            self.accountId = accountId
            self.displayName = displayName
            self.email = email
            self.memberExternalId = memberExternalId
            self.team = team
            self.teamMemberId = teamMemberId
        }
    }
}

extension Dropbox.TeamLogContextLogInfoTeamMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContextLogInfoTeamMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMember = "team_member"
    }
}
