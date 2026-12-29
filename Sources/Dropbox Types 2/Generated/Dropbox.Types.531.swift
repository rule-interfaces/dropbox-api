import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsRiscSecurityEventDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsRiscSecurityEventDetails.Tag
        public var eventType: String
        public var issuer: String
        public var reason: String

        public init(eventType: String, issuer: String, reason: String) {
            self.eventType = eventType
            self.issuer = issuer
            self.reason = reason
            self.tag = .riscSecurityEventDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsRiscSecurityEventDetails.Tag, eventType: String, issuer: String, reason: String) {
            self.tag = tag
            self.eventType = eventType
            self.issuer = issuer
            self.reason = reason
        }
    }
}

extension Dropbox.TeamLogEventDetailsRiscSecurityEventDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsRiscSecurityEventDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case riscSecurityEventDetails = "risc_security_event_details"
    }
}
