import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfFbUninviteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfFbUninviteDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64

        public init(originalFolderName: String, targetAssetIndex: UInt64) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.tag = .sfFbUninviteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfFbUninviteDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfFbUninviteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfFbUninviteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbUninviteDetails = "sf_fb_uninvite_details"
    }
}
