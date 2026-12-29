import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkActionChangeAudience: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkActionChangeAudience.Tag

        public init() {
            self.tag = .changeAudience
        }

        private init(tag: Dropbox.SharingLinkActionChangeAudience.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkActionChangeAudience.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkActionChangeAudience {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changeAudience = "change_audience"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkActionRemoveExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkActionRemoveExpiry.Tag

        public init() {
            self.tag = .removeExpiry
        }

        private init(tag: Dropbox.SharingLinkActionRemoveExpiry.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkActionRemoveExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkActionRemoveExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removeExpiry = "remove_expiry"
    }
}
