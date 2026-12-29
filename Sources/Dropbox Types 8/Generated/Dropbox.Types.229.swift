import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCreateFolderEntryErrorPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesCreateFolderEntryErrorPath.Tag
        public var path: Dropbox.FilesWriteError

        public init(path: Dropbox.FilesWriteError) {
            self.path = path
            self.tag = .path
        }

        private init(tag: Dropbox.FilesCreateFolderEntryErrorPath.Tag, path: Dropbox.FilesWriteError) {
            self.tag = tag
            self.path = path
        }
    }
}

extension Dropbox.FilesCreateFolderEntryErrorPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesCreateFolderEntryErrorPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}
