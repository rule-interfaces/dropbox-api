import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupExternalSharingSettingOverrideChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupExternalSharingSettingOverrideChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupExternalSharingSettingOverrideChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupExternalSharingSettingOverrideChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupExternalSharingSettingOverrideChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupExternalSharingSettingOverrideChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupExternalSharingSettingOverrideChanged = "group_external_sharing_setting_override_changed"
    }
}
