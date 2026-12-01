Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134704;
	b=ZLe0OxY7JcadQFlF4AJdGLr1UGk13bDs/mFnXpLl0OM1epJ/PjJ0qziHaUMIhVya1eBa
	 BsVZiCA8rdbvEFX4anR9oDvUierOdLs6+D+5nCpNRENrkZ4oB0joxGj7O2WaJ8EJDhkIN
	 glWJyiNMJ5YeJRoutxJRSTy/zZRCfrOEdhsftoCT3anPFQ+CmUDFTqfI8pkBOXJL2ZAu/
	 svOEB+K3Dh4WoLjRTdjOXmro1qmqCgruiNv0msPfYaEOLg6jSrJnDmUxecSsmaApj4B2g
	 tFaRbt6T3Tlnncjt6vLjbKBcRSNzjSj9ThvkR6oh92ddeK7QM6/hMYiu9F91REkmUQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134704;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=H9Z5PwCEK/GihVGbqBo98HEX0Az09QYjYnnLbEF8Deg=;
	b=slLL+LgFSuDCZnMxnRui4is34v+3Ky1g1mJ/4WLOwmrnX/WoB78Trw/P/GRxX2pbstc0
	 awRSBAtactpDfdu6n/rS/fTNvui+UW1JJMVG6DBqPR1GfBKC2RBkl4ejwlHCZi4MCv9WA
	 cJeJwzaJWrAmu1wLpuSyvTXPN6N6C/sdcB4i2hv+7m/4KLC5gKZjbPozof7HFPXp9l24h
	 MIomLuR4OtoVjg0SrPn0jWmK+jPCJK3GG1XJugdsLSL3TWJoIOMmEhio0ir0jvhTkGUmb
	 4DXuYy092Sw2qoNImrFoQlBavR391+bO4fa4ZulvKNVPjPrCidhVRo+PUpjoWnEwEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="ouEAp1/O";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FFE606A31A
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 14:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ouEAp1/O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID; bh=H9Z5PwCEK/GihVG
	bqBo98HEX0Az09QYjYnnLbEF8Deg=; b=ouEAp1/ODT5EhXlChnw+0XUqNcXeu/s
	bt83xIUVUV1NN2Ixq2d0n4RVhIqegb0XtYZuwHxE0AnZIKH6z5BnQwTq9a+Wqvlm
	t7Uchq5azgCanDSA3Hb9IAntgLq9x+jjStlZRXomYXSH3Aim205eoIjVUcqRzupJ
	WiLVmUSVokyw=
From: Shawn Shao <shawnq1@163.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] fuse: clear stale page-cache data before direct-I/O extension
Date: Tue, 01 Dec 2026 14:18:15 -0000
Message-ID:
 <179613469562.187341.16331566312641178129.1796134695.1-1-shawnq1@163.com>
X-CM-TRANSID:PigvCgB3nS4n1w5rXnmRJQ--.9687S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCrW8ZFWkCrW3uFWUXw1rCrg_yoWrJF4rpr
	WYkr1avr4UJFWUCFn3ZF4UZw1F9wn5uay7GFyUJw17Za13Cw1vyF9YkryUtF4YvrWrGw4F
	yw4UKa43Xay8X3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlFAXUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8glebGsO1ymIXwAA3F
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list

Hello,

A FUSE file opened with FOPEN_DIRECT_IO can expose stale page-cache data when
an extending write starts after the old end of file.  The direct-I/O path
invalidates pages covering the write itself, but it does not clear the range
between the old i_size and the write offset before fuse_write_update_attr()
publishes the larger size.

A process that previously dirtied bytes past EOF through a MAP_SHARED mapping
can therefore read those bytes after the direct-I/O write makes the gap part
of the file.  The included FUSE server/client reproducer observes the stale
bytes in the page cache and also observes them being written back to the
server when the direct-I/O file is closed.

The buffered write path already clears this gap with
truncate_pagecache_range() before writing.  This adds the same operation to
the common FOPEN_DIRECT_IO write entry point, covering both synchronous and
asynchronous requests before they are submitted.

This is related to, but distinct from, my earlier report about a larger size
returned by FUSE_GETATTR: that report concerns fuse_change_attributes_i();
this trigger uses FOPEN_DIRECT_IO and does not require GETATTR.

The trigger requires a FUSE server that returns FOPEN_KEEP_CACHE and
FOPEN_DIRECT_IO for separate opens of the same file.  It demonstrates stale
file contents and writeback within that FUSE filesystem.  It does not
establish a cross-user disclosure or privilege escalation.

HEAD commit:    7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
git tree:       194227446ae61b4971eea1b7bed06856fe3cc477
source version: v7.3-23903-g7cd8495c0f162 (Linux 7.4.0-rc4)
compiler:       gcc 11.4.0, GNU ld 2.38

The Gist contains the standalone PoC, exact kernel configuration, full
baseline and fixed-kernel console output, patch, and reproducible build/run
instructions:

    https://gist.githubusercontent.com/shaos26/94f67aa7af346dcdfeb8b80658c28647/raw/04ea360ce23413142bea04cbfc2c328f97aebe0a/poc.c
    https://gist.githubusercontent.com/shaos26/94f67aa7af346dcdfeb8b80658c28647/raw/04ea360ce23413142bea04cbfc2c328f97aebe0a/kernel-config.txt
    https://gist.githubusercontent.com/shaos26/94f67aa7af346dcdfeb8b80658c28647/raw/04ea360ce23413142bea04cbfc2c328f97aebe0a/console-output.txt
    https://gist.githubusercontent.com/shaos26/94f67aa7af346dcdfeb8b80658c28647/raw/04ea360ce23413142bea04cbfc2c328f97aebe0a/fix.patch
    https://gist.githubusercontent.com/shaos26/94f67aa7af346dcdfeb8b80658c28647/raw/04ea360ce23413142bea04cbfc2c328f97aebe0a/repro.md

The reproduction builds the kernel from the commit above, runs the PoC on the
unmodified kernel, applies the patch, and repeats the same cases.  The
positive baseline returns 100 stale marker bytes from a 100-byte read over
the newly exposed gap; the patched run returns 100 zero bytes.  Buffered,
same-page, truncate, and clean-tail controls return zeroes on both kernels.

Signed-off-by: Shawn Shao <shawnq1@163.com>

Thanks,
Shawn Shao

---
fs/fuse/file.c | 4 ++++
1 file changed, 4 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 993a1d2b31511..5bebe1abb5e60 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -1853,6 +1853,10 @@ static ssize_t fuse_direct_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	res = generic_write_checks(iocb, from);
 	if (res > 0) {
 		loff_t pos = iocb->ki_pos;
+		loff_t oldsize = i_size_read(inode);
+
+		if (pos > oldsize)
+			truncate_pagecache_range(inode, oldsize, pos - 1);
 
 		task_io_account_write(res);
 		if (!is_sync_kiocb(iocb)) {
-- 
2.43.0

