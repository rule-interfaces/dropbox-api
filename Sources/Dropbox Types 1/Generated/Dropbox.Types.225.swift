import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersPageMembersSuspendBatchReportDeliveryStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public var tag: Dropbox.MembersPageMembersSuspendBatchReportDeliveryStatus.Tag

        public init(tag: Dropbox.MembersPageMembersSuspendBatchReportDeliveryStatus.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.MembersPageMembersSuspendBatchReportDeliveryStatus.Tag {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unspecified": .unspecified
            case "pending": .pending
            case "delivered": .delivered
            case "failed": .failed
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "unspecified"
        case .pending: "pending"
        case .delivered: "delivered"
        case .failed: "failed"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Dropbox.MembersPageMembersSuspendBatchReportDeliveryStatus {
    public enum Tag: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case pending
        case delivered
        case failed
        case other
        case otherValue(String)
    }
}
