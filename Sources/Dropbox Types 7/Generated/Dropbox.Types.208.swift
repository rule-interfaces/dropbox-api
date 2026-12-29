import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderChangeMembersPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderChangeMembersPolicyDetails.Tag
        public var newValue: Dropbox.SharingMemberPolicy
        public var previousValue: Dropbox.SharingMemberPolicy?

        public init(newValue: Dropbox.SharingMemberPolicy, previousValue: Dropbox.SharingMemberPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedFolderChangeMembersPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedFolderChangeMembersPolicyDetails.Tag, newValue: Dropbox.SharingMemberPolicy, previousValue: Dropbox.SharingMemberPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderChangeMembersPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderChangeMembersPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersPolicyDetails = "shared_folder_change_members_policy_details"
    }
}
