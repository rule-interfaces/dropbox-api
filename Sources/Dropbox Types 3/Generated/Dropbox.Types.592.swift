import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMultiTeamIdentityPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMultiTeamIdentityPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .multiTeamIdentityPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeMultiTeamIdentityPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMultiTeamIdentityPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMultiTeamIdentityPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiTeamIdentityPolicyChanged = "multi_team_identity_policy_changed"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNetworkControlChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNetworkControlChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .networkControlChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeNetworkControlChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNetworkControlChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNetworkControlChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case networkControlChangePolicy = "network_control_change_policy"
    }
}
