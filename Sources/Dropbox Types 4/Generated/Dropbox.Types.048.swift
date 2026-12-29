import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocFollowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocFollowed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocFollowed
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocFollowed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocFollowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocFollowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocFollowed = "paper_doc_followed"
    }
}
