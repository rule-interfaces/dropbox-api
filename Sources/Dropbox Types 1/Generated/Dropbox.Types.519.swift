import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleContentAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleContentAdmin.Tag

        public init() {
            self.tag = .contentAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleContentAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleContentAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleContentAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentAdmin = "content_admin"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleDeprecatedFreemiumTeamMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleDeprecatedFreemiumTeamMember.Tag

        public init() {
            self.tag = .deprecatedFreemiumTeamMember
        }

        private init(tag: Dropbox.TeamLogAdminRoleDeprecatedFreemiumTeamMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleDeprecatedFreemiumTeamMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleDeprecatedFreemiumTeamMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deprecatedFreemiumTeamMember = "deprecated_freemium_team_member"
    }
}
