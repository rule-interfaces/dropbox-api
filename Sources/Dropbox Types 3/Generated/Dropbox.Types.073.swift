import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperDocTrashed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperDocTrashed.Tag

        public init() {
            self.tag = .paperDocTrashed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperDocTrashed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperDocTrashed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperDocTrashed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocTrashed = "paper_doc_trashed"
    }
}
