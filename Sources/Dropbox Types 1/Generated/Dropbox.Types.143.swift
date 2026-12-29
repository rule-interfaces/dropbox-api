import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMediaInfoPending: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesMediaInfoPending.Tag

        public init() {
            self.tag = .pending
        }

        private init(tag: Dropbox.FilesMediaInfoPending.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesMediaInfoPending.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesMediaInfoPending {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pending
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesImportFormatHtml: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesImportFormatHtml.Tag

        public init() {
            self.tag = .html
        }

        private init(tag: Dropbox.FilesImportFormatHtml.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesImportFormatHtml.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesImportFormatHtml {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case html
    }
}
