import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertSensitivityLowest: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertingAlertSensitivityLowest.Tag

        public init() {
            self.tag = .lowest
        }

        private init(tag: Dropbox.TeamLogAdminAlertingAlertSensitivityLowest.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityLowest.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityLowest {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lowest
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertSensitivityMedium: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertingAlertSensitivityMedium.Tag

        public init() {
            self.tag = .medium
        }

        private init(tag: Dropbox.TeamLogAdminAlertingAlertSensitivityMedium.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityMedium.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityMedium {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case medium
    }
}
