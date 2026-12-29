import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberChangeAdminRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberChangeAdminRole.Tag

        public init() {
            self.tag = .memberChangeAdminRole
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberChangeAdminRole.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeAdminRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberChangeAdminRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeAdminRole = "member_change_admin_role"
    }
}
