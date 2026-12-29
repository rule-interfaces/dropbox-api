import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidOffset: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidOffset.Tag

        public init() {
            self.tag = .concurrentSessionInvalidOffset
        }

        private init(tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidOffset.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidOffset.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidOffset {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case concurrentSessionInvalidOffset = "concurrent_session_invalid_offset"
    }
}
