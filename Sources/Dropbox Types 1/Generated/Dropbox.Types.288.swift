import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonUserAccountType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonUserAccountType.Tag

        public init() {
            self.tag = .userAccountType
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonUserAccountType.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonUserAccountType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonUserAccountType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userAccountType = "user_account_type"
    }
}
