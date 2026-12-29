import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocStatusActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperPaperDocStatusActive.Tag

        public init() {
            self.tag = .active
        }

        private init(tag: Dropbox.PaperPaperDocStatusActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperPaperDocStatusActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperPaperDocStatusActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocStatusDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperPaperDocStatusDeleted.Tag

        public init() {
            self.tag = .deleted
        }

        private init(tag: Dropbox.PaperPaperDocStatusDeleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperPaperDocStatusDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperPaperDocStatusDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleted
    }
}
