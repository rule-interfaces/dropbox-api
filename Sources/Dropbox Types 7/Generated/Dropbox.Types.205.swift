import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderChangeLinkPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderChangeLinkPolicyDetails.Tag
        public var newValue: Dropbox.SharingSharedLinkPolicy
        public var previousValue: Dropbox.SharingSharedLinkPolicy?

        public init(newValue: Dropbox.SharingSharedLinkPolicy, previousValue: Dropbox.SharingSharedLinkPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedFolderChangeLinkPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedFolderChangeLinkPolicyDetails.Tag, newValue: Dropbox.SharingSharedLinkPolicy, previousValue: Dropbox.SharingSharedLinkPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderChangeLinkPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderChangeLinkPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeLinkPolicyDetails = "shared_folder_change_link_policy_details"
    }
}
