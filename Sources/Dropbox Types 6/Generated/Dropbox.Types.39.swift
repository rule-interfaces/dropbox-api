public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLinkedDeviceLogInfoWebDeviceSession: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLinkedDeviceLogInfoWebDeviceSession.Tag
        public var browser: String
        public var os: String
        public var userAgent: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sessionInfo: Dropbox.TeamLogWebSessionLogInfo?

        public init(
            browser: String,
            os: String,
            userAgent: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sessionInfo: Dropbox.TeamLogWebSessionLogInfo? = nil
        ) {
            self.browser = browser
            self.os = os
            self.userAgent = userAgent
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.sessionInfo = sessionInfo
            self.tag = .webDeviceSession
        }

        private init(
            tag: Dropbox.TeamLogLinkedDeviceLogInfoWebDeviceSession.Tag,
            browser: String,
            os: String,
            userAgent: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            ipAddress: String?,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            sessionInfo: Dropbox.TeamLogWebSessionLogInfo?
        ) {
            self.tag = tag
            self.browser = browser
            self.os = os
            self.userAgent = userAgent
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.sessionInfo = sessionInfo
        }
    }
}

extension Dropbox.TeamLogLinkedDeviceLogInfoWebDeviceSession.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLinkedDeviceLogInfoWebDeviceSession {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webDeviceSession = "web_device_session"
    }
}
