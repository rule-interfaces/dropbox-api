import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingTooManyMountsErrorHomeMountsExceeded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingTooManyMountsErrorHomeMountsExceeded.Tag
        public var currentCount: UInt64
        public var limit: UInt64
        public var newCount: UInt64

        public init(currentCount: UInt64, limit: UInt64, newCount: UInt64) {
            self.currentCount = currentCount
            self.limit = limit
            self.newCount = newCount
            self.tag = .homeMountsExceeded
        }

        private init(tag: Dropbox.SharingTooManyMountsErrorHomeMountsExceeded.Tag, currentCount: UInt64, limit: UInt64, newCount: UInt64) {
            self.tag = tag
            self.currentCount = currentCount
            self.limit = limit
            self.newCount = newCount
        }
    }
}

extension Dropbox.SharingTooManyMountsErrorHomeMountsExceeded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingTooManyMountsErrorHomeMountsExceeded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case homeMountsExceeded = "home_mounts_exceeded"
    }
}
