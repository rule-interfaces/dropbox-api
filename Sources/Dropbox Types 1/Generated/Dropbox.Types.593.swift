import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorCantMoveSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorCantMoveSharedFolder.Tag

        public init() {
            self.tag = .cantMoveSharedFolder
        }

        private init(tag: Dropbox.FilesRelocationErrorCantMoveSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorCantMoveSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorCantMoveSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantMoveSharedFolder = "cant_move_shared_folder"
    }
}
