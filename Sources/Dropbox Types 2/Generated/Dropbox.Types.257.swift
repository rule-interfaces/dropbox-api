import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMediaHubDownloadPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMediaHubDownloadPolicyChanged.Tag

        public init() {
            self.tag = .mediaHubDownloadPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMediaHubDownloadPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMediaHubDownloadPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMediaHubDownloadPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubDownloadPolicyChanged = "media_hub_download_policy_changed"
    }
}
