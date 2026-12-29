import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceDeleteOnUnlinkSuccessDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkSuccessDetails.Tag
        public var displayName: String?
        public var sessionInfo: Dropbox.TeamLogSessionLogInfo?

        public init(displayName: String? = nil, sessionInfo: Dropbox.TeamLogSessionLogInfo? = nil) {
            self.displayName = displayName
            self.sessionInfo = sessionInfo
            self.tag = .deviceDeleteOnUnlinkSuccessDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkSuccessDetails.Tag, displayName: String?, sessionInfo: Dropbox.TeamLogSessionLogInfo?) {
            self.tag = tag
            self.displayName = displayName
            self.sessionInfo = sessionInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkSuccessDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceDeleteOnUnlinkSuccessDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceDeleteOnUnlinkSuccessDetails = "device_delete_on_unlink_success_details"
    }
}
