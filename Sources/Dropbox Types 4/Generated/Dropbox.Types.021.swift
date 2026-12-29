import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeResellerSupportSessionStart: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeResellerSupportSessionStart.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .resellerSupportSessionStart
        }

        private init(tag: Dropbox.TeamLogEventTypeResellerSupportSessionStart.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeResellerSupportSessionStart.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeResellerSupportSessionStart {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportSessionStart = "reseller_support_session_start"
    }
}
