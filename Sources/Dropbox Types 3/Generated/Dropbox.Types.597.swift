import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeChangedEnterpriseAdminRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeChangedEnterpriseAdminRole.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .changedEnterpriseAdminRole
        }

        private init(tag: Dropbox.TeamLogEventTypeChangedEnterpriseAdminRole.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeChangedEnterpriseAdminRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeChangedEnterpriseAdminRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changedEnterpriseAdminRole = "changed_enterprise_admin_role"
    }
}
