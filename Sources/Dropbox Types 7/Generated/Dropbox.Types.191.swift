import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubSharedLinkDownloadSettingChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubSharedLinkDownloadSettingChangedDetails.Tag
        public var newValue: Dropbox.TeamLogMediaHubSharedLinkDownloadSetting
        public var previousValue: Dropbox.TeamLogMediaHubSharedLinkDownloadSetting
        public var targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType
        public var project: Dropbox.TeamLogMediaHubProjectLogInfo?

        public init(
            newValue: Dropbox.TeamLogMediaHubSharedLinkDownloadSetting,
            previousValue: Dropbox.TeamLogMediaHubSharedLinkDownloadSetting,
            targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType,
            project: Dropbox.TeamLogMediaHubProjectLogInfo? = nil
        ) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.targetType = targetType
            self.project = project
            self.tag = .mediaHubSharedLinkDownloadSettingChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMediaHubSharedLinkDownloadSettingChangedDetails.Tag,
            newValue: Dropbox.TeamLogMediaHubSharedLinkDownloadSetting,
            previousValue: Dropbox.TeamLogMediaHubSharedLinkDownloadSetting,
            targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType,
            project: Dropbox.TeamLogMediaHubProjectLogInfo?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
            self.targetType = targetType
            self.project = project
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubSharedLinkDownloadSettingChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubSharedLinkDownloadSettingChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkDownloadSettingChangedDetails = "media_hub_shared_link_download_setting_changed_details"
    }
}
