import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteModeOverwrite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteModeOverwrite.Tag

        public init() {
            self.tag = .overwrite
        }

        private init(tag: Dropbox.FilesWriteModeOverwrite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteModeOverwrite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteModeOverwrite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overwrite
    }
}
