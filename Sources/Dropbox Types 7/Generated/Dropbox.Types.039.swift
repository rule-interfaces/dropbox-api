import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteBatchJobStatusFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteBatchJobStatusFailed.Tag
        public var failed: Dropbox.FilesDeleteBatchError

        public init(failed: Dropbox.FilesDeleteBatchError) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.FilesDeleteBatchJobStatusFailed.Tag, failed: Dropbox.FilesDeleteBatchError) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.FilesDeleteBatchJobStatusFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteBatchJobStatusFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}
