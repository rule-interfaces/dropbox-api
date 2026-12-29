public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDesktopClientSession: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var clientType: Dropbox.TeamDesktopPlatform
        public var clientVersion: String
        public var hostName: String
        public var isDeleteOnUnlinkSupported: Bool
        public var platform: String
        public var country: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sessionId: String,
            clientType: Dropbox.TeamDesktopPlatform,
            clientVersion: String,
            hostName: String,
            isDeleteOnUnlinkSupported: Bool,
            platform: String,
            country: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sessionId = sessionId
            self.clientType = clientType
            self.clientVersion = clientVersion
            self.hostName = hostName
            self.isDeleteOnUnlinkSupported = isDeleteOnUnlinkSupported
            self.platform = platform
            self.country = country
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
        }
    }
}
