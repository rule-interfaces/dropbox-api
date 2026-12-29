import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingChangeLinkExpirationPolicyAllowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingChangeLinkExpirationPolicyAllowed.Tag

        public init() {
            self.tag = .allowed
        }

        private init(tag: Dropbox.SharingChangeLinkExpirationPolicyAllowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingChangeLinkExpirationPolicyAllowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingChangeLinkExpirationPolicyAllowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowed
    }
}
