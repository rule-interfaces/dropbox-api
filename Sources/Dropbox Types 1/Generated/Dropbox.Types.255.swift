import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorCantMoveSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorCantMoveSharedFolder.Tag

        public init() {
            self.tag = .cantMoveSharedFolder
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorCantMoveSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorCantMoveSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorCantMoveSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantMoveSharedFolder = "cant_move_shared_folder"
    }
}
