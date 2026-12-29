import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorDuplicatedOrNestedPaths: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorDuplicatedOrNestedPaths.Tag

        public init() {
            self.tag = .duplicatedOrNestedPaths
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorDuplicatedOrNestedPaths.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorDuplicatedOrNestedPaths.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorDuplicatedOrNestedPaths {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duplicatedOrNestedPaths = "duplicated_or_nested_paths"
    }
}
