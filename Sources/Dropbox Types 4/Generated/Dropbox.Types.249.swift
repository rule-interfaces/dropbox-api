import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperOfflineModePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperOfflineModePolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperOfflineModePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypePaperOfflineModePolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperOfflineModePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperOfflineModePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperOfflineModePolicyChanged = "paper_offline_mode_policy_changed"
    }
}
