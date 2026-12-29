import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgChangedEnterpriseAdminRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgChangedEnterpriseAdminRole.Tag

        public init() {
            self.tag = .changedEnterpriseAdminRole
        }

        private init(tag: Dropbox.TeamLogEventTypeArgChangedEnterpriseAdminRole.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgChangedEnterpriseAdminRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgChangedEnterpriseAdminRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changedEnterpriseAdminRole = "changed_enterprise_admin_role"
    }
}
