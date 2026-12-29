import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperDownloadFormatHtml: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperDownloadFormatHtml.Tag

        public init() {
            self.tag = .html
        }

        private init(tag: Dropbox.TeamLogPaperDownloadFormatHtml.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperDownloadFormatHtml.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperDownloadFormatHtml {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case html
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperDownloadFormatMarkdown: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperDownloadFormatMarkdown.Tag

        public init() {
            self.tag = .markdown
        }

        private init(tag: Dropbox.TeamLogPaperDownloadFormatMarkdown.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperDownloadFormatMarkdown.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperDownloadFormatMarkdown {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markdown
    }
}
