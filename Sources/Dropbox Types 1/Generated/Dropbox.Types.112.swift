public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamActiveWebSession: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var browser: String
        public var os: String
        public var userAgent: String
        public var country: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sessionId: String,
            browser: String,
            os: String,
            userAgent: String,
            country: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sessionId = sessionId
            self.browser = browser
            self.os = os
            self.userAgent = userAgent
            self.country = country
            self.created = created
            self.ipAddress = ipAddress
            self.updated = updated
            self.expires = expires
        }
    }
}
