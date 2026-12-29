import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorCantMoveFolderIntoItself: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorCantMoveFolderIntoItself.Tag

        public init() {
            self.tag = .cantMoveFolderIntoItself
        }

        private init(tag: Dropbox.FilesRelocationErrorCantMoveFolderIntoItself.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorCantMoveFolderIntoItself.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorCantMoveFolderIntoItself {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantMoveFolderIntoItself = "cant_move_folder_into_itself"
    }
}
