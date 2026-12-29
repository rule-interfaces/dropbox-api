import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEmmChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEmmChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .emmChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeEmmChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEmmChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEmmChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmChangePolicy = "emm_change_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEmmRemoveException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEmmRemoveException.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .emmRemoveException
        }

        private init(tag: Dropbox.TeamLogEventTypeEmmRemoveException.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEmmRemoveException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEmmRemoveException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmRemoveException = "emm_remove_exception"
    }
}
