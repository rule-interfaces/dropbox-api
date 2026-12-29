import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceManagementEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceManagementEnabled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceManagementEnabled
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceManagementEnabled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceManagementEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceManagementEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceManagementEnabled = "device_management_enabled"
    }
}
