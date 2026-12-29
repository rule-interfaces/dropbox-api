import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFileTransfersPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFileTransfersPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogFileTransfersPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFileTransfersPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFileTransfersPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFlexibleFileNamesPolicyOff: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFlexibleFileNamesPolicyOff.Tag

        public init() {
            self.tag = .off
        }

        private init(tag: Dropbox.TeamLogFlexibleFileNamesPolicyOff.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyOff.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyOff {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}
