public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchArgEntry: Hashable, Sendable, JSON.Coded {
        public var cursor: Dropbox.FilesUploadSessionCursor
        public var length: UInt64
        public var close: Bool?

        public init(cursor: Dropbox.FilesUploadSessionCursor, length: UInt64, close: Bool? = nil) {
            self.cursor = cursor
            self.length = length
            self.close = close
        }
    }
}
