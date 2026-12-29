import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperAccessTypeCommenter: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperAccessTypeCommenter.Tag

        public init() {
            self.tag = .commenter
        }

        private init(tag: Dropbox.TeamLogPaperAccessTypeCommenter.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperAccessTypeCommenter.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperAccessTypeCommenter {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commenter
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperAccessTypeEditor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperAccessTypeEditor.Tag

        public init() {
            self.tag = .editor
        }

        private init(tag: Dropbox.TeamLogPaperAccessTypeEditor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperAccessTypeEditor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperAccessTypeEditor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editor
    }
}
