import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileTransfersPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileTransfersPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileTransfersPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeFileTransfersPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileTransfersPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileTransfersPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersPolicyChanged = "file_transfers_policy_changed"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFlexibleFileNamesPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFlexibleFileNamesPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .flexibleFileNamesPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeFlexibleFileNamesPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFlexibleFileNamesPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFlexibleFileNamesPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flexibleFileNamesPolicyChanged = "flexible_file_names_policy_changed"
    }
}
