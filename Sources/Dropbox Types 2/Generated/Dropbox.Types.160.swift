import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGuestAdminSignedOutViaTrustedTeams: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGuestAdminSignedOutViaTrustedTeams.Tag

        public init() {
            self.tag = .guestAdminSignedOutViaTrustedTeams
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGuestAdminSignedOutViaTrustedTeams.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGuestAdminSignedOutViaTrustedTeams.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGuestAdminSignedOutViaTrustedTeams {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminSignedOutViaTrustedTeams = "guest_admin_signed_out_via_trusted_teams"
    }
}
