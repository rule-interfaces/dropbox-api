import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorCantNestSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorCantNestSharedFolder.Tag

        public init() {
            self.tag = .cantNestSharedFolder
        }

        private init(tag: Dropbox.FilesRelocationErrorCantNestSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorCantNestSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorCantNestSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantNestSharedFolder = "cant_nest_shared_folder"
    }
}
