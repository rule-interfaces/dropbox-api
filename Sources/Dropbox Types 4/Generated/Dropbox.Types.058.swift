import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocUntrashed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocUntrashed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocUntrashed
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocUntrashed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocUntrashed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocUntrashed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocUntrashed = "paper_doc_untrashed"
    }
}
