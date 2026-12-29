import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorConcurrentSessionDataNotAllowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorConcurrentSessionDataNotAllowed.Tag

        public init() {
            self.tag = .concurrentSessionDataNotAllowed
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorConcurrentSessionDataNotAllowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorConcurrentSessionDataNotAllowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorConcurrentSessionDataNotAllowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case concurrentSessionDataNotAllowed = "concurrent_session_data_not_allowed"
    }
}
