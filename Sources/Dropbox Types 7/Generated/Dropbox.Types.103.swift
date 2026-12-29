import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAdminAlertingTriggeredAlertDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAdminAlertingTriggeredAlertDetails.Tag
        public var alertCategory: Dropbox.TeamLogAdminAlertCategoryEnum
        public var alertInstanceId: String
        public var alertName: String
        public var alertSeverity: Dropbox.TeamLogAdminAlertSeverityEnum

        public init(alertCategory: Dropbox.TeamLogAdminAlertCategoryEnum, alertInstanceId: String, alertName: String, alertSeverity: Dropbox.TeamLogAdminAlertSeverityEnum) {
            self.alertCategory = alertCategory
            self.alertInstanceId = alertInstanceId
            self.alertName = alertName
            self.alertSeverity = alertSeverity
            self.tag = .adminAlertingTriggeredAlertDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsAdminAlertingTriggeredAlertDetails.Tag,
            alertCategory: Dropbox.TeamLogAdminAlertCategoryEnum,
            alertInstanceId: String,
            alertName: String,
            alertSeverity: Dropbox.TeamLogAdminAlertSeverityEnum
        ) {
            self.tag = tag
            self.alertCategory = alertCategory
            self.alertInstanceId = alertInstanceId
            self.alertName = alertName
            self.alertSeverity = alertSeverity
        }
    }
}

extension Dropbox.TeamLogEventDetailsAdminAlertingTriggeredAlertDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAdminAlertingTriggeredAlertDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingTriggeredAlertDetails = "admin_alerting_triggered_alert_details"
    }
}
