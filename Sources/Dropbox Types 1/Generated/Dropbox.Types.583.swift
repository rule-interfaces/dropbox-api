import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertSensitivityHigh: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertingAlertSensitivityHigh.Tag

        public init() {
            self.tag = .high
        }

        private init(tag: Dropbox.TeamLogAdminAlertingAlertSensitivityHigh.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityHigh.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityHigh {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case high
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertSensitivityHighest: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertingAlertSensitivityHighest.Tag

        public init() {
            self.tag = .highest
        }

        private init(tag: Dropbox.TeamLogAdminAlertingAlertSensitivityHighest.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityHighest.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivityHighest {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case highest
    }
}
