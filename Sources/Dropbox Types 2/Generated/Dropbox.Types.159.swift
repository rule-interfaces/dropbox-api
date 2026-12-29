import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGuestAdminSignedInViaTrustedTeams: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGuestAdminSignedInViaTrustedTeams.Tag

        public init() {
            self.tag = .guestAdminSignedInViaTrustedTeams
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGuestAdminSignedInViaTrustedTeams.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGuestAdminSignedInViaTrustedTeams.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGuestAdminSignedInViaTrustedTeams {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminSignedInViaTrustedTeams = "guest_admin_signed_in_via_trusted_teams"
    }
}
