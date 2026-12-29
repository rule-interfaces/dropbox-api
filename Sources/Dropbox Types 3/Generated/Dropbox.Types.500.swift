import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGuestAdminSignedOutViaTrustedTeams: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGuestAdminSignedOutViaTrustedTeams.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .guestAdminSignedOutViaTrustedTeams
        }

        private init(tag: Dropbox.TeamLogEventTypeGuestAdminSignedOutViaTrustedTeams.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGuestAdminSignedOutViaTrustedTeams.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGuestAdminSignedOutViaTrustedTeams {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminSignedOutViaTrustedTeams = "guest_admin_signed_out_via_trusted_teams"
    }
}
