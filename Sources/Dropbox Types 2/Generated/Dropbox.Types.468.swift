import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfFbInviteChangeRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfFbInviteChangeRoleDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64
        public var newSharingPermission: String?
        public var previousSharingPermission: String?

        public init(originalFolderName: String, targetAssetIndex: UInt64, newSharingPermission: String? = nil, previousSharingPermission: String? = nil) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.newSharingPermission = newSharingPermission
            self.previousSharingPermission = previousSharingPermission
            self.tag = .sfFbInviteChangeRoleDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSfFbInviteChangeRoleDetails.Tag,
            originalFolderName: String,
            targetAssetIndex: UInt64,
            newSharingPermission: String?,
            previousSharingPermission: String?
        ) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.newSharingPermission = newSharingPermission
            self.previousSharingPermission = previousSharingPermission
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfFbInviteChangeRoleDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfFbInviteChangeRoleDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbInviteChangeRoleDetails = "sf_fb_invite_change_role_details"
    }
}
