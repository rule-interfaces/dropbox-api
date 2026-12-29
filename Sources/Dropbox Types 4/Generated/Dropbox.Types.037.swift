import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentRename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentRename.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentRename
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentRename.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentRename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentRename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentRename = "paper_content_rename"
    }
}
