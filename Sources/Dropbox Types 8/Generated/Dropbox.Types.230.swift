import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteErrorPathWrite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteErrorPathWrite.Tag
        public var pathWrite: Dropbox.FilesWriteError

        public init(pathWrite: Dropbox.FilesWriteError) {
            self.pathWrite = pathWrite
            self.tag = .pathWrite
        }

        private init(tag: Dropbox.FilesDeleteErrorPathWrite.Tag, pathWrite: Dropbox.FilesWriteError) {
            self.tag = tag
            self.pathWrite = pathWrite
        }
    }
}

extension Dropbox.FilesDeleteErrorPathWrite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteErrorPathWrite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pathWrite = "path_write"
    }
}
