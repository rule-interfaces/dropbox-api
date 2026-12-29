import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAdminAlertingAlertStateChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAdminAlertingAlertStateChangedDetails.Tag
        public var alertCategory: Dropbox.TeamLogAdminAlertCategoryEnum
        public var alertInstanceId: String
        public var alertName: String
        public var alertSeverity: Dropbox.TeamLogAdminAlertSeverityEnum
        public var newValue: Dropbox.TeamLogAdminAlertGeneralStateEnum
        public var previousValue: Dropbox.TeamLogAdminAlertGeneralStateEnum

        public init(
            alertCategory: Dropbox.TeamLogAdminAlertCategoryEnum,
            alertInstanceId: String,
            alertName: String,
            alertSeverity: Dropbox.TeamLogAdminAlertSeverityEnum,
            newValue: Dropbox.TeamLogAdminAlertGeneralStateEnum,
            previousValue: Dropbox.TeamLogAdminAlertGeneralStateEnum
        ) {
            self.alertCategory = alertCategory
            self.alertInstanceId = alertInstanceId
            self.alertName = alertName
            self.alertSeverity = alertSeverity
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .adminAlertingAlertStateChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsAdminAlertingAlertStateChangedDetails.Tag,
            alertCategory: Dropbox.TeamLogAdminAlertCategoryEnum,
            alertInstanceId: String,
            alertName: String,
            alertSeverity: Dropbox.TeamLogAdminAlertSeverityEnum,
            newValue: Dropbox.TeamLogAdminAlertGeneralStateEnum,
            previousValue: Dropbox.TeamLogAdminAlertGeneralStateEnum
        ) {
            self.tag = tag
            self.alertCategory = alertCategory
            self.alertInstanceId = alertInstanceId
            self.alertName = alertName
            self.alertSeverity = alertSeverity
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsAdminAlertingAlertStateChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAdminAlertingAlertStateChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingAlertStateChangedDetails = "admin_alerting_alert_state_changed_details"
    }
}
