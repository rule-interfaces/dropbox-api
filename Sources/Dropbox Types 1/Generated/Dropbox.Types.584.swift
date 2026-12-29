import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertSensitivityInvalid: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertingAlertSensitivityInvalid.Tag

        public init() {
            self.tag = .invalid
        }

        private init(tag: Dropbox.TeamLogAdminAlertingAlertSensitivityInvalid.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityInvalid.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityInvalid {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalid
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertSensitivityLow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertingAlertSensitivityLow.Tag

        public init() {
            self.tag = .low
        }

        private init(tag: Dropbox.TeamLogAdminAlertingAlertSensitivityLow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityLow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityLow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case low
    }
}
