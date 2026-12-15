Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314858;
	b=PXB5qb05/CwN8IUcx0/lG34p38ozUW7bVGWIGsUCl2pzNjfwHUFRcQtpn8lZ8HRaq1CG
	 Jt9RqZhDesKLccX/pfTdQq2N3gRv7opTJq4ZppuxPQtfVUj8LPnL7hE/uXDCvPUtZGnyK
	 kfSdqq5JlG7W+Ur8Kl69sFFMI6l7EXJGrArGDS2g7mCR1fSHwmbee7HTPc3io/kavWMqm
	 otT8KOVh8LhWlQKlmBQ5wnTjWAxMyBa1o6LFom8aLQwZBUS7GQcC3VwzWX2CD2AG+pfWZ
	 AexVp8uxiR9nrC8wmgoywJSh28jzfTS/QFRH2LrjFtIPWm1NxaeRcX6vbbU1E5idUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314858;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:Received:Message-ID:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tPjloBAZwfUw811qhA7yv7jxwARpGCx1PPd121Dne4s=;
	b=yPkNKbKTTedpCFJcweSOTWRFLOf8Y6jmVshfWCMt14c/2y7ioSxL201s4BDQ04VkOPnz
	 +NPNX3plhtATwzVTLYZ/72Mc0F3G+Ut1dBRiF8crHUAe2rtYYG3CAGMa+KJ5zl6bOakVL
	 JyZ7wFaPPDJRM0SzZItrrA2QAdLgGXYOq/05pQBPsqsdmFI621hC/VmOz41S4Di5YGdo0
	 vZ2C7lSVoQeOnxZpxKWFEliJLAhOwNuHW6KScf3eGPY25sk8usIky+41ubT1xraj4GfJW
	 trV3EEYXe63DDP0NOyx1aenvDyQCTfZ90cywKFYXfACKDdC/fONU1ZEi0lS7OpyLA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devguards.com;
	spf=pass smtp.mailfrom=cf-bounce.devguards.com;
	dkim=pass header.d=devguards.com header.i=@devguards.com header.a=rsa-sha256 header.s=cf-bounce header.b=NNm7KnkD;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=FIA9ddux;
	arc=none smtp.remote-ip=104.30.16.82
