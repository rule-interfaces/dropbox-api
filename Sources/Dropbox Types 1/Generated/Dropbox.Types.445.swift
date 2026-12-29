import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteErrorTooManyFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteErrorTooManyFiles.Tag

        public init() {
            self.tag = .tooManyFiles
        }

        private init(tag: Dropbox.FilesDeleteErrorTooManyFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesDeleteErrorTooManyFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteErrorTooManyFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyFiles = "too_many_files"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileLockContentUnlocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileLockContentUnlocked.Tag

        public init() {
            self.tag = .unlocked
        }

        private init(tag: Dropbox.FilesFileLockContentUnlocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileLockContentUnlocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileLockContentUnlocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlocked
    }
}
