import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteErrorTooManyWriteOperations: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteErrorTooManyWriteOperations.Tag

        public init() {
            self.tag = .tooManyWriteOperations
        }

        private init(tag: Dropbox.FilesDeleteErrorTooManyWriteOperations.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesDeleteErrorTooManyWriteOperations.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteErrorTooManyWriteOperations {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyWriteOperations = "too_many_write_operations"
    }
}
