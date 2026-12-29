import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishBatchJobStatusInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishBatchJobStatusInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.FilesUploadSessionFinishBatchJobStatusInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishBatchJobStatusInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishBatchJobStatusInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}
