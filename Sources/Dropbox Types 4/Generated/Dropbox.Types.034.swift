import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentPermanentlyDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentPermanentlyDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentPermanentlyDelete
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentPermanentlyDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentPermanentlyDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentPermanentlyDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentPermanentlyDelete = "paper_content_permanently_delete"
    }
}
