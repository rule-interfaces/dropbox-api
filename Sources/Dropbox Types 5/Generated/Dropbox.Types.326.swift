import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogUserLogInfoNonTeamMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogUserLogInfoNonTeamMember.Tag
        public var accountId: String?
        public var displayName: String?
        public var email: String?

        public init(accountId: String? = nil, displayName: String? = nil, email: String? = nil) {
            self.accountId = accountId
            self.displayName = displayName
            self.email = email
            self.tag = .nonTeamMember
        }

        private init(tag: Dropbox.TeamLogUserLogInfoNonTeamMember.Tag, accountId: String?, displayName: String?, email: String?) {
            self.tag = tag
            self.accountId = accountId
            self.displayName = displayName
            self.email = email
        }
    }
}

extension Dropbox.TeamLogUserLogInfoNonTeamMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogUserLogInfoNonTeamMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nonTeamMember = "non_team_member"
    }
}
