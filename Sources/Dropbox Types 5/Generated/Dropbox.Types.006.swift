public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendArg: Hashable, Sendable, JSON.Coded {
        public var cursor: Dropbox.FilesUploadSessionCursor
        public var close: Bool?
        public var contentHash: String?

        public init(cursor: Dropbox.FilesUploadSessionCursor, close: Bool? = nil, contentHash: String? = nil) {
            self.cursor = cursor
            self.close = close
            self.contentHash = contentHash
        }
    }
}
