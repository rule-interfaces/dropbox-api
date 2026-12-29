import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocUpdatePolicyPrepend: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperPaperDocUpdatePolicyPrepend.Tag

        public init() {
            self.tag = .prepend
        }

        private init(tag: Dropbox.PaperPaperDocUpdatePolicyPrepend.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperPaperDocUpdatePolicyPrepend.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperPaperDocUpdatePolicyPrepend {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prepend
    }
}
