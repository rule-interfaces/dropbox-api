import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperExportFormatMarkdown: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperExportFormatMarkdown.Tag

        public init() {
            self.tag = .markdown
        }

        private init(tag: Dropbox.PaperExportFormatMarkdown.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperExportFormatMarkdown.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperExportFormatMarkdown {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markdown
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperExportFormatJson: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperExportFormatJson.Tag

        public init() {
            self.tag = .json
        }

        private init(tag: Dropbox.PaperExportFormatJson.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperExportFormatJson.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperExportFormatJson {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}
