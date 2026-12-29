import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFolderLinkRestrictionPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFolderLinkRestrictionPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogFolderLinkRestrictionPolicy
        public var previousValue: Dropbox.TeamLogFolderLinkRestrictionPolicy

        public init(newValue: Dropbox.TeamLogFolderLinkRestrictionPolicy, previousValue: Dropbox.TeamLogFolderLinkRestrictionPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .folderLinkRestrictionPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsFolderLinkRestrictionPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogFolderLinkRestrictionPolicy,
            previousValue: Dropbox.TeamLogFolderLinkRestrictionPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFolderLinkRestrictionPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFolderLinkRestrictionPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderLinkRestrictionPolicyChangedDetails = "folder_link_restriction_policy_changed_details"
    }
}
