import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocTrashed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocTrashed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocTrashed
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocTrashed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocTrashed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocTrashed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocTrashed = "paper_doc_trashed"
    }
}
