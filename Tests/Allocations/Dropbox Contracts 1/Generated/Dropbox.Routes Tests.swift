#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dropbox_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DropboxContracts1.Account.DeleteProfilePhoto.route", expected: 3) { Benchmark.consume(DropboxContracts1.Account.DeleteProfilePhoto.route) }
            Self.record("DropboxContracts1.Account.GetPhoto.route", expected: 2) { Benchmark.consume(DropboxContracts1.Account.GetPhoto.route) }
            Self.record("DropboxContracts1.Account.SetProfilePhoto.route", expected: 3) { Benchmark.consume(DropboxContracts1.Account.SetProfilePhoto.route) }
            Self.record("DropboxContracts1.Auth.Token.FromOauth1.route", expected: 2) { Benchmark.consume(DropboxContracts1.Auth.Token.FromOauth1.route) }
            Self.record("DropboxContracts1.Auth.Token.Revoke.route", expected: 2) { Benchmark.consume(DropboxContracts1.Auth.Token.Revoke.route) }
            Self.record("DropboxContracts1.Check.App.route", expected: 2) { Benchmark.consume(DropboxContracts1.Check.App.route) }
            Self.record("DropboxContracts1.Check.User.route", expected: 2) { Benchmark.consume(DropboxContracts1.Check.User.route) }
            Self.record("DropboxContracts1.Contacts.DeleteManualContacts.route", expected: 3) { Benchmark.consume(DropboxContracts1.Contacts.DeleteManualContacts.route) }
            Self.record("DropboxContracts1.Contacts.DeleteManualContactsBatch.route", expected: 3) { Benchmark.consume(DropboxContracts1.Contacts.DeleteManualContactsBatch.route) }
            Self.record("DropboxContracts1.FileProperties.Properties.Add.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Properties.Add.route) }
            Self.record("DropboxContracts1.FileProperties.Properties.Overwrite.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Properties.Overwrite.route) }
            Self.record("DropboxContracts1.FileProperties.Properties.Remove.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Properties.Remove.route) }
            Self.record("DropboxContracts1.FileProperties.Properties.Search.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Properties.Search.route) }
            Self.record("DropboxContracts1.FileProperties.Properties.SearchContinue.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Properties.SearchContinue.route) }
            Self.record("DropboxContracts1.FileProperties.Properties.Update.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Properties.Update.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.AddForTeam.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.AddForTeam.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.AddForUser.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.AddForUser.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.GetForTeam.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.GetForTeam.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.GetForUser.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.GetForUser.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.ListForTeam.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.ListForTeam.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.ListForUser.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.ListForUser.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.RemoveForTeam.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.RemoveForTeam.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.RemoveForUser.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.RemoveForUser.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.UpdateForTeam.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.UpdateForTeam.route) }
            Self.record("DropboxContracts1.FileProperties.Templates.UpdateForUser.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileProperties.Templates.UpdateForUser.route) }
            Self.record("DropboxContracts1.FileRequests.Count.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileRequests.Count.route) }
            Self.record("DropboxContracts1.FileRequests.Create.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileRequests.Create.route) }
            Self.record("DropboxContracts1.FileRequests.Delete.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileRequests.Delete.route) }
            Self.record("DropboxContracts1.FileRequests.DeleteAllClosed.route", expected: 3) { Benchmark.consume(DropboxContracts1.FileRequests.DeleteAllClosed.route) }
            Self.record("DropboxContracts1.FileRequests.Get.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileRequests.Get.route) }
            Self.record("DropboxContracts1.FileRequests.List.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileRequests.List.route) }
            Self.record("DropboxContracts1.FileRequests.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileRequests.ListContinue.route) }
            Self.record("DropboxContracts1.FileRequests.ListV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileRequests.ListV2.route) }
            Self.record("DropboxContracts1.FileRequests.Update.route", expected: 2) { Benchmark.consume(DropboxContracts1.FileRequests.Update.route) }
            Self.record("DropboxContracts1.Files.Alpha.GetMetadata.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Alpha.GetMetadata.route) }
            Self.record("DropboxContracts1.Files.Alpha.Upload.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Alpha.Upload.route) }
            Self.record("DropboxContracts1.Files.CopyReference.Get.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.CopyReference.Get.route) }
            Self.record("DropboxContracts1.Files.CopyReference.Save.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.CopyReference.Save.route) }
            Self.record("DropboxContracts1.Files.Paper.Create.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Paper.Create.route) }
            Self.record("DropboxContracts1.Files.Paper.Update.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Paper.Update.route) }
            Self.record("DropboxContracts1.Files.Properties.Add.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Properties.Add.route) }
            Self.record("DropboxContracts1.Files.Properties.Overwrite.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Properties.Overwrite.route) }
            Self.record("DropboxContracts1.Files.Properties.Update.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Properties.Update.route) }
            Self.record("DropboxContracts1.Files.Tags.Add.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Tags.Add.route) }
            Self.record("DropboxContracts1.Files.Tags.Get.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Tags.Get.route) }
            Self.record("DropboxContracts1.Files.Tags.Remove.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Tags.Remove.route) }
            Self.record("DropboxContracts1.Files.UploadSession.Append.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.Append.route) }
            Self.record("DropboxContracts1.Files.UploadSession.AppendBatch.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.AppendBatch.route) }
            Self.record("DropboxContracts1.Files.UploadSession.AppendV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.AppendV2.route) }
            Self.record("DropboxContracts1.Files.UploadSession.Finish.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.Finish.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DropboxContracts1.Files.UploadSession.FinishBatch.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.FinishBatch.route) }
            Self.record("DropboxContracts1.Files.UploadSession.FinishBatchCheck.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.FinishBatchCheck.route) }
            Self.record("DropboxContracts1.Files.UploadSession.FinishBatchV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.FinishBatchV2.route) }
            Self.record("DropboxContracts1.Files.UploadSession.Start.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.Start.route) }
            Self.record("DropboxContracts1.Files.UploadSession.StartBatch.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.UploadSession.StartBatch.route) }
            Self.record("DropboxContracts1.Files.Copy.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Copy.route) }
            Self.record("DropboxContracts1.Files.CopyBatch.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.CopyBatch.route) }
            Self.record("DropboxContracts1.Files.CopyBatchCheck.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.CopyBatchCheck.route) }
            Self.record("DropboxContracts1.Files.CopyBatchCheckV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.CopyBatchCheckV2.route) }
            Self.record("DropboxContracts1.Files.CopyBatchV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.CopyBatchV2.route) }
            Self.record("DropboxContracts1.Files.CopyV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.CopyV2.route) }
            Self.record("DropboxContracts1.Files.CreateFolder.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.CreateFolder.route) }
            Self.record("DropboxContracts1.Files.CreateFolderBatch.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.CreateFolderBatch.route) }
            Self.record("DropboxContracts1.Files.CreateFolderBatchCheck.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.CreateFolderBatchCheck.route) }
            Self.record("DropboxContracts1.Files.CreateFolderV2.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.CreateFolderV2.route) }
            Self.record("DropboxContracts1.Files.Delete.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Delete.route) }
            Self.record("DropboxContracts1.Files.DeleteBatch.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.DeleteBatch.route) }
            Self.record("DropboxContracts1.Files.DeleteBatchCheck.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.DeleteBatchCheck.route) }
            Self.record("DropboxContracts1.Files.DeleteV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.DeleteV2.route) }
            Self.record("DropboxContracts1.Files.Download.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Download.route) }
            Self.record("DropboxContracts1.Files.DownloadZip.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.DownloadZip.route) }
            Self.record("DropboxContracts1.Files.Export.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Export.route) }
            Self.record("DropboxContracts1.Files.GetFileLockBatch.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.GetFileLockBatch.route) }
            Self.record("DropboxContracts1.Files.GetMetadata.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.GetMetadata.route) }
            Self.record("DropboxContracts1.Files.GetPreview.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.GetPreview.route) }
            Self.record("DropboxContracts1.Files.GetTemporaryLink.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.GetTemporaryLink.route) }
            Self.record("DropboxContracts1.Files.GetTemporaryUploadLink.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.GetTemporaryUploadLink.route) }
            Self.record("DropboxContracts1.Files.GetThumbnail.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.GetThumbnail.route) }
            Self.record("DropboxContracts1.Files.GetThumbnailBatch.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.GetThumbnailBatch.route) }
            Self.record("DropboxContracts1.Files.GetThumbnailV2.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.GetThumbnailV2.route) }
            Self.record("DropboxContracts1.Files.ListFolder.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.ListFolder.route) }
            Self.record("DropboxContracts1.Files.ListFolderContinue.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.ListFolderContinue.route) }
            Self.record("DropboxContracts1.Files.ListFolderGetLatestCursor.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.ListFolderGetLatestCursor.route) }
            Self.record("DropboxContracts1.Files.ListFolderLongpoll.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.ListFolderLongpoll.route) }
            Self.record("DropboxContracts1.Files.ListRevisions.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.ListRevisions.route) }
            Self.record("DropboxContracts1.Files.LockFileBatch.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.LockFileBatch.route) }
            Self.record("DropboxContracts1.Files.Move.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Move.route) }
            Self.record("DropboxContracts1.Files.MoveBatch.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.MoveBatch.route) }
            Self.record("DropboxContracts1.Files.MoveBatchCheck.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.MoveBatchCheck.route) }
            Self.record("DropboxContracts1.Files.MoveBatchCheckV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.MoveBatchCheckV2.route) }
            Self.record("DropboxContracts1.Files.MoveBatchV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.MoveBatchV2.route) }
            Self.record("DropboxContracts1.Files.MoveV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.MoveV2.route) }
            Self.record("DropboxContracts1.Files.PermanentlyDelete.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.PermanentlyDelete.route) }
            Self.record("DropboxContracts1.Files.Restore.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Restore.route) }
            Self.record("DropboxContracts1.Files.SaveUrl.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.SaveUrl.route) }
            Self.record("DropboxContracts1.Files.SaveUrlCheckJobStatus.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.SaveUrlCheckJobStatus.route) }
            Self.record("DropboxContracts1.Files.Search.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Search.route) }
            Self.record("DropboxContracts1.Files.SearchContinueV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.SearchContinueV2.route) }
            Self.record("DropboxContracts1.Files.SearchV2.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.SearchV2.route) }
            Self.record("DropboxContracts1.Files.UnlockFileBatch.route", expected: 3) { Benchmark.consume(DropboxContracts1.Files.UnlockFileBatch.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DropboxContracts1.Files.Upload.route", expected: 2) { Benchmark.consume(DropboxContracts1.Files.Upload.route) }
            Self.record("DropboxContracts1.Openid.Userinfo.route", expected: 2) { Benchmark.consume(DropboxContracts1.Openid.Userinfo.route) }
            Self.record("DropboxContracts1.Paper.Docs.FolderUsers.List.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.FolderUsers.List.route) }
            Self.record("DropboxContracts1.Paper.Docs.FolderUsers.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.FolderUsers.ListContinue.route) }
            Self.record("DropboxContracts1.Paper.Docs.SharingPolicy.Get.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.SharingPolicy.Get.route) }
            Self.record("DropboxContracts1.Paper.Docs.SharingPolicy.Set.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.SharingPolicy.Set.route) }
            Self.record("DropboxContracts1.Paper.Docs.Users.Add.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.Users.Add.route) }
            Self.record("DropboxContracts1.Paper.Docs.Users.List.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.Users.List.route) }
            Self.record("DropboxContracts1.Paper.Docs.Users.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.Users.ListContinue.route) }
            Self.record("DropboxContracts1.Paper.Docs.Users.Remove.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.Users.Remove.route) }
            Self.record("DropboxContracts1.Paper.Docs.Archive.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.Archive.route) }
            Self.record("DropboxContracts1.Paper.Docs.Create.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.Create.route) }
            Self.record("DropboxContracts1.Paper.Docs.Download.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.Download.route) }
            Self.record("DropboxContracts1.Paper.Docs.GetFolderInfo.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.GetFolderInfo.route) }
            Self.record("DropboxContracts1.Paper.Docs.GetMetadata.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.GetMetadata.route) }
            Self.record("DropboxContracts1.Paper.Docs.List.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.List.route) }
            Self.record("DropboxContracts1.Paper.Docs.ListContinue.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.ListContinue.route) }
            Self.record("DropboxContracts1.Paper.Docs.PermanentlyDelete.route", expected: 3) { Benchmark.consume(DropboxContracts1.Paper.Docs.PermanentlyDelete.route) }
            Self.record("DropboxContracts1.Paper.Docs.Update.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Docs.Update.route) }
            Self.record("DropboxContracts1.Paper.Folders.Create.route", expected: 2) { Benchmark.consume(DropboxContracts1.Paper.Folders.Create.route) }
        }
    }
#endif
