import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContentDeletionProtectionPolicyOnAllFiles: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContentDeletionProtectionPolicyOnAllFiles.Tag

        public init() {
            self.tag = .onAllFiles
        }

        private init(tag: Dropbox.TeamLogContentDeletionProtectionPolicyOnAllFiles.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogContentDeletionProtectionPolicyOnAllFiles.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContentDeletionProtectionPolicyOnAllFiles {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onAllFiles = "on_all_files"
    }
}
