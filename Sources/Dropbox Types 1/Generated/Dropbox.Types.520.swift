import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleFreemiumTeamCreator: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleFreemiumTeamCreator.Tag

        public init() {
            self.tag = .freemiumTeamCreator
        }

        private init(tag: Dropbox.TeamLogAdminRoleFreemiumTeamCreator.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleFreemiumTeamCreator.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleFreemiumTeamCreator {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freemiumTeamCreator = "freemium_team_creator"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleLimitedAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleLimitedAdmin.Tag

        public init() {
            self.tag = .limitedAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleLimitedAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleLimitedAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleLimitedAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limitedAdmin = "limited_admin"
    }
}
