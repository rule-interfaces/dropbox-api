import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionLookupErrorConcurrentSessionInvalidOffset: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidOffset.Tag

        public init() {
            self.tag = .concurrentSessionInvalidOffset
        }

        private init(tag: Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidOffset.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidOffset.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidOffset {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case concurrentSessionInvalidOffset = "concurrent_session_invalid_offset"
    }
}
