import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocUpdatePolicyOverwriteAll: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperPaperDocUpdatePolicyOverwriteAll.Tag

        public init() {
            self.tag = .overwriteAll
        }

        private init(tag: Dropbox.PaperPaperDocUpdatePolicyOverwriteAll.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperPaperDocUpdatePolicyOverwriteAll.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperPaperDocUpdatePolicyOverwriteAll {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overwriteAll = "overwrite_all"
    }
}
