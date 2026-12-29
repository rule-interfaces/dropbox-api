import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertSeverityEnumMedium: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertSeverityEnumMedium.Tag

        public init() {
            self.tag = .medium
        }

        private init(tag: Dropbox.TeamLogAdminAlertSeverityEnumMedium.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumMedium.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumMedium {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case medium
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertSeverityEnumNa: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertSeverityEnumNa.Tag

        public init() {
            self.tag = .na
        }

        private init(tag: Dropbox.TeamLogAdminAlertSeverityEnumNa.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumNa.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumNa {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case na
    }
}
