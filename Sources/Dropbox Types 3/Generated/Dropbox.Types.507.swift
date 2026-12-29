import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberChangeAdminRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberChangeAdminRole.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberChangeAdminRole
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberChangeAdminRole.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberChangeAdminRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberChangeAdminRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeAdminRole = "member_change_admin_role"
    }
}
