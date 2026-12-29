import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgRiscSecurityEvent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgRiscSecurityEvent.Tag

        public init() {
            self.tag = .riscSecurityEvent
        }

        private init(tag: Dropbox.TeamLogEventTypeArgRiscSecurityEvent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgRiscSecurityEvent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgRiscSecurityEvent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case riscSecurityEvent = "risc_security_event"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoAddCert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoAddCert.Tag

        public init() {
            self.tag = .ssoAddCert
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoAddCert.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoAddCert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoAddCert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoAddCert = "sso_add_cert"
    }
}
