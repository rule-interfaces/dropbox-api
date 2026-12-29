public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListFoldersResult: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.SharingSharedFolderMetadata]
        public var cursor: String?

        public init(entries: [Dropbox.SharingSharedFolderMetadata], cursor: String? = nil) {
            self.entries = entries
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListFilesResult: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.SharingSharedFileMetadata]
        public var cursor: String?

        public init(entries: [Dropbox.SharingSharedFileMetadata], cursor: String? = nil) {
            self.entries = entries
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListSharedLinksResult: Hashable, Sendable, JSON.Coded {
        public var hasMore: Bool
        public var links: [Dropbox.SharingSharedLinkMetadata]
        public var cursor: String?

        public init(hasMore: Bool, links: [Dropbox.SharingSharedLinkMetadata], cursor: String? = nil) {
            self.hasMore = hasMore
            self.links = links
            self.cursor = cursor
        }
    }
}
