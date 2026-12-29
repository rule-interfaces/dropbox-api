import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDefaultFolderPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDefaultFolderPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDefaultFolderPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDefaultFolderPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDefaultFolderPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDefaultFolderPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDefaultFolderPolicyChanged = "paper_default_folder_policy_changed"
    }
}
