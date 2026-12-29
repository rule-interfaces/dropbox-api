import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonInsufficientPlan: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonInsufficientPlan.Tag
        public var message: String
        public var upsellUrl: String?

        public init(message: String, upsellUrl: String? = nil) {
            self.message = message
            self.upsellUrl = upsellUrl
            self.tag = .insufficientPlan
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonInsufficientPlan.Tag, message: String, upsellUrl: String?) {
            self.tag = tag
            self.message = message
            self.upsellUrl = upsellUrl
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonInsufficientPlan.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonInsufficientPlan {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insufficientPlan = "insufficient_plan"
    }
}
