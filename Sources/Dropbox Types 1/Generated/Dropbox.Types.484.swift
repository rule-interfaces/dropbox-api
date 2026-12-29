import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityPolicyDisallowedReasonUserAccountType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityPolicyDisallowedReasonUserAccountType.Tag

        public init() {
            self.tag = .userAccountType
        }

        private init(tag: Dropbox.SharingVisibilityPolicyDisallowedReasonUserAccountType.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonUserAccountType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonUserAccountType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userAccountType = "user_account_type"
    }
}
