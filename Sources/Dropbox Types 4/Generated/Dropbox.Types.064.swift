import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperFolderDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperFolderDeleted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperFolderDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypePaperFolderDeleted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperFolderDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperFolderDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperFolderDeleted = "paper_folder_deleted"
    }
}
