import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkRemoveExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkRemoveExpiry.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkRemoveExpiry
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkRemoveExpiry.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkRemoveExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkRemoveExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkRemoveExpiry = "shared_link_remove_expiry"
    }
}
