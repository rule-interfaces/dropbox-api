import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorConcurrentSessionMissingData: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorConcurrentSessionMissingData.Tag

        public init() {
            self.tag = .concurrentSessionMissingData
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorConcurrentSessionMissingData.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorConcurrentSessionMissingData.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorConcurrentSessionMissingData {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case concurrentSessionMissingData = "concurrent_session_missing_data"
    }
}
