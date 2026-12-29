import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEnterpriseSettingsLockingDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEnterpriseSettingsLockingDetails.Tag
        public var newSettingsPageLockingState: String
        public var previousSettingsPageLockingState: String
        public var settingsPageName: String
        public var teamName: String

        public init(newSettingsPageLockingState: String, previousSettingsPageLockingState: String, settingsPageName: String, teamName: String) {
            self.newSettingsPageLockingState = newSettingsPageLockingState
            self.previousSettingsPageLockingState = previousSettingsPageLockingState
            self.settingsPageName = settingsPageName
            self.teamName = teamName
            self.tag = .enterpriseSettingsLockingDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsEnterpriseSettingsLockingDetails.Tag,
            newSettingsPageLockingState: String,
            previousSettingsPageLockingState: String,
            settingsPageName: String,
            teamName: String
        ) {
            self.tag = tag
            self.newSettingsPageLockingState = newSettingsPageLockingState
            self.previousSettingsPageLockingState = previousSettingsPageLockingState
            self.settingsPageName = settingsPageName
            self.teamName = teamName
        }
    }
}

extension Dropbox.TeamLogEventDetailsEnterpriseSettingsLockingDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEnterpriseSettingsLockingDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseSettingsLockingDetails = "enterprise_settings_locking_details"
    }
}
