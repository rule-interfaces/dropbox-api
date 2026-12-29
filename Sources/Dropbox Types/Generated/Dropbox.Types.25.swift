import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchV2JobStatusComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchV2JobStatusComplete.Tag
        public var entries: [Dropbox.FilesRelocationBatchResultEntry]

        public init(entries: [Dropbox.FilesRelocationBatchResultEntry]) {
            self.entries = entries
            self.tag = .complete
        }

        private init(tag: Dropbox.FilesRelocationBatchV2JobStatusComplete.Tag, entries: [Dropbox.FilesRelocationBatchResultEntry]) {
            self.tag = tag
            self.entries = entries
        }
    }
}

extension Dropbox.FilesRelocationBatchV2JobStatusComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchV2JobStatusComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}
