import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorInternalError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorInternalError.Tag

        public init() {
            self.tag = .internalError
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorInternalError.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorInternalError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorInternalError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case internalError = "internal_error"
    }
}
