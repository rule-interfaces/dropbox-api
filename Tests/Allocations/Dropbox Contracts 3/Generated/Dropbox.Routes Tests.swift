#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dropbox_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DropboxContracts3.TeamLog.GetEvents.route", expected: 2) { Benchmark.consume(DropboxContracts3.TeamLog.GetEvents.route) }
            Self.record("DropboxContracts3.TeamLog.GetEventsContinue.route", expected: 2) { Benchmark.consume(DropboxContracts3.TeamLog.GetEventsContinue.route) }
            Self.record("DropboxContracts3.Users.Features.GetValues.route", expected: 2) { Benchmark.consume(DropboxContracts3.Users.Features.GetValues.route) }
            Self.record("DropboxContracts3.Users.GetAccount.route", expected: 2) { Benchmark.consume(DropboxContracts3.Users.GetAccount.route) }
            Self.record("DropboxContracts3.Users.GetAccountBatch.route", expected: 3) { Benchmark.consume(DropboxContracts3.Users.GetAccountBatch.route) }
            Self.record("DropboxContracts3.Users.GetCurrentAccount.route", expected: 3) { Benchmark.consume(DropboxContracts3.Users.GetCurrentAccount.route) }
            Self.record("DropboxContracts3.Users.GetSpaceUsage.route", expected: 2) { Benchmark.consume(DropboxContracts3.Users.GetSpaceUsage.route) }
        }
    }
#endif
