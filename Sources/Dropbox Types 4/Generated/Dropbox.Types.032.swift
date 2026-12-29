import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentArchive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentArchive.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentArchive
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentArchive.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentArchive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentArchive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentArchive = "paper_content_archive"
    }
}
