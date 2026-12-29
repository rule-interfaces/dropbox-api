import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkExpiryRemoveExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkExpiryRemoveExpiry.Tag

        public init() {
            self.tag = .removeExpiry
        }

        private init(tag: Dropbox.SharingLinkExpiryRemoveExpiry.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkExpiryRemoveExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkExpiryRemoveExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removeExpiry = "remove_expiry"
    }
}
