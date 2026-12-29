import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertStatePolicyOff: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertingAlertStatePolicyOff.Tag

        public init() {
            self.tag = .off
        }

        private init(tag: Dropbox.TeamLogAdminAlertingAlertStatePolicyOff.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertingAlertStatePolicyOff.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertingAlertStatePolicyOff {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertingAlertStatePolicyOn: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertingAlertStatePolicyOn.Tag

        public init() {
            self.tag = .on
        }

        private init(tag: Dropbox.TeamLogAdminAlertingAlertStatePolicyOn.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertingAlertStatePolicyOn.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertingAlertStatePolicyOn {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case on
    }
}
