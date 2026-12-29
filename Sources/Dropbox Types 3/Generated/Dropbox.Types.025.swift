import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgResellerSupportSessionStart: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgResellerSupportSessionStart.Tag

        public init() {
            self.tag = .resellerSupportSessionStart
        }

        private init(tag: Dropbox.TeamLogEventTypeArgResellerSupportSessionStart.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgResellerSupportSessionStart.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgResellerSupportSessionStart {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resellerSupportSessionStart = "reseller_support_session_start"
    }
}
