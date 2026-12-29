import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileErrorTooManyFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLockFileErrorTooManyFiles.Tag

        public init() {
            self.tag = .tooManyFiles
        }

        private init(tag: Dropbox.FilesLockFileErrorTooManyFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLockFileErrorTooManyFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLockFileErrorTooManyFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyFiles = "too_many_files"
    }
}
