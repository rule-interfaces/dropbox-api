public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderPolicy: Hashable, Sendable, JSON.Coded {
        public var aclUpdatePolicy: Dropbox.SharingAclUpdatePolicy
        public var sharedLinkPolicy: Dropbox.SharingSharedLinkPolicy
        public var memberPolicy: Dropbox.SharingMemberPolicy?
        public var resolvedMemberPolicy: Dropbox.SharingMemberPolicy?
        public var viewerInfoPolicy: Dropbox.SharingViewerInfoPolicy?

        public init(
            aclUpdatePolicy: Dropbox.SharingAclUpdatePolicy,
            sharedLinkPolicy: Dropbox.SharingSharedLinkPolicy,
            memberPolicy: Dropbox.SharingMemberPolicy? = nil,
            resolvedMemberPolicy: Dropbox.SharingMemberPolicy? = nil,
            viewerInfoPolicy: Dropbox.SharingViewerInfoPolicy? = nil
        ) {
            self.aclUpdatePolicy = aclUpdatePolicy
            self.sharedLinkPolicy = sharedLinkPolicy
            self.memberPolicy = memberPolicy
            self.resolvedMemberPolicy = resolvedMemberPolicy
            self.viewerInfoPolicy = viewerInfoPolicy
        }
    }
}
