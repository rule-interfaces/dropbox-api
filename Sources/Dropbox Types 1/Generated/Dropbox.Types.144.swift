import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesImportFormatMarkdown: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesImportFormatMarkdown.Tag

        public init() {
            self.tag = .markdown
        }

        private init(tag: Dropbox.FilesImportFormatMarkdown.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesImportFormatMarkdown.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesImportFormatMarkdown {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markdown
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesImportFormatPlainText: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesImportFormatPlainText.Tag

        public init() {
            self.tag = .plainText
        }

        private init(tag: Dropbox.FilesImportFormatPlainText.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesImportFormatPlainText.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesImportFormatPlainText {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plainText = "plain_text"
    }
}
