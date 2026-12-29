import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentRemoveLinkExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentRemoveLinkExpiry.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentRemoveLinkExpiry
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentRemoveLinkExpiry.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentRemoveLinkExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentRemoveLinkExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveLinkExpiry = "shared_content_remove_link_expiry"
    }
}
