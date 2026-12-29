public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLinkedDeviceLogInfoMobileDeviceSession: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLinkedDeviceLogInfoMobileDeviceSession.Tag
        public var clientType: Dropbox.TeamMobileClientPlatform
        public var deviceName: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientVersion: String?
        public var lastCarrier: String?
        public var osVersion: String?
        public var sessionInfo: Dropbox.TeamLogMobileSessionLogInfo?

        public init(
            clientType: Dropbox.TeamMobileClientPlatform,
            deviceName: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            clientVersion: String? = nil,
            lastCarrier: String? = nil,
            osVersion: String? = nil,
            sessionInfo: Dropbox.TeamLogMobileSessionLogInfo? = nil
        ) {
            self.clientType = clientType
            self.deviceName = deviceName
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.clientVersion = clientVersion
            self.lastCarrier = lastCarrier
            self.osVersion = osVersion
            self.sessionInfo = sessionInfo
            self.tag = .mobileDeviceSession
        }

        private init(
            tag: Dropbox.TeamLogLinkedDeviceLogInfoMobileDeviceSession.Tag,
            clientType: Dropbox.TeamMobileClientPlatform,
            deviceName: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            ipAddress: String?,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            clientVersion: String?,
            lastCarrier: String?,
            osVersion: String?,
            sessionInfo: Dropbox.TeamLogMobileSessionLogInfo?
        ) {
            self.tag = tag
            self.clientType = clientType
            self.deviceName = deviceName
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.clientVersion = clientVersion
            self.lastCarrier = lastCarrier
            self.osVersion = osVersion
            self.sessionInfo = sessionInfo
        }
    }
}

extension Dropbox.TeamLogLinkedDeviceLogInfoMobileDeviceSession.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLinkedDeviceLogInfoMobileDeviceSession {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobileDeviceSession = "mobile_device_session"
    }
}
