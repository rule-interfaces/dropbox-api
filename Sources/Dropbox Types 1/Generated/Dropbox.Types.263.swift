import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchTypeFilename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchMatchTypeFilename.Tag

        public init() {
            self.tag = .filename
        }

        private init(tag: Dropbox.FilesSearchMatchTypeFilename.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchMatchTypeFilename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchMatchTypeFilename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filename
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchTypeContent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchMatchTypeContent.Tag

        public init() {
            self.tag = .content
        }

        private init(tag: Dropbox.FilesSearchMatchTypeContent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchMatchTypeContent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchMatchTypeContent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case content
    }
}
