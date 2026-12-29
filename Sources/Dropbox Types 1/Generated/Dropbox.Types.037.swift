import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchV2JobStatusInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchV2JobStatusInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.FilesRelocationBatchV2JobStatusInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchV2JobStatusInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchV2JobStatusInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}
