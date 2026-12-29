import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeResellerSupportSessionEnd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeResellerSupportSessionEnd.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .resellerSupportSessionEnd
        }

        private init(tag: Dropbox.TeamLogEventTypeResellerSupportSessionEnd.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeResellerSupportSessionEnd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeResellerSupportSessionEnd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportSessionEnd = "reseller_support_session_end"
    }
}
