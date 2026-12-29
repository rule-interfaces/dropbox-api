import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperDocRevert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperDocRevert.Tag

        public init() {
            self.tag = .paperDocRevert
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperDocRevert.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperDocRevert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperDocRevert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocRevert = "paper_doc_revert"
    }
}
