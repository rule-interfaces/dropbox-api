import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAdminAlertingChangedAlertConfigDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAdminAlertingChangedAlertConfigDetails.Tag
        public var alertName: String
        public var newAlertConfig: Dropbox.TeamLogAdminAlertingAlertConfiguration
        public var previousAlertConfig: Dropbox.TeamLogAdminAlertingAlertConfiguration

        public init(alertName: String, newAlertConfig: Dropbox.TeamLogAdminAlertingAlertConfiguration, previousAlertConfig: Dropbox.TeamLogAdminAlertingAlertConfiguration) {
            self.alertName = alertName
            self.newAlertConfig = newAlertConfig
            self.previousAlertConfig = previousAlertConfig
            self.tag = .adminAlertingChangedAlertConfigDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsAdminAlertingChangedAlertConfigDetails.Tag,
            alertName: String,
            newAlertConfig: Dropbox.TeamLogAdminAlertingAlertConfiguration,
            previousAlertConfig: Dropbox.TeamLogAdminAlertingAlertConfiguration
        ) {
            self.tag = tag
            self.alertName = alertName
            self.newAlertConfig = newAlertConfig
            self.previousAlertConfig = previousAlertConfig
        }
    }
}

extension Dropbox.TeamLogEventDetailsAdminAlertingChangedAlertConfigDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAdminAlertingChangedAlertConfigDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminAlertingChangedAlertConfigDetails = "admin_alerting_changed_alert_config_details"
    }
}
