import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperSharingPublicPolicyTypeDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperSharingPublicPolicyTypeDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.PaperSharingPublicPolicyTypeDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperSharingPublicPolicyTypeDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperSharingPublicPolicyTypeDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
