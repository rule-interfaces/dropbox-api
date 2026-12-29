public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesListFolderGetLatestCursorResult: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesListFolderLongpollResult: Hashable, Sendable, JSON.Coded {
        public var changes: Bool
        public var backoff: UInt64?

        public init(changes: Bool, backoff: UInt64? = nil) {
            self.changes = changes
            self.backoff = backoff
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchFieldOptions: Hashable, Sendable, JSON.Coded {
        public var includeHighlights: Bool?

        public init(includeHighlights: Bool? = nil) {
            self.includeHighlights = includeHighlights
        }
    }
}
