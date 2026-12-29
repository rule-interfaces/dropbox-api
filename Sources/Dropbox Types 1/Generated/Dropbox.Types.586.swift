import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteConflictErrorFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteConflictErrorFile.Tag

        public init() {
            self.tag = .file
        }

        private init(tag: Dropbox.FilesWriteConflictErrorFile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteConflictErrorFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteConflictErrorFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteConflictErrorFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteConflictErrorFolder.Tag

        public init() {
            self.tag = .folder
        }

        private init(tag: Dropbox.FilesWriteConflictErrorFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteConflictErrorFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteConflictErrorFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}
