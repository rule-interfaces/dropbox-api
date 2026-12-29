public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesGetTemporaryLinkResult: Hashable, Sendable, JSON.Coded {
        public var link: String
        public var metadata: Dropbox.FilesFileMetadata

        public init(link: String, metadata: Dropbox.FilesFileMetadata) {
            self.link = link
            self.metadata = metadata
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPreviewResult: Hashable, Sendable, JSON.Coded {
        public var fileMetadata: Dropbox.FilesFileMetadata?
        public var linkMetadata: Dropbox.FilesMinimalFileLinkMetadata?

        public init(fileMetadata: Dropbox.FilesFileMetadata? = nil, linkMetadata: Dropbox.FilesMinimalFileLinkMetadata? = nil) {
            self.fileMetadata = fileMetadata
            self.linkMetadata = linkMetadata
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesListFolderResult: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var entries: [Dropbox.FilesMetadata]
        public var hasMore: Bool

        public init(cursor: String, entries: [Dropbox.FilesMetadata], hasMore: Bool) {
            self.cursor = cursor
            self.entries = entries
            self.hasMore = hasMore
        }
    }
}
