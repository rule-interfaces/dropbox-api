import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertSeverityEnumInfo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertSeverityEnumInfo.Tag

        public init() {
            self.tag = .info
        }

        private init(tag: Dropbox.TeamLogAdminAlertSeverityEnumInfo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumInfo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumInfo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case info
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertSeverityEnumLow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertSeverityEnumLow.Tag

        public init() {
            self.tag = .low
        }

        private init(tag: Dropbox.TeamLogAdminAlertSeverityEnumLow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumLow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumLow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case low
    }
}
