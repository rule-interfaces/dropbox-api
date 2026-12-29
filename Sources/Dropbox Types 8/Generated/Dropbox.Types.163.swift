import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSaveUrlErrorPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSaveUrlErrorPath.Tag
        public var path: Dropbox.FilesWriteError

        public init(path: Dropbox.FilesWriteError) {
            self.path = path
            self.tag = .path
        }

        private init(tag: Dropbox.FilesSaveUrlErrorPath.Tag, path: Dropbox.FilesWriteError) {
            self.tag = tag
            self.path = path
        }
    }
}

extension Dropbox.FilesSaveUrlErrorPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSaveUrlErrorPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}
