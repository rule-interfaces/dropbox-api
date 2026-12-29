import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryPaper: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryPaper.Tag

        public init() {
            self.tag = .paper
        }

        private init(tag: Dropbox.FilesFileCategoryPaper.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryPaper.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryPaper {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paper
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryOthers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryOthers.Tag

        public init() {
            self.tag = .others
        }

        private init(tag: Dropbox.FilesFileCategoryOthers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryOthers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryOthers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case others
    }
}
