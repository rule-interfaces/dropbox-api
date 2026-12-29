import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeIntegrationPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeIntegrationPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .integrationPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeIntegrationPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeIntegrationPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeIntegrationPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationPolicyChanged = "integration_policy_changed"
    }
}
