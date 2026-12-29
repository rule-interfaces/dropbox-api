import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorTooManyFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorTooManyFiles.Tag

        public init() {
            self.tag = .tooManyFiles
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorTooManyFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorTooManyFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorTooManyFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyFiles = "too_many_files"
    }
}
