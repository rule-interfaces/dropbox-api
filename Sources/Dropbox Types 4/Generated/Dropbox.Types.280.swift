import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamExtensionsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamExtensionsPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamExtensionsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamExtensionsPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamExtensionsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamExtensionsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamExtensionsPolicyChanged = "team_extensions_policy_changed"
    }
}
