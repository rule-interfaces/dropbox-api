import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamSelectiveSyncSettingsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamSelectiveSyncSettingsChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamSelectiveSyncSettingsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamSelectiveSyncSettingsChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamSelectiveSyncSettingsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamSelectiveSyncSettingsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSelectiveSyncSettingsChanged = "team_selective_sync_settings_changed"
    }
}
