public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPathLinkMetadata: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var visibility: Dropbox.SharingVisibility
        public var path: String
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(url: String, visibility: Dropbox.SharingVisibility, path: String, expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.url = url
            self.visibility = visibility
            self.path = path
            self.expires = expires
        }
    }
}
