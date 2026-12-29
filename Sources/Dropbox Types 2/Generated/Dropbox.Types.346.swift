import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGuestAdminSignedInViaTrustedTeamsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGuestAdminSignedInViaTrustedTeamsDetails.Tag
        public var teamName: String?
        public var trustedTeamName: String?

        public init(teamName: String? = nil, trustedTeamName: String? = nil) {
            self.teamName = teamName
            self.trustedTeamName = trustedTeamName
            self.tag = .guestAdminSignedInViaTrustedTeamsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGuestAdminSignedInViaTrustedTeamsDetails.Tag, teamName: String?, trustedTeamName: String?) {
            self.tag = tag
            self.teamName = teamName
            self.trustedTeamName = trustedTeamName
        }
    }
}

extension Dropbox.TeamLogEventDetailsGuestAdminSignedInViaTrustedTeamsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGuestAdminSignedInViaTrustedTeamsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminSignedInViaTrustedTeamsDetails = "guest_admin_signed_in_via_trusted_teams_details"
    }
}
