import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionLookupErrorConcurrentSessionInvalidDataSize: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidDataSize.Tag

        public init() {
            self.tag = .concurrentSessionInvalidDataSize
        }

        private init(tag: Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidDataSize.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidDataSize.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidDataSize {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case concurrentSessionInvalidDataSize = "concurrent_session_invalid_data_size"
    }
}
