import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteBatchErrorTooManyWriteOperations: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteBatchErrorTooManyWriteOperations.Tag

        public init() {
            self.tag = .tooManyWriteOperations
        }

        private init(tag: Dropbox.FilesDeleteBatchErrorTooManyWriteOperations.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesDeleteBatchErrorTooManyWriteOperations.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteBatchErrorTooManyWriteOperations {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyWriteOperations = "too_many_write_operations"
    }
}
