import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteConflictErrorFileAncestor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteConflictErrorFileAncestor.Tag

        public init() {
            self.tag = .fileAncestor
        }

        private init(tag: Dropbox.FilesWriteConflictErrorFileAncestor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteConflictErrorFileAncestor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteConflictErrorFileAncestor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAncestor = "file_ancestor"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorCantCopySharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorCantCopySharedFolder.Tag

        public init() {
            self.tag = .cantCopySharedFolder
        }

        private init(tag: Dropbox.FilesRelocationErrorCantCopySharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorCantCopySharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorCantCopySharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantCopySharedFolder = "cant_copy_shared_folder"
    }
}
