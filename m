Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597313;
	b=zkU4LUxz0d8gkifCm4fu57ZFg8e/aG6T5XBOXrfiJAxH0vmd/xNxEfmdX0lfwKcJpowI
	 44nKLcJsGvV96pJ+Afh3CpAOf+c7BMQTVKEvMT+5X9LiGO68oDBgr1aVzw5jLKWD5mW+Z
	 PwsdHBgJag3j8wRmivkJatpuHHxy7gVIq4A6v+E2rs3Ej4Zh0IJa3G+DWREz5jzQFm3ee
	 VZzTa50up9wH7RbFBTzT1ZHAOt9Qz0tVKqHeKofqAUfsygzHzO/liYmWtqIefSlqtqlLa
	 awOSXN3A83pU2fV+uWSsRO2KeLDJWma4HKHQRA6lDcTIzQkVYH8fpBHbbLaqpaBNZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iFAOxyDXgWkn9xSyRPrlThpBJoIlQOTQgIWZc6DAo1k=;
	b=2w6vhtp4tPj6jcgIFc2UKzs2161l4PvDv0vPwQk+xry0hjc6QzIMkyTWP9kq1byQjV0J
	 weFN3q1Z90wd/4VEE8eEJV/oxzCAFVP42xEkObcBE2Aqh7dJRgNKGV/HI/+WV57ccz0Hb
	 Ox92tBIcnnexvaWMJttdG2bNlBaRAROmDX/3DYWzuLxx2ItIATKR2jaZeZpuJO9WZbzON
	 iCVqKighxqePWMDodaUjjXllNThdz5rD7ndBRoO2QMb9HLDXczIwPG4uv2o2rRdHt44pL
	 D6A8VQZFxeveyvLpBekNh8FdgH2AF0AIiPiHhMiimgIJvGyhRsJyJEJXK72cFccn3Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdmK8yBG;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA3E606A335
	for <fuse-devel@lists.linux.dev>; Wed, 30 Dec 2026 02:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA3E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdmK8yBG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so4519737a91.3
        for <fuse-devel@lists.linux.dev>; Tue, 29 Dec 2026 18:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798597312; x=1799202112; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iFAOxyDXgWkn9xSyRPrlThpBJoIlQOTQgIWZc6DAo1k=;
        b=VdmK8yBGt9kmbRTAfU6E8tfpYMA3peArM0xUu+JkRXKYaby+Bbq1pmo68dg+GBbwOh
         BkGlr/Fj5EAyl9rpc6B92gELOJR1+vTMh2FRwGSEQ98TS7rShMihvBbVIrA5dFlcPKUK
         RmGagOYgIAUWNuQr8Rv5sh3mOCgUeSPLcObFp3blhGrzk/G3NYetNi1nY3mykA3Vmeh5
         aPcG/N0inBuewaChgNSDUJPLB/UksL18IAtxtd97f1jwOaPG8Bf8qi/wdmIdn/jyoP7B
         RatJBuLBwGrtD1gHSjojV2rKbU92spgtuyV6gI5f/Hq4mVWolZIWw5HPlmDWi7btTJtK
         ENlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798597312; x=1799202112;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFAOxyDXgWkn9xSyRPrlThpBJoIlQOTQgIWZc6DAo1k=;
        b=dtfx+chDU2wenoiUa/nSYUtR0Yn01rIuFFuzWpn9tEdzvVcMjNk29FDRIue/raGtl9
         M9MepOeb9kvXfMPwGLrHmfzSliO4BphORvvoOZIA0groyxQfnfCue13IzXCkC57cfQaR
         Rme76yuZYtsZUYMKaKG8d1+kNoxSmqfR5kPnbOXG/Rm9BwC/mSUVi91XTx2GWVaooolT
         TcD0i0w/oJI4GGtcKBTp0oOJgNU8mx8Nw+71cwhjXuYl52eNCPZRJIdAp6V/EaDoqboM
         9lebR4P+grYoeoFbpWGVOefDbO+oTyCLIquqPRCBY/epXTC30v+Dm9QMT/1fRmzfBlW4
         ZrDg==
