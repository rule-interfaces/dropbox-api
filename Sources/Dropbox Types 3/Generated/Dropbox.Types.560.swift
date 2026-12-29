import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeContentAdministrationPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeContentAdministrationPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .contentAdministrationPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeContentAdministrationPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeContentAdministrationPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeContentAdministrationPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentAdministrationPolicyChanged = "content_administration_policy_changed"
    }
}
