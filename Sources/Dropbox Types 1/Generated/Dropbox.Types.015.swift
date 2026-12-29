public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperGetDocMetadataArg: Hashable, Sendable, JSON.Coded {
        public var docId: String?
        public var fileId: String?

        public init(docId: String? = nil, fileId: String? = nil) {
            self.docId = docId
            self.fileId = fileId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperFolderCreateResult: Hashable, Sendable, JSON.Coded {
        public var folderId: String

        public init(folderId: String) {
            self.folderId = folderId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingGetSharedLinkFileArg: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var linkPassword: String?
        public var path: String?

        public init(url: String, linkPassword: String? = nil, path: String? = nil) {
            self.url = url
            self.linkPassword = linkPassword
            self.path = path
        }
    }
}
