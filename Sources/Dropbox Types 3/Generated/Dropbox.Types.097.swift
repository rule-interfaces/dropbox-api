import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectActionRemoveLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectActionRemoveLink.Tag

        public init() {
            self.tag = .protectActionRemoveLink
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectActionRemoveLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectActionRemoveLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectActionRemoveLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionRemoveLink = "protect_action_remove_link"
    }
}
