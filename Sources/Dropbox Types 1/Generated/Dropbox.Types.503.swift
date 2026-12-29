import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertGeneralStateEnumResolved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertGeneralStateEnumResolved.Tag

        public init() {
            self.tag = .resolved
        }

        private init(tag: Dropbox.TeamLogAdminAlertGeneralStateEnumResolved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumResolved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumResolved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resolved
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashStackTypeCypress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashStackTypeCypress.Tag

        public init() {
            self.tag = .cypress
        }

        private init(tag: Dropbox.TeamLogDashStackTypeCypress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashStackTypeCypress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashStackTypeCypress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cypress
    }
}