X-Forwarded-Encrypted: i=1; AL+hErG6b6iIp1wrm809tgnq9DaVprsAJyFIMvMlVGNSB407+Jx/o1kEe3mpPW0z4A+vl9Ikzo393PuPOUx3@lists.linux.dev
X-Gm-Message-State: AB4q+uEHokwER2uPVPbJS1JEUWXcclXDBIYQyyl/3GhUlVhnajMDE1MD
	Aq9RgBtJ4krUYs2vDubUQPzTIL3pQBnInU8lrLqWmKKp5lwgEiYAxBCt
X-Gm-Gg: AZFdTZezEbjLAcgX8OjJWPZs3h+gB4lTMF0oP/OL0ZRR+aiQy92C7bMfpA56GA0Ulnc
	tg3fXZFzCFF1qMVKVHveRENfH2MWmGgRMzqqJakeyG6nuz9FcgVX7cctdl6KqtWOSsFpEK9Rs52
	xZqODNfcrYP2iD6lQqYkBhDIqLv+81QHiPHaAe/nn4z6hqRaVULxomYOmaZ4NAr3GSvv34renzC
	Ueo8iTm/PVEbqRwh1y7RhQKAC66Fj+mKk979GA8M1YhYIyj4Vo5X1PuQljYcVtXrKUKqW8FnHyo
	hJE5z+Ycbuvx2N47jjn2xq0XOMYXnLeBs3AgKGl2PqRagFVujyfibwAnZQcPDzueAcr1tqaRfEc
	iqixV0n7eiP71Uo5YKHjHITIkeaYovb+0a7sYoiviaabOWEP/jyopMQei075JbwFGljPQTI2Yzm
	0oXNUdwPey9gk1bfhYKb8b/3h5efGqMuvQCr2a1yqBGY694a88dNJj//Ryavn5MIE1oOKp55rjS
	sHzNQiNa1kP63W9CPXDJKHjZMXwB76QrgUfBasrLBxk+q9B2L5um0xIjtM8+X8VvU6LEhrhza7M
	egL/JtZLf07pvZd3p3pazqgOHeK/kilW2omBM+82mbTEKxIGYC+/GeWy
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr19551555a91.30.1798597312513;
        Tue, 29 Dec 2026 18:21:52 -0800 (PST)
