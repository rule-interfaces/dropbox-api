import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGovernancePolicyExportRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGovernancePolicyExportRemoved.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .governancePolicyExportRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeGovernancePolicyExportRemoved.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyExportRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyExportRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyExportRemoved = "governance_policy_export_removed"
    }
}
