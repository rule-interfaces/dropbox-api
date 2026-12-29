public import Dropbox_Types_1
public import Dropbox_Types_4
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertConfiguration: Hashable, Sendable, JSON.Coded {
        public var alertState: Dropbox.TeamLogAdminAlertingAlertStatePolicy?
        public var excludedFileExtensions: String?
        public var malwareExclusionState: Dropbox.TeamLogMalwareExclusionState?
        public var recipientsSettings: Dropbox.TeamLogRecipientsConfiguration?
        public var sensitivityLevel: Dropbox.TeamLogAdminAlertingAlertSensitivity?
        public var text: String?

        public init(
            alertState: Dropbox.TeamLogAdminAlertingAlertStatePolicy? = nil,
            excludedFileExtensions: String? = nil,
            malwareExclusionState: Dropbox.TeamLogMalwareExclusionState? = nil,
            recipientsSettings: Dropbox.TeamLogRecipientsConfiguration? = nil,
            sensitivityLevel: Dropbox.TeamLogAdminAlertingAlertSensitivity? = nil,
            text: String? = nil
        ) {
            self.alertState = alertState
            self.excludedFileExtensions = excludedFileExtensions
            self.malwareExclusionState = malwareExclusionState
            self.recipientsSettings = recipientsSettings
            self.sensitivityLevel = sensitivityLevel
            self.text = text
        }
    }
}
