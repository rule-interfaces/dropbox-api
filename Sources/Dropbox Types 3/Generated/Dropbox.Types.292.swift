import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperOfflineModePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperOfflineModePolicyChanged.Tag

        public init() {
            self.tag = .paperOfflineModePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperOfflineModePolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperOfflineModePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperOfflineModePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperOfflineModePolicyChanged = "paper_offline_mode_policy_changed"
    }
}
