import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberLinkedApps: Hashable, Sendable, JSON.Coded {
        public var linkedApiApps: [Dropbox.TeamApiApp]
        public var teamMemberId: String

        public init(linkedApiApps: [Dropbox.TeamApiApp], teamMemberId: String) {
            self.linkedApiApps = linkedApiApps
            self.teamMemberId = teamMemberId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCustomQuotaResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCustomQuotaResultSuccess.Tag
        public var user: Dropbox.TeamUserSelectorArg
        public var quotaGb: UInt32?

        public init(user: Dropbox.TeamUserSelectorArg, quotaGb: UInt32? = nil) {
            self.user = user
            self.quotaGb = quotaGb
            self.tag = .success
        }

        private init(tag: Dropbox.TeamCustomQuotaResultSuccess.Tag, user: Dropbox.TeamUserSelectorArg, quotaGb: UInt32?) {
            self.tag = tag
            self.user = user
            self.quotaGb = quotaGb
        }
    }
}

extension Dropbox.TeamCustomQuotaResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCustomQuotaResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
