import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEmailIngestPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEmailIngestPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .emailIngestPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeEmailIngestPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEmailIngestPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEmailIngestPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailIngestPolicyChanged = "email_ingest_policy_changed"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEmmAddException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEmmAddException.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .emmAddException
        }

        private init(tag: Dropbox.TeamLogEventTypeEmmAddException.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEmmAddException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEmmAddException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmAddException = "emm_add_exception"
    }
}
