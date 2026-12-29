import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleSecurityAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleSecurityAdmin.Tag

        public init() {
            self.tag = .securityAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleSecurityAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleSecurityAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleSecurityAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityAdmin = "security_admin"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleSupportAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleSupportAdmin.Tag

        public init() {
            self.tag = .supportAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleSupportAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleSupportAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleSupportAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case supportAdmin = "support_admin"
    }
}
