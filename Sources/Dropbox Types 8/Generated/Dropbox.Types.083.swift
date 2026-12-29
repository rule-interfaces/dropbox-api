public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMobileClientSession: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var clientType: Dropbox.TeamMobileClientPlatform
        public var deviceName: String
        public var country: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientVersion: String?
        public var lastCarrier: String?
        public var osVersion: String?

        public init(
            sessionId: String,
            clientType: Dropbox.TeamMobileClientPlatform,
            deviceName: String,
            country: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            clientVersion: String? = nil,
            lastCarrier: String? = nil,
            osVersion: String? = nil
        ) {
            self.sessionId = sessionId
            self.clientType = clientType
            self.deviceName = deviceName
            self.country = country
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.clientVersion = clientVersion
            self.lastCarrier = lastCarrier
            self.osVersion = osVersion
        }
    }
}
