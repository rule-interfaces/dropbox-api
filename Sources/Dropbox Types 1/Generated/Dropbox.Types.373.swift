import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileErrorTooManyWriteOperations: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileErrorTooManyWriteOperations.Tag

        public init() {
            self.tag = .tooManyWriteOperations
        }

        private init(tag: Dropbox.FilesLockFileErrorTooManyWriteOperations.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLockFileErrorTooManyWriteOperations.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileErrorTooManyWriteOperations {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyWriteOperations = "too_many_write_operations"
    }
}
