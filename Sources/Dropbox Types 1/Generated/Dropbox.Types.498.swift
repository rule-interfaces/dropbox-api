import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertCategoryEnumThreatManagement: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertCategoryEnumThreatManagement.Tag

        public init() {
            self.tag = .threatManagement
        }

        private init(tag: Dropbox.TeamLogAdminAlertCategoryEnumThreatManagement.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumThreatManagement.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumThreatManagement {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threatManagement = "threat_management"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertSeverityEnumHigh: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertSeverityEnumHigh.Tag

        public init() {
            self.tag = .high
        }

        private init(tag: Dropbox.TeamLogAdminAlertSeverityEnumHigh.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumHigh.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertSeverityEnumHigh {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case high
    }
}
