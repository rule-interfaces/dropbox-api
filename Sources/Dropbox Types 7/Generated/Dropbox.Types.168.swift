import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberChangeAdminRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberChangeAdminRoleDetails.Tag
        public var newValue: Dropbox.TeamLogAdminRole?
        public var previousValue: Dropbox.TeamLogAdminRole?

        public init(newValue: Dropbox.TeamLogAdminRole? = nil, previousValue: Dropbox.TeamLogAdminRole? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberChangeAdminRoleDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberChangeAdminRoleDetails.Tag, newValue: Dropbox.TeamLogAdminRole?, previousValue: Dropbox.TeamLogAdminRole?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberChangeAdminRoleDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberChangeAdminRoleDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeAdminRoleDetails = "member_change_admin_role_details"
    }
}
