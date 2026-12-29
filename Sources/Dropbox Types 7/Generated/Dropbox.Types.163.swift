import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupExternalSharingSettingOverrideChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupExternalSharingSettingOverrideChangedDetails.Tag
        public var newValue: Dropbox.TeamLogExternalSharingSetting
        public var previousValue: Dropbox.TeamLogExternalSharingSetting

        public init(newValue: Dropbox.TeamLogExternalSharingSetting, previousValue: Dropbox.TeamLogExternalSharingSetting) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .groupExternalSharingSettingOverrideChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGroupExternalSharingSettingOverrideChangedDetails.Tag,
            newValue: Dropbox.TeamLogExternalSharingSetting,
            previousValue: Dropbox.TeamLogExternalSharingSetting
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupExternalSharingSettingOverrideChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupExternalSharingSettingOverrideChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupExternalSharingSettingOverrideChangedDetails = "group_external_sharing_setting_override_changed_details"
    }
}
