import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchJobStatusInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchJobStatusInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.FilesRelocationBatchJobStatusInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchJobStatusInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchJobStatusInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}
