import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSecondaryMailsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSecondaryMailsPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .secondaryMailsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeSecondaryMailsPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSecondaryMailsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSecondaryMailsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryMailsPolicyChanged = "secondary_mails_policy_changed"
    }
}
