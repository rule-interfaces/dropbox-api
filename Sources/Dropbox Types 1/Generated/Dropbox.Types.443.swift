import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorEntryTooManyWriteOperations: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorEntryTooManyWriteOperations.Tag

        public init() {
            self.tag = .tooManyWriteOperations
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorEntryTooManyWriteOperations.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorEntryTooManyWriteOperations.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorEntryTooManyWriteOperations {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyWriteOperations = "too_many_write_operations"
    }
}
