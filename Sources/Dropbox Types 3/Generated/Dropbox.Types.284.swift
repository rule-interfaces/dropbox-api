import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperChangeDeploymentPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperChangeDeploymentPolicy.Tag

        public init() {
            self.tag = .paperChangeDeploymentPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperChangeDeploymentPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperChangeDeploymentPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperChangeDeploymentPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeDeploymentPolicy = "paper_change_deployment_policy"
    }
}
