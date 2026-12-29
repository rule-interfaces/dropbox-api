import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleMemberOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleMemberOnly.Tag

        public init() {
            self.tag = .memberOnly
        }

        private init(tag: Dropbox.TeamLogAdminRoleMemberOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleMemberOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleMemberOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberOnly = "member_only"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleReportingAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleReportingAdmin.Tag

        public init() {
            self.tag = .reportingAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleReportingAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleReportingAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleReportingAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reportingAdmin = "reporting_admin"
    }
}
