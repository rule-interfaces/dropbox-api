import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDeviceApprovalsPolicyUnlimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDeviceApprovalsPolicyUnlimited.Tag

        public init() {
            self.tag = .unlimited
        }

        private init(tag: Dropbox.TeamLogDeviceApprovalsPolicyUnlimited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDeviceApprovalsPolicyUnlimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDeviceApprovalsPolicyUnlimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlimited
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDeviceUnlinkPolicyKeep: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDeviceUnlinkPolicyKeep.Tag

        public init() {
            self.tag = .keep
        }

        private init(tag: Dropbox.TeamLogDeviceUnlinkPolicyKeep.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDeviceUnlinkPolicyKeep.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDeviceUnlinkPolicyKeep {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keep
    }
}
