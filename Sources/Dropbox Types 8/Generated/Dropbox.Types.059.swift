import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchJobStatusFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchJobStatusFailed.Tag
        public var failed: Dropbox.FilesRelocationBatchError

        public init(failed: Dropbox.FilesRelocationBatchError) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.FilesRelocationBatchJobStatusFailed.Tag, failed: Dropbox.FilesRelocationBatchError) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.FilesRelocationBatchJobStatusFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchJobStatusFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}
