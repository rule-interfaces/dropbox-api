import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamSelectiveSyncSettingsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamSelectiveSyncSettingsChanged.Tag

        public init() {
            self.tag = .teamSelectiveSyncSettingsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamSelectiveSyncSettingsChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamSelectiveSyncSettingsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamSelectiveSyncSettingsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSelectiveSyncSettingsChanged = "team_selective_sync_settings_changed"
    }
}
