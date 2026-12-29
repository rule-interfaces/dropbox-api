import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderChangeMembersInheritancePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderChangeMembersInheritancePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogSharedFolderMembersInheritancePolicy
        public var previousValue: Dropbox.TeamLogSharedFolderMembersInheritancePolicy?

        public init(newValue: Dropbox.TeamLogSharedFolderMembersInheritancePolicy, previousValue: Dropbox.TeamLogSharedFolderMembersInheritancePolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedFolderChangeMembersInheritancePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedFolderChangeMembersInheritancePolicyDetails.Tag,
            newValue: Dropbox.TeamLogSharedFolderMembersInheritancePolicy,
            previousValue: Dropbox.TeamLogSharedFolderMembersInheritancePolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderChangeMembersInheritancePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderChangeMembersInheritancePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersInheritancePolicyDetails = "shared_folder_change_members_inheritance_policy_details"
    }
}
