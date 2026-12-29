import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperChangeDeploymentPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperChangeDeploymentPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperChangeDeploymentPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypePaperChangeDeploymentPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperChangeDeploymentPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperChangeDeploymentPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeDeploymentPolicy = "paper_change_deployment_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperChangeMemberLinkPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperChangeMemberLinkPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperChangeMemberLinkPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypePaperChangeMemberLinkPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperChangeMemberLinkPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperChangeMemberLinkPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeMemberLinkPolicy = "paper_change_member_link_policy"
    }
}
