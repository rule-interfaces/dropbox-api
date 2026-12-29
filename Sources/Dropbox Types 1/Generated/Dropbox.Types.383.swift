import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingChangeLinkExpirationPolicyNotAllowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingChangeLinkExpirationPolicyNotAllowed.Tag

        public init() {
            self.tag = .notAllowed
        }

        private init(tag: Dropbox.SharingChangeLinkExpirationPolicyNotAllowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingChangeLinkExpirationPolicyNotAllowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingChangeLinkExpirationPolicyNotAllowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notAllowed = "not_allowed"
    }
}
