import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryDocument: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryDocument.Tag

        public init() {
            self.tag = .document
        }

        private init(tag: Dropbox.FilesFileCategoryDocument.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryDocument.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryDocument {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case document
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryPdf: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryPdf.Tag

        public init() {
            self.tag = .pdf
        }

        private init(tag: Dropbox.FilesFileCategoryPdf.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryPdf.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryPdf {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pdf
    }
}
