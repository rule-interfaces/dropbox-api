import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPaperDocUpdatePolicyOverwrite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesPaperDocUpdatePolicyOverwrite.Tag

        public init() {
            self.tag = .overwrite
        }

        private init(tag: Dropbox.FilesPaperDocUpdatePolicyOverwrite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesPaperDocUpdatePolicyOverwrite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesPaperDocUpdatePolicyOverwrite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overwrite
    }
}
