import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectActionRemoveDomains: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectActionRemoveDomains.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectActionRemoveDomains
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectActionRemoveDomains.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectActionRemoveDomains.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectActionRemoveDomains {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectActionRemoveDomains = "protect_action_remove_domains"
    }
}
