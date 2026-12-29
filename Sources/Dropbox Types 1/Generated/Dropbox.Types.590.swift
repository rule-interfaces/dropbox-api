import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorTooManyFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorTooManyFiles.Tag

        public init() {
            self.tag = .tooManyFiles
        }

        private init(tag: Dropbox.FilesRelocationErrorTooManyFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorTooManyFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorTooManyFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyFiles = "too_many_files"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorDuplicatedOrNestedPaths: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorDuplicatedOrNestedPaths.Tag

        public init() {
            self.tag = .duplicatedOrNestedPaths
        }

        private init(tag: Dropbox.FilesRelocationErrorDuplicatedOrNestedPaths.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorDuplicatedOrNestedPaths.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorDuplicatedOrNestedPaths {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duplicatedOrNestedPaths = "duplicated_or_nested_paths"
    }
}
