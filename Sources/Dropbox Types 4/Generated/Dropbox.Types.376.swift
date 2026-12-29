import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMembershipTypeGuest: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMembershipTypeGuest.Tag

        public init() {
            self.tag = .guest
        }

        private init(tag: Dropbox.TeamLogTeamMembershipTypeGuest.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamMembershipTypeGuest.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMembershipTypeGuest {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case guest
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogResellerRoleNotReseller: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogResellerRoleNotReseller.Tag

        public init() {
            self.tag = .notReseller
        }

        private init(tag: Dropbox.TeamLogResellerRoleNotReseller.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogResellerRoleNotReseller.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogResellerRoleNotReseller {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notReseller = "not_reseller"
    }
}
