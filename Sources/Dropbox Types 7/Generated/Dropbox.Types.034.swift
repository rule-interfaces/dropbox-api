public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersBasicAccount: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var disabled: Bool
        public var email: String
        public var emailVerified: Bool
        public var name: Dropbox.UsersName
        public var isTeammate: Bool
        public var profilePhotoUrl: String?
        public var teamMemberId: String?

        public init(accountId: String, disabled: Bool, email: String, emailVerified: Bool, name: Dropbox.UsersName, isTeammate: Bool, profilePhotoUrl: String? = nil, teamMemberId: String? = nil) {
            self.accountId = accountId
            self.disabled = disabled
            self.email = email
            self.emailVerified = emailVerified
            self.name = name
            self.isTeammate = isTeammate
            self.profilePhotoUrl = profilePhotoUrl
            self.teamMemberId = teamMemberId
        }
    }
}
