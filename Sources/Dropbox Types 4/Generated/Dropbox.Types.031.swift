import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentAddToFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentAddToFolder.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentAddToFolder
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentAddToFolder.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentAddToFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentAddToFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentAddToFolder = "paper_content_add_to_folder"
    }
}
