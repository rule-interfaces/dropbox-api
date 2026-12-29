public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingParentFolderAccessInfo: Hashable, Sendable, JSON.Coded {
        public var folderName: String
        public var path: String
        public var permissions: [Dropbox.SharingMemberPermission]
        public var sharedFolderId: String

        public init(folderName: String, path: String, permissions: [Dropbox.SharingMemberPermission], sharedFolderId: String) {
            self.folderName = folderName
            self.path = path
            self.permissions = permissions
            self.sharedFolderId = sharedFolderId
        }
    }
}
