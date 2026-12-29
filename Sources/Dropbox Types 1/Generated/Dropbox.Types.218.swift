public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkExpirySetExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkExpirySetExpiry.Tag
        public var setExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(setExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.setExpiry = setExpiry
            self.tag = .setExpiry
        }

        private init(tag: Dropbox.SharingLinkExpirySetExpiry.Tag, setExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.tag = tag
            self.setExpiry = setExpiry
        }
    }
}

extension Dropbox.SharingLinkExpirySetExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkExpirySetExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setExpiry = "set_expiry"
    }
}
