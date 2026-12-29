import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGovernancePolicyExportCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGovernancePolicyExportCreated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .governancePolicyExportCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeGovernancePolicyExportCreated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyExportCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyExportCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyExportCreated = "governance_policy_export_created"
    }
}
