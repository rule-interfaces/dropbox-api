import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorCantNestSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorCantNestSharedFolder.Tag

        public init() {
            self.tag = .cantNestSharedFolder
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorCantNestSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorCantNestSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorCantNestSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantNestSharedFolder = "cant_nest_shared_folder"
    }
}
