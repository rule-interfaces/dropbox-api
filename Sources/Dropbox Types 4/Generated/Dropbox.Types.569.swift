import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedAdminRoleNotEnterpriseAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedAdminRoleNotEnterpriseAdmin.Tag

        public init() {
            self.tag = .notEnterpriseAdmin
        }

        private init(tag: Dropbox.TeamLogFedAdminRoleNotEnterpriseAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFedAdminRoleNotEnterpriseAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedAdminRoleNotEnterpriseAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notEnterpriseAdmin = "not_enterprise_admin"
    }
}
