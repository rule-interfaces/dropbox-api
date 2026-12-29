import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGuestAdminSignedOutViaTrustedTeamsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGuestAdminSignedOutViaTrustedTeamsDetails.Tag
        public var teamName: String?
        public var trustedTeamName: String?

        public init(teamName: String? = nil, trustedTeamName: String? = nil) {
            self.teamName = teamName
            self.trustedTeamName = trustedTeamName
            self.tag = .guestAdminSignedOutViaTrustedTeamsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGuestAdminSignedOutViaTrustedTeamsDetails.Tag, teamName: String?, trustedTeamName: String?) {
            self.tag = tag
            self.teamName = teamName
            self.trustedTeamName = trustedTeamName
        }
    }
}

extension Dropbox.TeamLogEventDetailsGuestAdminSignedOutViaTrustedTeamsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGuestAdminSignedOutViaTrustedTeamsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminSignedOutViaTrustedTeamsDetails = "guest_admin_signed_out_via_trusted_teams_details"
    }
}
