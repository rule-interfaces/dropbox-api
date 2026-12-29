import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentChangeLinkExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentChangeLinkExpiry.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentChangeLinkExpiry
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentChangeLinkExpiry.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeLinkExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeLinkExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeLinkExpiry = "shared_content_change_link_expiry"
    }
}
