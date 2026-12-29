import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentRestore: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentRestore.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentRestore
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentRestore.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentRestore.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentRestore {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentRestore = "paper_content_restore"
    }
}
