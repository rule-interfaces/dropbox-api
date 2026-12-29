import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorFromWrite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorFromWrite.Tag
        public var fromWrite: Dropbox.FilesWriteError

        public init(fromWrite: Dropbox.FilesWriteError) {
            self.fromWrite = fromWrite
            self.tag = .fromWrite
        }

        private init(tag: Dropbox.FilesRelocationErrorFromWrite.Tag, fromWrite: Dropbox.FilesWriteError) {
            self.tag = tag
            self.fromWrite = fromWrite
        }
    }
}

extension Dropbox.FilesRelocationErrorFromWrite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorFromWrite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fromWrite = "from_write"
    }
}
