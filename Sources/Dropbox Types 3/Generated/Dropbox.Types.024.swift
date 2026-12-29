import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgResellerSupportSessionEnd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgResellerSupportSessionEnd.Tag

        public init() {
            self.tag = .resellerSupportSessionEnd
        }

        private init(tag: Dropbox.TeamLogEventTypeArgResellerSupportSessionEnd.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgResellerSupportSessionEnd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgResellerSupportSessionEnd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportSessionEnd = "reseller_support_session_end"
    }
}
