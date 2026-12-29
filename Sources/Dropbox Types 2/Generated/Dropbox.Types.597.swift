import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAdminEmailRemindersChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAdminEmailRemindersChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .adminEmailRemindersChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeAdminEmailRemindersChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAdminEmailRemindersChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAdminEmailRemindersChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminEmailRemindersChanged = "admin_email_reminders_changed"
    }
}
