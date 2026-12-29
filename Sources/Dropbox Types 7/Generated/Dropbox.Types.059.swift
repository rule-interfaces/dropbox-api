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
    public struct SharingLinkMetadataPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkMetadataPath.Tag
        public var url: String
        public var visibility: Dropbox.SharingVisibility
        public var path: String
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(url: String, visibility: Dropbox.SharingVisibility, path: String, expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.url = url
            self.visibility = visibility
            self.path = path
            self.expires = expires
            self.tag = .path
        }

        private init(tag: Dropbox.SharingLinkMetadataPath.Tag, url: String, visibility: Dropbox.SharingVisibility, path: String, expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.tag = tag
            self.url = url
            self.visibility = visibility
            self.path = path
            self.expires = expires
        }
    }
}

extension Dropbox.SharingLinkMetadataPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkMetadataPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}
