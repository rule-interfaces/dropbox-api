import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperImportFormatHtml: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperImportFormatHtml.Tag

        public init() {
            self.tag = .html
        }

        private init(tag: Dropbox.PaperImportFormatHtml.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperImportFormatHtml.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperImportFormatHtml {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case html
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperImportFormatMarkdown: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperImportFormatMarkdown.Tag

        public init() {
            self.tag = .markdown
        }

        private init(tag: Dropbox.PaperImportFormatMarkdown.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperImportFormatMarkdown.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperImportFormatMarkdown {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markdown
    }
}
