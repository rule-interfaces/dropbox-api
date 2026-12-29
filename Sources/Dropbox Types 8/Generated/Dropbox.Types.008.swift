public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchResult: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesUploadSessionAppendBatchResultEntry]

        public init(entries: [Dropbox.FilesUploadSessionAppendBatchResultEntry]) {
            self.entries = entries
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishArg: Hashable, Sendable, JSON.Coded {
        public var commit: Dropbox.FilesCommitInfo
        public var cursor: Dropbox.FilesUploadSessionCursor
        public var contentHash: String?

        public init(commit: Dropbox.FilesCommitInfo, cursor: Dropbox.FilesUploadSessionCursor, contentHash: String? = nil) {
            self.commit = commit
            self.cursor = cursor
            self.contentHash = contentHash
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationResult: Hashable, Sendable, JSON.Coded {
        public var metadata: Dropbox.FilesMetadata

        public init(metadata: Dropbox.FilesMetadata) {
            self.metadata = metadata
        }
    }
}
