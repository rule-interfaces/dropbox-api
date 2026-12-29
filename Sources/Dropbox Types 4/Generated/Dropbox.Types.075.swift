import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectActionAddLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectActionAddLink.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectActionAddLink
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectActionAddLink.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectActionAddLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectActionAddLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionAddLink = "protect_action_add_link"
    }
}
