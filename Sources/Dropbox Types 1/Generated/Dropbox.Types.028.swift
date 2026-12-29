import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMetadataDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesMetadataDeleted.Tag
        public var name: String
        public var parentSharedFolderId: String?
        public var pathDisplay: String?
        public var pathLower: String?
        public var previewUrl: String?
        public var isRestorable: Bool?

        public init(name: String, parentSharedFolderId: String? = nil, pathDisplay: String? = nil, pathLower: String? = nil, previewUrl: String? = nil, isRestorable: Bool? = nil) {
            self.name = name
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.previewUrl = previewUrl
            self.isRestorable = isRestorable
            self.tag = .deleted
        }

        private init(tag: Dropbox.FilesMetadataDeleted.Tag, name: String, parentSharedFolderId: String?, pathDisplay: String?, pathLower: String?, previewUrl: String?, isRestorable: Bool?) {
            self.tag = tag
            self.name = name
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.previewUrl = previewUrl
            self.isRestorable = isRestorable
        }
    }
}

extension Dropbox.FilesMetadataDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesMetadataDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleted
    }
}
