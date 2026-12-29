import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersPageMembersSuspendBatchJobStatusComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.MembersPageMembersSuspendBatchJobStatusComplete.Tag
        public var failed: Int64
        public var reportDelivery: Dropbox.MembersPageMembersSuspendBatchReportDeliveryStatus
        public var requested: Int64
        public var suspended: Int64
        public var unknown: Int64

        public init(failed: Int64, reportDelivery: Dropbox.MembersPageMembersSuspendBatchReportDeliveryStatus, requested: Int64, suspended: Int64, unknown: Int64) {
            self.failed = failed
            self.reportDelivery = reportDelivery
            self.requested = requested
            self.suspended = suspended
            self.unknown = unknown
            self.tag = .complete
        }

        private init(
            tag: Dropbox.MembersPageMembersSuspendBatchJobStatusComplete.Tag,
            failed: Int64,
            reportDelivery: Dropbox.MembersPageMembersSuspendBatchReportDeliveryStatus,
            requested: Int64,
            suspended: Int64,
            unknown: Int64
        ) {
            self.tag = tag
            self.failed = failed
            self.reportDelivery = reportDelivery
            self.requested = requested
            self.suspended = suspended
            self.unknown = unknown
        }
    }
}

extension Dropbox.MembersPageMembersSuspendBatchJobStatusComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.MembersPageMembersSuspendBatchJobStatusComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}
