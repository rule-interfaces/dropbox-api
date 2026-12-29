import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteBatchJobStatusComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteBatchJobStatusComplete.Tag
        public var entries: [Dropbox.FilesDeleteBatchResultEntry]

        public init(entries: [Dropbox.FilesDeleteBatchResultEntry]) {
            self.entries = entries
            self.tag = .complete
        }

        private init(tag: Dropbox.FilesDeleteBatchJobStatusComplete.Tag, entries: [Dropbox.FilesDeleteBatchResultEntry]) {
            self.tag = tag
            self.entries = entries
        }
    }
}

extension Dropbox.FilesDeleteBatchJobStatusComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteBatchJobStatusComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}
