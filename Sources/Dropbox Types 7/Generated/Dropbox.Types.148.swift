import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceUnlinkDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceUnlinkDetails.Tag
        public var deleteData: Bool
        public var displayName: String?
        public var sessionInfo: Dropbox.TeamLogSessionLogInfo?

        public init(deleteData: Bool, displayName: String? = nil, sessionInfo: Dropbox.TeamLogSessionLogInfo? = nil) {
            self.deleteData = deleteData
            self.displayName = displayName
            self.sessionInfo = sessionInfo
            self.tag = .deviceUnlinkDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceUnlinkDetails.Tag, deleteData: Bool, displayName: String?, sessionInfo: Dropbox.TeamLogSessionLogInfo?) {
            self.tag = tag
            self.deleteData = deleteData
            self.displayName = displayName
            self.sessionInfo = sessionInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceUnlinkDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceUnlinkDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceUnlinkDetails = "device_unlink_details"
    }
}
