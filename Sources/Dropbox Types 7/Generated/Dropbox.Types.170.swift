import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberChangeResellerRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberChangeResellerRoleDetails.Tag
        public var newValue: Dropbox.TeamLogResellerRole
        public var previousValue: Dropbox.TeamLogResellerRole

        public init(newValue: Dropbox.TeamLogResellerRole, previousValue: Dropbox.TeamLogResellerRole) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberChangeResellerRoleDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberChangeResellerRoleDetails.Tag, newValue: Dropbox.TeamLogResellerRole, previousValue: Dropbox.TeamLogResellerRole) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberChangeResellerRoleDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberChangeResellerRoleDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeResellerRoleDetails = "member_change_reseller_role_details"
    }
}
