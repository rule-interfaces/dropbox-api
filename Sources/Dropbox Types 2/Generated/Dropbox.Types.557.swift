import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsWebSessionsChangeActiveSessionLimitDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsWebSessionsChangeActiveSessionLimitDetails.Tag
        public var newValue: String
        public var previousValue: String

        public init(newValue: String, previousValue: String) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .webSessionsChangeActiveSessionLimitDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsWebSessionsChangeActiveSessionLimitDetails.Tag, newValue: String, previousValue: String) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsWebSessionsChangeActiveSessionLimitDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsWebSessionsChangeActiveSessionLimitDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSessionsChangeActiveSessionLimitDetails = "web_sessions_change_active_session_limit_details"
    }
}
