import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGovernancePolicyExportRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGovernancePolicyExportRemoved.Tag

        public init() {
            self.tag = .governancePolicyExportRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGovernancePolicyExportRemoved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyExportRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyExportRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyExportRemoved = "governance_policy_export_removed"
    }
}
