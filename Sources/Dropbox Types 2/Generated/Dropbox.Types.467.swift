import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfFbInviteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfFbInviteDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64
        public var sharingPermission: String?

        public init(originalFolderName: String, targetAssetIndex: UInt64, sharingPermission: String? = nil) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.sharingPermission = sharingPermission
            self.tag = .sfFbInviteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfFbInviteDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64, sharingPermission: String?) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.sharingPermission = sharingPermission
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfFbInviteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfFbInviteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbInviteDetails = "sf_fb_invite_details"
    }
}
