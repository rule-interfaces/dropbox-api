import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocUpdatePolicyAppend: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperPaperDocUpdatePolicyAppend.Tag

        public init() {
            self.tag = .append
        }

        private init(tag: Dropbox.PaperPaperDocUpdatePolicyAppend.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperPaperDocUpdatePolicyAppend.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperPaperDocUpdatePolicyAppend {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case append
    }
}
