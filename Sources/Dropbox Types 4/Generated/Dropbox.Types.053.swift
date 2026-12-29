import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocRevert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocRevert.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocRevert
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocRevert.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocRevert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocRevert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocRevert = "paper_doc_revert"
    }
}
