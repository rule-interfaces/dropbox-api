import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorTo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorTo.Tag
        public var to: Dropbox.FilesWriteError

        public init(to: Dropbox.FilesWriteError) {
            self.to = to
            self.tag = .to
        }

        private init(tag: Dropbox.FilesRelocationErrorTo.Tag, to: Dropbox.FilesWriteError) {
            self.tag = tag
            self.to = to
        }
    }
}

extension Dropbox.FilesRelocationErrorTo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorTo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case to
    }
}
