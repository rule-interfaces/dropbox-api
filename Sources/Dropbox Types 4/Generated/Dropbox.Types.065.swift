import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperFolderFollowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperFolderFollowed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperFolderFollowed
        }

        private init(tag: Dropbox.TeamLogEventTypePaperFolderFollowed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperFolderFollowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperFolderFollowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperFolderFollowed = "paper_folder_followed"
    }
}
