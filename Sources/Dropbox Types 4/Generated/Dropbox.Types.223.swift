import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeRiscSecurityEvent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeRiscSecurityEvent.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .riscSecurityEvent
        }

        private init(tag: Dropbox.TeamLogEventTypeRiscSecurityEvent.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeRiscSecurityEvent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeRiscSecurityEvent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case riscSecurityEvent = "risc_security_event"
    }
}
