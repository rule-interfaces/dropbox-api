public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkMetadataCollection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkMetadataCollection.Tag
        public var url: String
        public var visibility: Dropbox.SharingVisibility
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(url: String, visibility: Dropbox.SharingVisibility, expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.url = url
            self.visibility = visibility
            self.expires = expires
            self.tag = .collection
        }

        private init(tag: Dropbox.SharingLinkMetadataCollection.Tag, url: String, visibility: Dropbox.SharingVisibility, expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.tag = tag
            self.url = url
            self.visibility = visibility
            self.expires = expires
        }
    }
}

extension Dropbox.SharingLinkMetadataCollection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkMetadataCollection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case collection
    }
}
