import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSmartSyncOptOutPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSmartSyncOptOutPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogSmartSyncOptOutPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSmartSyncOptOutPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSmartSyncOptOutPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSmartSyncOptOutPolicyOptedOut: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSmartSyncOptOutPolicyOptedOut.Tag

        public init() {
            self.tag = .optedOut
        }

        private init(tag: Dropbox.TeamLogSmartSyncOptOutPolicyOptedOut.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSmartSyncOptOutPolicyOptedOut.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSmartSyncOptOutPolicyOptedOut {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optedOut = "opted_out"
    }
}
