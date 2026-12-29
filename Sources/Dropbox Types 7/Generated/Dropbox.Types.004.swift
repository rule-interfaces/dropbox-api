public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchArg: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesUploadSessionAppendBatchArgEntry]
        public var contentHash: String?

        public init(entries: [Dropbox.FilesUploadSessionAppendBatchArgEntry], contentHash: String? = nil) {
            self.entries = entries
            self.contentHash = contentHash
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionStartArg: Hashable, Sendable, JSON.Coded {
        public var close: Bool?
        public var contentHash: String?
        public var sessionType: Dropbox.FilesUploadSessionType?

        public init(close: Bool? = nil, contentHash: String? = nil, sessionType: Dropbox.FilesUploadSessionType? = nil) {
            self.close = close
            self.contentHash = contentHash
            self.sessionType = sessionType
        }
    }
}
