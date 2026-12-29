import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfAddGroupDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfAddGroupDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64
        public var teamName: String
        public var sharingPermission: String?

        public init(originalFolderName: String, targetAssetIndex: UInt64, teamName: String, sharingPermission: String? = nil) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.teamName = teamName
            self.sharingPermission = sharingPermission
            self.tag = .sfAddGroupDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfAddGroupDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64, teamName: String, sharingPermission: String?) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.teamName = teamName
            self.sharingPermission = sharingPermission
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfAddGroupDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfAddGroupDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfAddGroupDetails = "sf_add_group_details"
    }
}
