import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTopLevelContentPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTopLevelContentPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .topLevelContentPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeTopLevelContentPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTopLevelContentPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTopLevelContentPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topLevelContentPolicyChanged = "top_level_content_policy_changed"
    }
}
