import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentUnshare: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentUnshare.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentUnshare
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentUnshare.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentUnshare.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentUnshare {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentUnshare = "shared_content_unshare"
    }
}
