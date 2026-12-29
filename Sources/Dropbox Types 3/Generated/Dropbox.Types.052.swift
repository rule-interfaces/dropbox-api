import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperContentRemoveFromFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperContentRemoveFromFolder.Tag

        public init() {
            self.tag = .paperContentRemoveFromFolder
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperContentRemoveFromFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperContentRemoveFromFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperContentRemoveFromFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentRemoveFromFolder = "paper_content_remove_from_folder"
    }
}
