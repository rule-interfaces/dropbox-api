import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkChangeExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkChangeExpiry.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkChangeExpiry
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkChangeExpiry.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkChangeExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkChangeExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkChangeExpiry = "shared_link_change_expiry"
    }
}
