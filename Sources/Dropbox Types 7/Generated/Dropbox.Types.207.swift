import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderChangeMembersManagementPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderChangeMembersManagementPolicyDetails.Tag
        public var newValue: Dropbox.SharingAclUpdatePolicy
        public var previousValue: Dropbox.SharingAclUpdatePolicy?

        public init(newValue: Dropbox.SharingAclUpdatePolicy, previousValue: Dropbox.SharingAclUpdatePolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedFolderChangeMembersManagementPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedFolderChangeMembersManagementPolicyDetails.Tag, newValue: Dropbox.SharingAclUpdatePolicy, previousValue: Dropbox.SharingAclUpdatePolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderChangeMembersManagementPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderChangeMembersManagementPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersManagementPolicyDetails = "shared_folder_change_members_management_policy_details"
    }
}
