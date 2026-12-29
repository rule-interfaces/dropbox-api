import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashConnectorStatusFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashConnectorStatusFail.Tag

        public init() {
            self.tag = .fail
        }

        private init(tag: Dropbox.TeamLogDashConnectorStatusFail.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashConnectorStatusFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashConnectorStatusFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fail
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashConnectorStatusSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashConnectorStatusSuccess.Tag

        public init() {
            self.tag = .success
        }

        private init(tag: Dropbox.TeamLogDashConnectorStatusSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashConnectorStatusSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashConnectorStatusSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
