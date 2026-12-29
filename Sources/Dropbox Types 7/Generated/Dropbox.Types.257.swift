import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupUserManagementChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupUserManagementChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamPoliciesGroupCreation
        public var previousValue: Dropbox.TeamPoliciesGroupCreation?

        public init(newValue: Dropbox.TeamPoliciesGroupCreation, previousValue: Dropbox.TeamPoliciesGroupCreation? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .groupUserManagementChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupUserManagementChangePolicyDetails.Tag, newValue: Dropbox.TeamPoliciesGroupCreation, previousValue: Dropbox.TeamPoliciesGroupCreation?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupUserManagementChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupUserManagementChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupUserManagementChangePolicyDetails = "group_user_management_change_policy_details"
    }
}
