import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperDefaultFolderPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperDefaultFolderPolicyChanged.Tag

        public init() {
            self.tag = .paperDefaultFolderPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperDefaultFolderPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperDefaultFolderPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperDefaultFolderPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDefaultFolderPolicyChanged = "paper_default_folder_policy_changed"
    }
}
