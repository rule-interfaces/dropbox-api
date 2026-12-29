import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperImportFormatPlainText: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperImportFormatPlainText.Tag

        public init() {
            self.tag = .plainText
        }

        private init(tag: Dropbox.PaperImportFormatPlainText.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperImportFormatPlainText.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperImportFormatPlainText {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plainText = "plain_text"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperExportFormatHtml: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperExportFormatHtml.Tag

        public init() {
            self.tag = .html
        }

        private init(tag: Dropbox.PaperExportFormatHtml.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperExportFormatHtml.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperExportFormatHtml {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case html
    }
}
