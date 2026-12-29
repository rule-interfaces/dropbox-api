import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActionDetailsTeamInviteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActionDetailsTeamInviteDetails.Tag
        public var inviteMethod: Dropbox.TeamLogInviteMethod
        public var additionalLicensePurchase: Bool?

        public init(inviteMethod: Dropbox.TeamLogInviteMethod, additionalLicensePurchase: Bool? = nil) {
            self.inviteMethod = inviteMethod
            self.additionalLicensePurchase = additionalLicensePurchase
            self.tag = .teamInviteDetails
        }

        private init(tag: Dropbox.TeamLogActionDetailsTeamInviteDetails.Tag, inviteMethod: Dropbox.TeamLogInviteMethod, additionalLicensePurchase: Bool?) {
            self.tag = tag
            self.inviteMethod = inviteMethod
            self.additionalLicensePurchase = additionalLicensePurchase
        }
    }
}

extension Dropbox.TeamLogActionDetailsTeamInviteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActionDetailsTeamInviteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamInviteDetails = "team_invite_details"
    }
}
