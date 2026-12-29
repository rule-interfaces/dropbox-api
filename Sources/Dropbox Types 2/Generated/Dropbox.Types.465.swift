import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfAllowNonMembersToViewSharedLinksDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfAllowNonMembersToViewSharedLinksDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64
        public var sharedFolderType: String?

        public init(originalFolderName: String, targetAssetIndex: UInt64, sharedFolderType: String? = nil) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.sharedFolderType = sharedFolderType
            self.tag = .sfAllowNonMembersToViewSharedLinksDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfAllowNonMembersToViewSharedLinksDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64, sharedFolderType: String?) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.sharedFolderType = sharedFolderType
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfAllowNonMembersToViewSharedLinksDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfAllowNonMembersToViewSharedLinksDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfAllowNonMembersToViewSharedLinksDetails = "sf_allow_non_members_to_view_shared_links_details"
    }
}
