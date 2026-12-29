import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorOperationSuppressed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorOperationSuppressed.Tag

        public init() {
            self.tag = .operationSuppressed
        }

        private init(tag: Dropbox.FilesWriteErrorOperationSuppressed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorOperationSuppressed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorOperationSuppressed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case operationSuppressed = "operation_suppressed"
    }
}
