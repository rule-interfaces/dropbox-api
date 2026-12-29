import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleTeamAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleTeamAdmin.Tag

        public init() {
            self.tag = .teamAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleTeamAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleTeamAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleTeamAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAdmin = "team_admin"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleUserManagementAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleUserManagementAdmin.Tag

        public init() {
            self.tag = .userManagementAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleUserManagementAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleUserManagementAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleUserManagementAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userManagementAdmin = "user_management_admin"
    }
}
