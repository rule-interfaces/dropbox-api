import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocDeleted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocDeleted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocDeleted = "paper_doc_deleted"
    }
}
