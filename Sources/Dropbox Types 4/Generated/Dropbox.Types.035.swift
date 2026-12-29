import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentRemoveFromFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentRemoveFromFolder.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentRemoveFromFolder
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentRemoveFromFolder.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentRemoveFromFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentRemoveFromFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentRemoveFromFolder = "paper_content_remove_from_folder"
    }
}
