import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamSelectiveSyncSettingsChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamSelectiveSyncSettingsChangedDetails.Tag
        public var newValue: Dropbox.FilesSyncSetting
        public var previousValue: Dropbox.FilesSyncSetting

        public init(newValue: Dropbox.FilesSyncSetting, previousValue: Dropbox.FilesSyncSetting) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .teamSelectiveSyncSettingsChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamSelectiveSyncSettingsChangedDetails.Tag, newValue: Dropbox.FilesSyncSetting, previousValue: Dropbox.FilesSyncSetting) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamSelectiveSyncSettingsChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamSelectiveSyncSettingsChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSelectiveSyncSettingsChangedDetails = "team_selective_sync_settings_changed_details"
    }
}
