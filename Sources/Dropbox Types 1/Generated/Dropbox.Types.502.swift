import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertGeneralStateEnumInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertGeneralStateEnumInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.TeamLogAdminAlertGeneralStateEnumInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertGeneralStateEnumNa: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertGeneralStateEnumNa.Tag

        public init() {
            self.tag = .na
        }

        private init(tag: Dropbox.TeamLogAdminAlertGeneralStateEnumNa.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumNa.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumNa {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case na
    }
}
