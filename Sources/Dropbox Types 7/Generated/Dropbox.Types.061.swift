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
    public struct SharingLinkMetadataOther: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var visibility: Dropbox.SharingVisibility
        @Named(".tag")
        public var tag: String
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(url: String, visibility: Dropbox.SharingVisibility, tag: String, expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.url = url
            self.visibility = visibility
            self.tag = tag
            self.expires = expires
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberPermission: Hashable, Sendable, JSON.Coded {
        public var action: Dropbox.SharingMemberAction
        public var allow: Bool
        public var reason: Dropbox.SharingPermissionDeniedReason?

        public init(action: Dropbox.SharingMemberAction, allow: Bool, reason: Dropbox.SharingPermissionDeniedReason? = nil) {
            self.action = action
            self.allow = allow
            self.reason = reason
        }
    }
}
