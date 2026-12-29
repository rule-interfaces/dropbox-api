import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCreateFolderBatchJobStatusInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesCreateFolderBatchJobStatusInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.FilesCreateFolderBatchJobStatusInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesCreateFolderBatchJobStatusInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesCreateFolderBatchJobStatusInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}
