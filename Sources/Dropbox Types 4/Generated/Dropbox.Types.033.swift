import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentCreate.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentCreate
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentCreate.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentCreate = "paper_content_create"
    }
}
