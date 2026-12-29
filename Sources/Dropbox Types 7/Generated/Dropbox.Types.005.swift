public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFolderMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var parentSharedFolderId: String?
        public var pathDisplay: String?
        public var pathLower: String?
        public var previewUrl: String?
        public var propertyGroups: [Dropbox.FilePropertiesPropertyGroup]?
        public var sharedFolderId: String?
        public var sharingInfo: Dropbox.FilesFolderSharingInfo?

        public init(
            name: String,
            id: String,
            parentSharedFolderId: String? = nil,
            pathDisplay: String? = nil,
            pathLower: String? = nil,
            previewUrl: String? = nil,
            propertyGroups: [Dropbox.FilePropertiesPropertyGroup]? = nil,
            sharedFolderId: String? = nil,
            sharingInfo: Dropbox.FilesFolderSharingInfo? = nil
        ) {
            self.name = name
            self.id = id
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.previewUrl = previewUrl
            self.propertyGroups = propertyGroups
            self.sharedFolderId = sharedFolderId
            self.sharingInfo = sharingInfo
        }
    }
}
