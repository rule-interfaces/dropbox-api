public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersFullAccount: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var disabled: Bool
        public var email: String
        public var emailVerified: Bool
        public var name: Dropbox.UsersName
        public var accountType: Dropbox.UsersCommonAccountType
        public var isPaired: Bool
        public var locale: String
        public var referralLink: String
        public var rootInfo: Dropbox.CommonRootInfo
        public var profilePhotoUrl: String?
        public var country: String?
        public var team: Dropbox.UsersFullTeam?
        public var teamMemberId: String?

        public init(
            accountId: String,
            disabled: Bool,
            email: String,
            emailVerified: Bool,
            name: Dropbox.UsersName,
            accountType: Dropbox.UsersCommonAccountType,
            isPaired: Bool,
            locale: String,
            referralLink: String,
            rootInfo: Dropbox.CommonRootInfo,
            profilePhotoUrl: String? = nil,
            country: String? = nil,
            team: Dropbox.UsersFullTeam? = nil,
            teamMemberId: String? = nil
        ) {
            self.accountId = accountId
            self.disabled = disabled
            self.email = email
            self.emailVerified = emailVerified
            self.name = name
            self.accountType = accountType
            self.isPaired = isPaired
            self.locale = locale
            self.referralLink = referralLink
            self.rootInfo = rootInfo
            self.profilePhotoUrl = profilePhotoUrl
            self.country = country
            self.team = team
            self.teamMemberId = teamMemberId
        }
    }
}
