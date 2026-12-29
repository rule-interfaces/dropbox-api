import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAdminEmailRemindersChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAdminEmailRemindersChangedDetails.Tag
        public var newValue: Dropbox.TeamLogAdminEmailRemindersPolicy
        public var previousValue: Dropbox.TeamLogAdminEmailRemindersPolicy

        public init(newValue: Dropbox.TeamLogAdminEmailRemindersPolicy, previousValue: Dropbox.TeamLogAdminEmailRemindersPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .adminEmailRemindersChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsAdminEmailRemindersChangedDetails.Tag,
            newValue: Dropbox.TeamLogAdminEmailRemindersPolicy,
            previousValue: Dropbox.TeamLogAdminEmailRemindersPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsAdminEmailRemindersChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAdminEmailRemindersChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminEmailRemindersChangedDetails = "admin_email_reminders_changed_details"
    }
}
