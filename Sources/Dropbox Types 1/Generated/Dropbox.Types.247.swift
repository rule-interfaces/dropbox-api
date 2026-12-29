import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorCantCopySharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorCantCopySharedFolder.Tag

        public init() {
            self.tag = .cantCopySharedFolder
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorCantCopySharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorCantCopySharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorCantCopySharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantCopySharedFolder = "cant_copy_shared_folder"
    }
}
