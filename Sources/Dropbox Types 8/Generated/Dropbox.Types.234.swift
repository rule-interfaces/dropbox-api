public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogRecipientsConfiguration: Hashable, Sendable, JSON.Coded {
        public var emails: [String]?
        public var groups: [String]?
        public var recipientSettingType: Dropbox.TeamLogAlertRecipientsSettingType?

        public init(emails: [String]? = nil, groups: [String]? = nil, recipientSettingType: Dropbox.TeamLogAlertRecipientsSettingType? = nil) {
            self.emails = emails
            self.groups = groups
            self.recipientSettingType = recipientSettingType
        }
    }
}
