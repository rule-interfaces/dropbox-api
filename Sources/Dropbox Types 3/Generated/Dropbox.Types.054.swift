import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperContentRename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperContentRename.Tag

        public init() {
            self.tag = .paperContentRename
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperContentRename.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperContentRename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperContentRename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentRename = "paper_content_rename"
    }
}
