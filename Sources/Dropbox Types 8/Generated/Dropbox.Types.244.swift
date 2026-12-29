public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLinkedDeviceLogInfoLegacyDeviceSession: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLinkedDeviceLogInfoLegacyDeviceSession.Tag
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientVersion: String?
        public var deviceType: String?
        public var displayName: String?
        public var isEmmManaged: Bool?
        public var legacyUniqId: String?
        public var macAddress: String?
        public var osVersion: String?
        public var platform: String?
        public var sessionInfo: Dropbox.TeamLogSessionLogInfo?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            clientVersion: String? = nil,
            deviceType: String? = nil,
            displayName: String? = nil,
            isEmmManaged: Bool? = nil,
            legacyUniqId: String? = nil,
            macAddress: String? = nil,
            osVersion: String? = nil,
            platform: String? = nil,
            sessionInfo: Dropbox.TeamLogSessionLogInfo? = nil
        ) {
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.clientVersion = clientVersion
            self.deviceType = deviceType
            self.displayName = displayName
            self.isEmmManaged = isEmmManaged
            self.legacyUniqId = legacyUniqId
            self.macAddress = macAddress
            self.osVersion = osVersion
            self.platform = platform
            self.sessionInfo = sessionInfo
            self.tag = .legacyDeviceSession
        }

        private init(
            tag: Dropbox.TeamLogLinkedDeviceLogInfoLegacyDeviceSession.Tag,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            ipAddress: String?,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            clientVersion: String?,
            deviceType: String?,
            displayName: String?,
            isEmmManaged: Bool?,
            legacyUniqId: String?,
            macAddress: String?,
            osVersion: String?,
            platform: String?,
            sessionInfo: Dropbox.TeamLogSessionLogInfo?
        ) {
            self.tag = tag
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.clientVersion = clientVersion
            self.deviceType = deviceType
            self.displayName = displayName
            self.isEmmManaged = isEmmManaged
            self.legacyUniqId = legacyUniqId
            self.macAddress = macAddress
            self.osVersion = osVersion
            self.platform = platform
            self.sessionInfo = sessionInfo
        }
    }
}

extension Dropbox.TeamLogLinkedDeviceLogInfoLegacyDeviceSession.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLinkedDeviceLogInfoLegacyDeviceSession {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legacyDeviceSession = "legacy_device_session"
    }
}
