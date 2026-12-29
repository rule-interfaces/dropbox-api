import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperContentAddToFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperContentAddToFolder.Tag

        public init() {
            self.tag = .paperContentAddToFolder
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperContentAddToFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperContentAddToFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperContentAddToFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentAddToFolder = "paper_content_add_to_folder"
    }
}
