public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDesktopDeviceSessionLogInfo: Hashable, Sendable, JSON.Coded {
        public var clientType: Dropbox.TeamDesktopPlatform
        public var hostName: String
        public var isDeleteOnUnlinkSupported: Bool
        public var platform: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientVersion: String?
        public var sessionInfo: Dropbox.TeamLogDesktopSessionLogInfo?

        public init(
            clientType: Dropbox.TeamDesktopPlatform,
            hostName: String,
            isDeleteOnUnlinkSupported: Bool,
            platform: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            clientVersion: String? = nil,
            sessionInfo: Dropbox.TeamLogDesktopSessionLogInfo? = nil
        ) {
            self.clientType = clientType
            self.hostName = hostName
            self.isDeleteOnUnlinkSupported = isDeleteOnUnlinkSupported
            self.platform = platform
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.clientVersion = clientVersion
            self.sessionInfo = sessionInfo
        }
    }
}
