import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperFolderFollowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperFolderFollowed.Tag

        public init() {
            self.tag = .paperFolderFollowed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperFolderFollowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperFolderFollowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperFolderFollowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperFolderFollowed = "paper_folder_followed"
    }
}
