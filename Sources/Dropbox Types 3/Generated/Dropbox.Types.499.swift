import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEmmError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEmmError.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .emmError
        }

        private init(tag: Dropbox.TeamLogEventTypeEmmError.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEmmError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEmmError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmError = "emm_error"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGuestAdminSignedInViaTrustedTeams: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGuestAdminSignedInViaTrustedTeams.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .guestAdminSignedInViaTrustedTeams
        }

        private init(tag: Dropbox.TeamLogEventTypeGuestAdminSignedInViaTrustedTeams.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGuestAdminSignedInViaTrustedTeams.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGuestAdminSignedInViaTrustedTeams {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guestAdminSignedInViaTrustedTeams = "guest_admin_signed_in_via_trusted_teams"
    }
}
