import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorConcurrentSessionNotClosed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorConcurrentSessionNotClosed.Tag

        public init() {
            self.tag = .concurrentSessionNotClosed
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorConcurrentSessionNotClosed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorConcurrentSessionNotClosed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorConcurrentSessionNotClosed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case concurrentSessionNotClosed = "concurrent_session_not_closed"
    }
}
