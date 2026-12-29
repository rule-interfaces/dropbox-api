import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocEdit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocEdit.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocEdit
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocEdit.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocEdit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocEdit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocEdit = "paper_doc_edit"
    }
}
