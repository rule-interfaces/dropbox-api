import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContextLogInfoTrustedNonTeamMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContextLogInfoTrustedNonTeamMember.Tag
        public var trustedNonTeamMemberType: Dropbox.TeamLogTrustedNonTeamMemberType
        public var accountId: String?
        public var displayName: String?
        public var email: String?
        public var team: Dropbox.TeamLogTeamLogInfo?

        public init(
            trustedNonTeamMemberType: Dropbox.TeamLogTrustedNonTeamMemberType,
            accountId: String? = nil,
            displayName: String? = nil,
            email: String? = nil,
            team: Dropbox.TeamLogTeamLogInfo? = nil
        ) {
            self.trustedNonTeamMemberType = trustedNonTeamMemberType
            self.accountId = accountId
            self.displayName = displayName
            self.email = email
            self.team = team
            self.tag = .trustedNonTeamMember
        }

        private init(
            tag: Dropbox.TeamLogContextLogInfoTrustedNonTeamMember.Tag,
            trustedNonTeamMemberType: Dropbox.TeamLogTrustedNonTeamMemberType,
            accountId: String?,
            displayName: String?,
            email: String?,
            team: Dropbox.TeamLogTeamLogInfo?
        ) {
            self.tag = tag
            self.trustedNonTeamMemberType = trustedNonTeamMemberType
            self.accountId = accountId
            self.displayName = displayName
            self.email = email
            self.team = team
        }
    }
}

extension Dropbox.TeamLogContextLogInfoTrustedNonTeamMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContextLogInfoTrustedNonTeamMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trustedNonTeamMember = "trusted_non_team_member"
    }
}
