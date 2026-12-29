import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorCantMoveFolderIntoItself: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorCantMoveFolderIntoItself.Tag

        public init() {
            self.tag = .cantMoveFolderIntoItself
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorCantMoveFolderIntoItself.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorCantMoveFolderIntoItself.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorCantMoveFolderIntoItself {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantMoveFolderIntoItself = "cant_move_folder_into_itself"
    }
}
