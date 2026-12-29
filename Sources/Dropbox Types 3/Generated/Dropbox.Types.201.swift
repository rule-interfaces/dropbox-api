import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkChangeVisibility: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkChangeVisibility.Tag

        public init() {
            self.tag = .sharedLinkChangeVisibility
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkChangeVisibility.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkChangeVisibility.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkChangeVisibility {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkChangeVisibility = "shared_link_change_visibility"
    }
}