Received: from bg-ic.cloudflare-smtp.net (bg-ic.cloudflare-smtp.net [104.30.16.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919D8606A68C
	for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 06:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919D8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devguards.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.devguards.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devguards.com header.i=@devguards.com header.a=rsa-sha256 header.s=cf-bounce header.b=NNm7KnkD;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=FIA9ddux
DKIM2-Signature: i=1; m=1; t=1797314856; d=devguards.com; mf=PGIxYXVrY2s2
	dmFpd2NrdGRqemxpaXRyM2NlNHZ3dmpteGRzM3Vwc2pteHNzZXZ3M2t6d3FAY2YtYm91bmNl
	LmRldmd1YXJkcy5jb20+; rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==; s=
	cf-bounce:rsa-sha256:JlKMI0DLUaby43urtP3Q0eUoR4/fFyoNjvroqL20/iv7qPyv9x5H
	M4MRjx8t+MKg2Ymniq9HbPP6LFcn5r137W2pCr/lH5bnjluCnotDFC7S7Oe+tktVtvZWp037
	XR3XixFEZfcdBtoqsedaZ1v2I+RxORSXcetqpqFF2j815tQyEzrOk52MtyVB2OsfhSSaNYIw
	Ccm9ctUzFuqTcAseu482deW/Fbsl5EeiWG8Do581YLSUnXh4IjEWrQiRoGN4CQ+SKtciz5Fo
	tYATvUFyZh9+itfYjfzw3oguzZvt/tyP3urd5I8VE99FsWlCf6HHoZhtVQXV4RYlj4TAvRKy
	QA==;
Message-Instance: m=1; h=sha256:e6nLH3mXvi6/XZ/V97jLf9BMt0/fGVsUbWxkXl0q
	zD0=:ft/PcEV+UK/Ur20iExT0QMGOInZyidG8x++B23adwXQ=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=devguards.com; c=relaxed/relaxed;
	h=Cc:To:Subject:Date:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797314856; x=1797919656; bh=
	tPjloBAZwfUw811qhA7yv7jxwARpGCx1PPd121Dne4s=; b=NNm7KnkDX7B95IGY93EYvS2Y15k
	5PThlnZt2D4fPv3GLK7TibDnzIQX9GvgeMAPZ07wDUmYrePFXnqmSIfo2imU+ANGisfrnK1YggT
	F7yejJ7WFaUQoFGDvTAQJ+8qLJNv5Is+8K+kd3349VoVKtn3ddwfK+HHtYWuzNV9V4otpS48tjr
	VbLyDQF607Wiy4IJnLJz8EVYbfxkLjZZc3gBW+1qeqPtZ4Y1t1ri8ZLg+jJc6D47q6AeHW2bUKt
	0xAXmJ+IbHh1fWT2iD1drM22a58qEXs82EoAG5y1iBf/rXpxtX+tHJBMzDavwfBp6mkXr9MpgZp
	YERKxe9tOCWShow==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=Cc:To:Subject:Date:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797314856; x=1797919656; bh=
	tPjloBAZwfUw811qhA7yv7jxwARpGCx1PPd121Dne4s=; b=FIA9dduxicF8eiqf0tk1mLtntpl
	A+vL3tbUKBYWNG6X2JpPQq3TYkmUhTYKswnJyOkAIDbyAxRRZOK7ecnaIVl9wwImtV142vR805P
	EiNwqjMQwgCKs2o598yXeRHNc0OXUgVQ9jf2o1STqyu7PONHolF7VO4Unomp7n/ClkJAPwxkoDD
	n0sIpiLWpZZKVQR1HPGCAsLRzp86ixMQxPtzcnUc9TEXjeV+HHdnqQb8Q8uiGlVRigKCCaCBiLD
	NhBLLAgiHwvoNLiqSZtzkaJQMYFs65W+FFYPc5DKDb/fhaltMnCoWLA/4Kl/aabWyjbODpcZv6D
	dxQVJhCPglkdbpw==;
Feedback-ID: devguards.com:5:5:Cloudflare
Received: from authenticated-submission.invalid
        by mx.cloudflare.net (Cloudflare Email Submission) with ESMTPSA id m08E4kjDeRTt; Tue, 15 Dec 2026 06:07:23 +0000
Message-ID: <Eq05cu9EzQ3dZTBObjuspshYMltxDEZU6M9Q@devguards.com>
From: =?utf-8?q?Nguy=E1=BB=85n_V=C4=83n_Cao_Nguy=C3=AAn?= <nguyen@devguards.com>
Date: Tue, 15 Dec 2026 13:07:11 +0700
Subject: [PATCH] fuse: drop stale page cache refilled during a
 write-through write
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAA/ZIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3bTS4lTd8hLd4pLEnFRdC0OLFAtjw6TURKMkJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaAPURXkVxAAAA
X-Change-ID: 20261215-fuse-wt-stale-818d831bea2b
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joanne Koong <joannelkoong@gmail.com>, 
 Bernd Schubert <bernd@bsbernd.com>, Brian Foster <bfoster@redhat.com>, 
 "guangming.zhao" <giveme.gulu@gmail.com>, stable@vger.kernel.org, 
 =?utf-8?q?Nguy=E1=BB=85n_V=C4=83n_Cao_Nguy=C3=AAn?= <nguyen@devguards.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797314844; l=7303;
 i=nguyen@devguards.com; s=devguards; h=from:subject:message-id;
 bh=ft/PcEV+UK/Ur20iExT0QMGOInZyidG8x++B23adwXQ=;
 b=XS6zJk/KWjcCnYAPfJGcSAPMcbJTKrcLhqpkYyLQ2VqofIDC5RDTH8NBpXlkTuROU0ObPcTip
 dqUIbUp+2DrBTgib9XziTo7bnkAkpjZHnBRxaikl+MILtXkab/ar5Vc
X-Developer-Key: i=nguyen@devguards.com; a=ed25519;
 pk=y5Fkhea3liJ/OQ6F8DLh+Sbuelkfn5xtJBzBE1yfkEQ=

In write-through mode fuse_fill_write_pages() unlocks every uptodate
folio before fuse_send_write_pages() sends the WRITE (commit 4f06dd92b5d0
("fuse: fix write deadlock")).  If the folio is invalidated in that
window, by an open answered without FOPEN_KEEP_CACHE or by an
auto_inval_data mtime change, invalidate_inode_pages2() removes it even
though the writer holds a reference.  A concurrent read then fetches the
old data from the server, which does not have the WRITE yet, and caches
it as uptodate.  It stays cached after write() returns, so later reads,
through read() or a mapping, return data older than a completed write.

Once the WRITE has completed, invalidate its range again if any of its
folios left the page cache meanwhile, as generic_file_direct_write() and
fuse_direct_write_iter() do for read-ahead that raced with a write.  The
common path costs one comparison per folio, and readers never wait for
writers.

Written and tested with Claude Opus 5.5 (Anthropic).

Reported-by: guangming.zhao <giveme.gulu@gmail.com>
Closes: https://lore.kernel.org/all/20251009110623.3115511-1-giveme.gulu@gmail.com/
Fixes: 4f06dd92b5d0 ("fuse: fix write deadlock")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyễn Văn Cao Nguyên <nguyen@devguards.com>
---
This fixes the race of the October 2025 thread [1], which was discussed
but not fixed: v7.4-rc7, fuse.git for-next and linux-next still have it.

Why not the approaches from the thread:

- Keeping the folios locked until the reply (the original patch): the
  deadlock commit 4f06dd92b5d0 fixed, as Joanne pointed out.

- FUSE_I_MTIME_UNSTABLE, or a GETATTR reply flag saying whether to
  invalidate (Miklos, 10 and 13 Oct): both remove the auto_inval_data
  trigger only.  An open without FOPEN_KEEP_CACHE drops the folio in the
  same window and is the default of libfuse's passthrough_ll: with
  auto_inval_data off, opens alone give tens of thousands of stale reads
  in 30 s (case D below).  The reply flag also needs read/write
  exclusion, as noted in the thread, and is a protocol change every
  server has to adopt, so it cannot go to stable.  Not invalidating on
  our own mtime changes is still worth doing for performance, as a
  separate change.

- Marking the folios writeback across the request (Miklos's test patch
  of 14/15 Oct): it fixes the race too, but every invalidation of the
  file then waits for the WRITE in flight.  In single 30 s runs of the
  reproducer, its readers of case A did 29% fewer read() calls and 90%
  fewer reads of the mapping than with this patch, and its openers of
  case B 32% fewer opens (B's readers did 34% more reads); under fio
  below it completed 6 to 11% fewer writes in each of five interleaved
  rounds.  It also sets writeback state on folios that were never dirty,
  which needs inode_attach_wb() and the writeback-may-deadlock-on-reclaim
  flag on every fuse mapping.

- Tracking the ranges of writes in flight and holding READs that overlap
  them (the reporter, 10 Oct): the read/write exclusion above, with a
  new structure to maintain.

Testing

Reproducer: a C program (writer, pread() readers, a reader of a shared
mapping, threads that open and close the file) against libfuse 3.18.3's
unmodified example/passthrough (A: attr_timeout=0, auto_inval_data) and
example/passthrough_ll (B: default cache mode, opens without
FOPEN_KEEP_CACHE; C: -o writeback, the control; D: as B with one line in
lo_init() turning auto_inval_data off, so opens are the only trigger).
A read is stale when it returns data older than a write that returned
before the read started.  arm64 VM, 8 vCPUs, one 30 s run per case;
0.6 to 136 million reads of each kind per case.

Stale read() / stale reads of the mapping:

  case                   v7.4-rc7      +patch  +writeback marking
  A passthrough          288 / 12496   0 / 0   0 / 0
  B passthrough_ll       596 / 1354    0 / 0   0 / 0
  C passthrough_ll -o wb 0 / 0         0 / 0   0 / 0
  D B w/o auto_inval    65387 / 21446 0 / 0   (not run)

  case                   v6.12.122      +patch
  A passthrough          2486 / 53465   0 / 0
  B passthrough_ll       206417 / 90392 0 / 0
  C passthrough_ll -o wb 0 / 0          0 / 0
  D B w/o auto_inval    158498 / 59789 0 / 0

The patched v7.4-rc7 also ran A and B for 120 s each: no stale read in
11.0 million read() calls and 8.5 million reads of the mapping.

fstests: a new generic test (sent separately to fstests@) runs the same
program; it fails on v7.4-rc7 and v6.12.122 and passes with the patch.
The quick group on FSTYP=fuse with passthrough_ll gives the same results
with and without the patch: 22 failures of 652 on v7.4-rc7, 21 on
v6.12.122.

Cost (fio, passthrough_ll, one job doing 4 KiB random writes and four
doing 4 KiB random reads of one 64 MiB file, 20 s, 5 interleaved runs,
medians):

  v7.4-rc7             write IOPS  read IOPS  write p50  read p50
  stock                21086       35425      41 us      86 us
  +patch               21626       36347      42 us      87 us
  +writeback marking   19865       36900      46 us      84 us

The patch costs nothing measurable here (run-to-run spread up to 15%).

Not tested: x86 (arm64 only), lockdep, writeback_cache beyond the
control (case C), virtiofs, DAX.

Not covered: a refilled folio that a shared writable mapping dirtied
before the new invalidation is laundered to the server, old bytes
included, before it is dropped, and a launder failure or -EBUSY is
ignored, as after a direct write.

Found while testing a FUSE daemon against a simulated fs/fuse.  The
reproducer and the fstests test:
https://github.com/nvcnvn/rock-solid/tree/main/spikes/fuse-notify-thread/upstream

[1] https://lore.kernel.org/all/20251009110623.3115511-1-giveme.gulu@gmail.com/
---
 fs/fuse/file.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index c64b2a8b5..95b6bb8f4 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1272,6 +1272,7 @@ static ssize_t fuse_send_write_pages(struct fuse_io_args *ia,
 	struct file *file = iocb->ki_filp;
 	struct fuse_file *ff = file->private_data;
 	struct fuse_mount *fm = ff->fm;
+	bool dropped = false;
 	unsigned int i;
 	int err;
 
@@ -1290,11 +1291,23 @@ static ssize_t fuse_send_write_pages(struct fuse_io_args *ia,
 	for (i = 0; i < ap->num_folios; i++) {
 		struct folio *folio = ap->folios[i];
 
+		if (READ_ONCE(folio->mapping) != inode->i_mapping)
+			dropped = true;
 		if (ia->write.folio_locked && (i == ap->num_folios - 1))
 			folio_unlock(folio);
 		folio_put(folio);
 	}
 
+	/*
+	 * fuse_fill_write_pages() left the uptodate folios unlocked.  If one
+	 * was invalidated before the server had the new data, a read may have
+	 * cached the old data in its place: invalidate the range again, as
+	 * after a direct write.
+	 */
+	if (dropped)
+		invalidate_inode_pages2_range(inode->i_mapping, pos >> PAGE_SHIFT,
+					      (pos + count - 1) >> PAGE_SHIFT);
+
 	return err;
 }
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261215-fuse-wt-stale-818d831bea2b

Best regards,
--  
Nguyễn Văn Cao Nguyên <nguyen@devguards.com>