Received: from han ([114.202.204.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm52145822a91.8.2026.12.29.18.21.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:21:52 -0800 (PST)
From: Heesoo Han <crowndaisy76@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Joanne Koong <joannelkoong@gmail.com>,
	fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fuse: split large folios into per-page pipe buffers in fuse_ref_folio()
Date: Wed, 30 Dec 2026 11:21:47 +0900
Message-ID: <20261230022147.1259-1-crowndaisy76@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 394244b24fdd ("fuse: support copying large folios") converted
fuse_ref_page() into fuse_ref_folio() by placing &folio->page into a
single struct pipe_buffer with folio-relative offset and count.  Since
commit b46e09667411 ("fuse: enable large folios") enabled large folios
for FUSE mappings (when CONFIG_TRANSPARENT_HUGEPAGE=y), offset can be
>= PAGE_SIZE and count can exceed PAGE_SIZE when splicing FUSE_WRITE or
FUSE_NOTIFY_REPLY requests from /dev/fuse.

This violates the struct pipe_buffer single-page invariant (compare
splice_folio_into_pipe() in mm/filemap.c):

1. On CONFIG_HIGHMEM or CONFIG_DEBUG_KMAP_LOCAL_FORCE_MAP kernels, pipe
   buffer consumers that map buf->page with kmap_local_page() -
   including FUSE's own fuse_copy_do() during fuse_dev_splice_write()
   and drivers/char/virtio_console.c:pipe_to_sg() - map only a single
   page and access out of bounds beyond the kmap mapping.
2. On all architectures, referencing a multi-page folio in a single
   pipe_buffer slot packs up to folio_size(folio) bytes per slot,
   bypassing pipe->max_usage * PAGE_SIZE capacity limits and
   pipe-user-pages accounting (for example, splicing four 128 KiB
   FUSE_WRITE requests queues 524,608 bytes into a 256 KiB pipe).

Split [offset, offset + count) into per-page pipe_buffer entries using
folio_page(folio, page_idx) with offset < PAGE_SIZE and
offset + len <= PAGE_SIZE, checking pipe->max_usage against the total
subpage count and acquiring one checked folio reference per pipe buffer.

Fixes: 394244b24fdd ("fuse: support copying large folios")
Cc: stable@vger.kernel.org
Signed-off-by: Heesoo Han <crowndaisy76@gmail.com>
---
Testing:
- Base tree: torvalds/linux ec4bfec84a86.
- Compiled cleanly with W=1 on x86_64 (CONFIG_FUSE_FS=y,
  CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_KASAN=y, CONFIG_UBSAN=y,
  CONFIG_PROVE_LOCKING=y).
- scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
  (excluding UNKNOWN_COMMIT_ID on shallow clone).
- A/B test with a 512 KiB buffered write (FUSE_WRITEBACK_CACHE,
  max_write=128 KiB, CONFIG_TRANSPARENT_HUGEPAGE=y) spliced from
  /dev/fuse into a 256 KiB (64-buffer) pipe without draining between
  splices:
  - Unpatched ec4bfec84a86: 4 writes queued, FIONREAD=524608 > pipe
    capacity 262144 (each 128 KiB large folio occupied one pipe_buffer).
  - With this patch: bounded at FIONREAD=131152 <= 262144, all 4 writes
    (524,288 bytes) completed with 0 byte mismatches.
  (Test program available privately to maintainers upon request.)
- Ran tools/testing/selftests/filesystems/fuse/ raw /dev/fuse selftests
  (atomic_open_test, invalidate_reval_test, unlink_reval_test,
  revive_removed_dir_test, write_extend_eof_test,
  writeback_short_write_test, test_syncfs: 83/83 subtests passed;
  fusectl_test skipped due to absent libfuse3/fuse_mnt) in QEMU/KVM
  with CONFIG_TRANSPARENT_HUGEPAGE=y and zero KASAN/UBSAN/lockdep
  warnings.
- Not tested: dynamic crash reproduction on 32-bit CONFIG_HIGHMEM or
  CONFIG_DEBUG_KMAP_LOCAL_FORCE_MAP, and libfuse3-dependent selftests.

Disclosure (Documentation/process/generated-content.rst):
- Initial code audit of fs/fuse/, patch drafting, and test harness
  drafting were assisted by an LLM coding assistant (Antigravity/Gemini);
  all analysis, diffs, and test results were manually reviewed and
  verified by the author.

 fs/fuse/dev.c | 39 ++++++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index e6a9aab17..5c8169bc1 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1110,30 +1110,47 @@ static int fuse_copy_do(struct fuse_copy_state *cs, void **val, unsigned *size)
 static int fuse_ref_folio(struct fuse_copy_state *cs, struct folio *folio,
 			  unsigned offset, unsigned count)
 {
-	struct pipe_buffer *buf;
+	unsigned int page_idx = offset / PAGE_SIZE;
+	unsigned int page_off = offset % PAGE_SIZE;
+	unsigned int nr_pages = DIV_ROUND_UP(page_off + count, PAGE_SIZE);
+	unsigned int i;
 	int err;
 
-	if (cs->nr_segs >= cs->pipe->max_usage)
+	if (cs->nr_segs >= cs->pipe->max_usage ||
+	    nr_pages > cs->pipe->max_usage - cs->nr_segs)
 		return -EIO;
 
-	if (!folio_get_checked(folio))
-		return -EFAULT;
+	for (i = 0; i < nr_pages; i++) {
+		if (!folio_get_checked(folio)) {
+			while (i--)
+				folio_put(folio);
+			return -EFAULT;
+		}
+	}
 
 	err = unlock_request(cs->req);
 	if (err) {
-		folio_put(folio);
+		while (nr_pages--)
+			folio_put(folio);
 		return err;
 	}
 
 	fuse_copy_finish(cs);
 
-	buf = cs->pipebufs;
-	buf->page = &folio->page;
-	buf->offset = offset;
-	buf->len = count;
+	while (count) {
+		struct pipe_buffer *buf = cs->pipebufs;
+		unsigned int part = min_t(unsigned int, PAGE_SIZE - page_off,
+					  count);
+
+		buf->page = folio_page(folio, page_idx++);
+		buf->offset = page_off;
+		buf->len = part;
 
-	cs->pipebufs++;
-	cs->nr_segs++;
+		cs->pipebufs++;
+		cs->nr_segs++;
+		page_off = 0;
+		count -= part;
+	}
 	cs->len = 0;
 
 	return lock_request(cs->req);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

