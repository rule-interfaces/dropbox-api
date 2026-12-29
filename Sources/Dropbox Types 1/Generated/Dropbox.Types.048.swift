import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchModeFilename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchModeFilename.Tag

        public init() {
            self.tag = .filename
        }

        private init(tag: Dropbox.FilesSearchModeFilename.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchModeFilename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchModeFilename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filename
    }
}
