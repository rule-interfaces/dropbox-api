import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAclUpdatePolicyOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAclUpdatePolicyOwner.Tag

        public init() {
            self.tag = .owner
        }

        private init(tag: Dropbox.SharingAclUpdatePolicyOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAclUpdatePolicyOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAclUpdatePolicyOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case owner
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAclUpdatePolicyEditors: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAclUpdatePolicyEditors.Tag

        public init() {
            self.tag = .editors
        }

        private init(tag: Dropbox.SharingAclUpdatePolicyEditors.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAclUpdatePolicyEditors.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAclUpdatePolicyEditors {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editors
    }
}
