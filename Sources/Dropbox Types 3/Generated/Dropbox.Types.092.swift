import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectActionAddLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectActionAddLink.Tag

        public init() {
            self.tag = .protectActionAddLink
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectActionAddLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectActionAddLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectActionAddLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionAddLink = "protect_action_add_link"
    }
}
