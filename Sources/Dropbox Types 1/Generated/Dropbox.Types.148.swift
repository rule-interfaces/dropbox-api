import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesPaperDocUpdatePolicyAppend: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesPaperDocUpdatePolicyAppend.Tag

        public init() {
            self.tag = .append
        }

        private init(tag: Dropbox.FilesPaperDocUpdatePolicyAppend.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesPaperDocUpdatePolicyAppend.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesPaperDocUpdatePolicyAppend {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case append
    }
}
