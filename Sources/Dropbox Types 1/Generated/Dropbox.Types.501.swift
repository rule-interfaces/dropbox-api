import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertGeneralStateEnumActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertGeneralStateEnumActive.Tag

        public init() {
            self.tag = .active
        }

        private init(tag: Dropbox.TeamLogAdminAlertGeneralStateEnumActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertGeneralStateEnumDismissed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertGeneralStateEnumDismissed.Tag

        public init() {
            self.tag = .dismissed
        }

        private init(tag: Dropbox.TeamLogAdminAlertGeneralStateEnumDismissed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumDismissed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnumDismissed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dismissed
    }
}
