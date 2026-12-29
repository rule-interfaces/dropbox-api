import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkChangeVisibility: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkChangeVisibility.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkChangeVisibility
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkChangeVisibility.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkChangeVisibility.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkChangeVisibility {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkChangeVisibility = "shared_link_change_visibility"
    }
}
