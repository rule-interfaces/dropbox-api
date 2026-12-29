import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocRequestAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocRequestAccess.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocRequestAccess
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocRequestAccess.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocRequestAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocRequestAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocRequestAccess = "paper_doc_request_access"
    }
}
