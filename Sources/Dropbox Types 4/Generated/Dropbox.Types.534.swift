import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSendForSignaturePolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSendForSignaturePolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogSendForSignaturePolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSendForSignaturePolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSendForSignaturePolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSendForSignaturePolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSendForSignaturePolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogSendForSignaturePolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSendForSignaturePolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSendForSignaturePolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
