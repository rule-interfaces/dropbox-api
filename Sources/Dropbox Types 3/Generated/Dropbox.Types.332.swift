import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgViewerInfoPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgViewerInfoPolicyChanged.Tag

        public init() {
            self.tag = .viewerInfoPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgViewerInfoPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgViewerInfoPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgViewerInfoPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case viewerInfoPolicyChanged = "viewer_info_policy_changed"
    }
}
