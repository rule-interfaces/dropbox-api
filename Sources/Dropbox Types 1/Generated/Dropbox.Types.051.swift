public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingUserInfo: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var displayName: String
        public var email: String
        public var sameTeam: Bool
        public var teamMemberId: String?

        public init(accountId: String, displayName: String, email: String, sameTeam: Bool, teamMemberId: String? = nil) {
            self.accountId = accountId
            self.displayName = displayName
            self.email = email
            self.sameTeam = sameTeam
            self.teamMemberId = teamMemberId
        }
    }
}
