Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597608;
	b=BKE0B5cG2HNmewXMd5SvEGZkY6oEsVj+WBbzjOjSx7X/p2NFCKoD3xPLwyghbNWNKqQv
	 BMD6yddzTmYqeGEq3EewF4F+C9AGy1AHn1V79j9qt3WpxTjfvYVcpCVnH+LQStHRj9tKF
	 9EyziRwZXMq/BsGrhKWfRfVA/kjwmI1wF2wx0EE64sFGZ3xZ227r74vU60OU14PNDn4uX
	 XV8AAq1gIyoBLjgmEMM5fOhVA96SZUFGpwzG1iRuNjNUR08094fARK+poETjikx929llF
	 cS3asJb40ArA1YoXiqB0yxYniPbkkNcd3s7IFGfv+e2+IACEzyNFzJU56vGeJmbdIZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597608;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=6VqrJf1lGpyOlFk5nBh++yw/+r2lRAr/pUq45s0Wk2Y=;
	b=D1NW7kqoUJB8kMPle5IrUp/Pya7FmQV54QAkwsH6fIIQZRqnTmg+W3wHIQ8bxi9AaS5c
	 zYRGHcWeBzZPVHQHltwAadLCESlm6tRMvGc9kg06k41ZWzTsW02hbTLiUHYTVHqX9qgpI
	 QQg9W//nSCS4xO4wkLMPdlGW/FecGKqZIxwmQDgVYrNs9vrfc7Otk/WjfxhdEd4wr0dHN
	 YvznkYxPd+IPPfV+2PAsjbUZjAwfcNn1QPBSkgttcDz5WrzfrGVYsnZ36b+RctWfk6Nhp
	 BOuVvckz+PxwuSXWbSXuMHQc7hxCm6GPHelfZD+krGMgB3Q5O/B6JcwhCzZwjLG10GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iI1q+OJm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFA1606A6A6
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFA1606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iI1q+OJm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6VqrJf1lGpyOlFk5nBh++yw/+r2lRAr/pUq45s0Wk2Y=;
	b=iI1q+OJm+Np8P+bbS7m0QvZ3ruSz25PI0IXMJYA4hbefZYnl2Xm2Ny/hl9sMoje/jYKHrg
	3Xzz6GAHgoJ24oEzNIKscUjzbEl2HyNbwbGTBng86hluH8rpU3ys4MNTZGC9MjQJES2dTo
	FtC0tWOzGK6TJ4EHrQVfm9gWVcJ/uXc=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-561--HP96qXhNs2Vs5IoHWgqwA-1; Fri, 18 Dec 2026 12:40:03 +0000
X-MC-Unique: -HP96qXhNs2Vs5IoHWgqwA-1
X-Mimecast-MFC-AGG-ID: -HP96qXhNs2Vs5IoHWgqwA_1797597602
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4ebfadfc453so1014247f8f.3
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:40:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597602; x=1798202402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6VqrJf1lGpyOlFk5nBh++yw/+r2lRAr/pUq45s0Wk2Y=;
        b=F1xBhQ6ux2ktAcItQlQ4uefytXTABG6yQ2uOn3gD/0mxYzpG03EAZ/wKA6JFkXM1Ty
         y8M9GhBI4IX8elDtkJIxzsEKCLvnCwgLJthqDtslSvRnLkLR6iAQr2d/4+9fjcx91WOD
         voLu0lcUSg3l6mUDXxz3M15DQMyPcEJ7gw6oX9OEnZmEqy8soBucr8D+WMKT3FLs++dV
         5basLEewtwcfyDG+0oY1Smd5pL2Fhb2y/5X2xtBmN8A7q3k6k0Kje/rF0qfO3tgPHsr+
         NKjYmF0YArZL9B8SNBt++laA2QIYLxbUXBdBRaxhaXOba0fy/Z3HxjWXtyvVo3wW0tAa
         tEhA==
X-Gm-Message-State: AB4q+uHgy0H6OyRJUldO/8k9q22RsJK60V3a9v+VUgH7WsG755YfgAeg
	9gArQIP0Q+SkSoo78QccEsac0vux9/+5oytxT35jhMGOJvhFq5IMiG74fwlg/DOHUfL+pNapOsh
	i1zh3sdr/vGWv++KOjtSOdzvuSgdPlQAig0ISp7Q7mmy1uIzjcGf5twuZ4kcEZxt2EoRVMmfyPs
	p6gYkKdqgLmy7yMVrC2Xyqo0dXyoVnrSItyDYUzh/ZhYxSPd4=
X-Gm-Gg: AZFdTZcRcKTuvbZ03HDPlJH1/m/aJdnBOWmYNF+82OQYiPV8XYt5odqbYBxLvz+Nw36
	Y07KQjaBq5OI+nlSyoAMijFKnLMYP89o41+rWQG6lvByMRfHBnJKt4aCFPTpyZyJZ7PH9nTiuAw
	PuLY6B7tFGvtLI/NG0tB5nOG79aDc1deezHmNt+iiPYfarty2cKLSHDjlLXkjYF4+/GWD8zSBm4
	sdZXon+g6au8YKyshBUAMRdIXj9nqQXOCvtSRSqNZYZ0pFUqoAlqxSUDPIWUaRoqWfcgbmP94Wj
	zyyU2m7HJsndthDc8VKBKmfM5REWIBDihrDD45Vqeu4kq1lpyPRLiXJ0B3RFfahuAdhRoUe/tqj
	SGSz0eHCMCG0APaz9U2mhKJ1Mo5WAEx15bdbIKcf9eS+TgrKF5l/WrUXTT9sGsWYQ6Ddw21BvC0
	UcX8DohWEpq3T142FKLKZbjJydkUZ2v9cf+c3BJXexRomI9A==
X-Received: by 2002:a05:6000:220f:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4ec1f76f553mr11001981f8f.50.1797597602135;
        Fri, 18 Dec 2026 04:40:02 -0800 (PST)
X-Received: by 2002:a05:6000:220f:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4ec1f76f553mr11001856f8f.50.1797597601259;
        Fri, 18 Dec 2026 04:40:01 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (84-236-2-109.pool.digikabel.hu. [84.236.2.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9169217f8f.1.2026.12.18.04.40.00
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:40:00 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Subject: [PATCH 5/8] selftests/fuse: test short FUSE_WRITE replies on the writeback path
Date: Fri, 18 Dec 2026 13:39:52 +0100
Message-ID: <20261218123956.502621-5-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218123956.502621-1-mszeredi@redhat.com>
References: <20261218123956.502621-1-mszeredi@redhat.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GYqNbaMZ7Juz7wZq-zAZRHVd4pwbRiETMAxA8VHace8_1797597602
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

A server may answer a FUSE_WRITE with error 0 and a fuse_write_out.size
smaller than the fuse_write_in.size it was asked for.  On the page-cache
write path fuse_perform_write() turns that into -EIO, so write(2) fails.
On the writeback path there is no caller left to return a partial
count to: the write(2) that dirtied the folios has already returned
success and nothing resends the tail, so the only way to tell the
application is an error on the mapping, which fsync(2) then reports.

Add a regression test for that case.  It is a self-contained raw
/dev/fuse server (no libfuse dependency) that negotiates
FUSE_WRITEBACK_CACHE and manipulates only the first request carrying
FUSE_WRITE_CACHE, leaving writethrough writes and any later writeback
request untouched.  The server stores only the number of bytes it claims
to have written, so the backing data really is incomplete and the test
asserts the loss rather than trusting the reply.  Six cases:

  - short_write: out.size == in.size / 2 for a single-folio request;
  - zero_write: out.size == 0, the whole request dropped;
  - short_write_multi_folio: as short_write, over a 64KiB request;
  - overlong_write: out.size == in.size + 1, which is never valid;
  - error_write: an -EIO reply, the path that already worked;
  - full_write: a full reply must still succeed and persist the data.

The first four fail without the fix, with fsync(2) returning 0.  The two
controls pass either way; full_write also asserts that a writeback write
was seen at all, so the test fails loudly instead of passing vacuously
should the write ever stop going out from writeback.

Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 .../selftests/filesystems/fuse/.gitignore     |   1 +
 .../selftests/filesystems/fuse/Makefile       |   2 +
 .../fuse/writeback_short_write_test.c         | 443 ++++++++++++++++++
 3 files changed, 446 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c

diff --git a/tools/testing/selftests/filesystems/fuse/.gitignore b/tools/testing/selftests/filesystems/fuse/.gitignore
index cd5492659ffc..5cce30e663c8 100644
--- a/tools/testing/selftests/filesystems/fuse/.gitignore
+++ b/tools/testing/selftests/filesystems/fuse/.gitignore
@@ -3,6 +3,7 @@ fuse_mnt
 fusectl_test
 test_syncfs
 write_extend_eof_test
+writeback_short_write_test
 fuse_acl_cache_test
 fuse_symlink_cache_test
 fuse_readdir_cache_test
diff --git a/tools/testing/selftests/filesystems/fuse/Makefile b/tools/testing/selftests/filesystems/fuse/Makefile
index 2e77b19d6d06..eb9957f7d038 100644
--- a/tools/testing/selftests/filesystems/fuse/Makefile
+++ b/tools/testing/selftests/filesystems/fuse/Makefile
@@ -4,6 +4,7 @@ CFLAGS += -Wall -O2 -g $(KHDR_INCLUDES)
 
 TEST_GEN_PROGS := fusectl_test test_syncfs
 TEST_GEN_PROGS += write_extend_eof_test
+TEST_GEN_PROGS += writeback_short_write_test
 TEST_GEN_PROGS += fuse_acl_cache_test
 TEST_GEN_PROGS += fuse_symlink_cache_test
 TEST_GEN_PROGS += fuse_readdir_cache_test
@@ -13,6 +14,7 @@ TEST_GEN_FILES := fuse_mnt
 include ../../lib.mk
 
 $(OUTPUT)/write_extend_eof_test: LDLIBS += -lpthread
+$(OUTPUT)/writeback_short_write_test: LDLIBS += -lpthread
 
 VAR_CFLAGS := $(shell pkg-config fuse3 --cflags 2>/dev/null)
 ifeq ($(VAR_CFLAGS),)
diff --git a/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c b/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
new file mode 100644
index 000000000000..14f163f954b4
--- /dev/null
+++ b/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
@@ -0,0 +1,443 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Regression test for short FUSE_WRITE replies on the writeback path.
+ *
+ * A server may answer a FUSE_WRITE with error 0 and a fuse_write_out.size
+ * smaller than the requested fuse_write_in.size.  On the page-cache write
+ * path fuse_perform_write() turns that into -EIO, so write(2) fails.  On the
+ * writeback path there is no caller left to return a partial count to: the
+ * write(2) that dirtied the folios has already returned success, so a short
+ * count there means the tail of the request was dropped and nothing will ever
+ * resend it.  The only way to tell the application is an error on the mapping,
+ * which fsync(2) then reports.
+ *
+ * fuse_writepage_end() used to look only at the reply's error field and ignore
+ * out.size, so the dropped tail was silently lost: write(2), fsync(2) and
+ * close(2) all succeeded while the bytes never reached the server.
+ *
+ * This is a raw /dev/fuse server (no libfuse) that negotiates
+ * FUSE_WRITEBACK_CACHE and can be told to answer the first writeback write
+ * with a short, zero, overlong or failing reply.  It only stores the number of
+ * bytes it claims to have written, so the backing data really is incomplete.
+ *
+ * Needs privileges to mount fuse: either real root, or a user namespace with
+ * a mount namespace, e.g. "unshare -rUm ./writeback_short_write_test".
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <pthread.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/mman.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/uio.h>
+#include <linux/fuse.h>
+
+#include "../../kselftest_harness.h"
+
+#define FUSE_ROOT_ID	1
+#define FILE_INO	2
+#define MAX_WRITE	(128 * 1024)
+#define BACKING_SIZE	(1024 * 1024)
+#define PATTERN		'X'
+
+/* How the server answers the first writeback (FUSE_WRITE_CACHE) write. */
+enum reply_mode {
+	REPLY_FULL,	/* out.size == in.size: everything stored */
+	REPLY_HALF,	/* out.size == in.size / 2 */
+	REPLY_ZERO,	/* out.size == 0 */
+	REPLY_OVER,	/* out.size == in.size + 1, which is never valid */
+	REPLY_ERROR,	/* error = -EIO, the already-working control */
+};
+
+/* Server state, shared with the responder thread. */
+struct server {
+	int fd;
+	enum reply_mode mode;
+	unsigned int wb_writes;		/* FUSE_WRITE_CACHE requests seen */
+	uint64_t dropped_off;		/* bytes the first writeback write */
+	uint64_t dropped_len;		/* claimed not to have stored */
+	uint64_t size;
+	unsigned char data[BACKING_SIZE];
+};
+
+static void reply(int fd, uint64_t unique, int error, void *data, size_t len)
+{
+	struct fuse_out_header oh = {
+		.len = sizeof(oh) + (data ? len : 0),
+		.error = error,
+		.unique = unique,
+	};
+	struct iovec iov[2] = { { &oh, sizeof(oh) }, { data, len } };
+
+	/* Errors here are teardown races (device closed on unmount); ignore. */
+	if (writev(fd, iov, data ? 2 : 1) < 0)
+		return;
+}
+
+static void fill_attr(struct fuse_attr *a, uint64_t ino, uint32_t mode,
+		      uint64_t size)
+{
+	memset(a, 0, sizeof(*a));
+	a->ino = ino;
+	a->mode = mode;
+	a->nlink = 1;
+	a->size = size;
+	a->blksize = sysconf(_SC_PAGESIZE);
+}
+
+/* Store the bytes the server claims to have written, and only those. */
+static void store(struct server *s, uint64_t off, const void *data,
+		  uint32_t len)
+{
+	if (off >= BACKING_SIZE)
+		return;
+	if (off + len > BACKING_SIZE)
+		len = BACKING_SIZE - off;
+	memcpy(s->data + off, data, len);
+	if (off + len > s->size)
+		s->size = off + len;
+}
+
+/*
+ * Answer one writeback write according to s->mode.  Returns the value to put
+ * in out.size, or -1 to fail the request instead.
+ */
+static int64_t short_count(struct server *s, uint32_t size)
+{
+	switch (s->mode) {
+	case REPLY_HALF:
+		return size / 2;
+	case REPLY_ZERO:
+		return 0;
+	case REPLY_OVER:
+		return (int64_t)size + 1;
+	case REPLY_ERROR:
+		return -1;
+	case REPLY_FULL:
+	default:
+		return size;
+	}
+}
+
+static void handle_write(struct server *s, struct fuse_in_header *ih)
+{
+	struct fuse_write_in *in = (void *)(ih + 1);
+	struct fuse_write_out out = {0};
+	uint64_t off = in->offset;
+	uint32_t size = in->size;
+	uint32_t stored;
+	int64_t count;
+
+	/*
+	 * Writethrough writes are always honoured in full; only the first
+	 * writeback write is manipulated, so a retry (if the kernel ever
+	 * grows one) would succeed.
+	 */
+	if (!(in->write_flags & FUSE_WRITE_CACHE) || s->wb_writes++) {
+		store(s, off, in + 1, size);
+		out.size = size;
+		reply(s->fd, ih->unique, 0, &out, sizeof(out));
+		return;
+	}
+
+	count = short_count(s, size);
+	if (count < 0) {
+		reply(s->fd, ih->unique, -EIO, NULL, 0);
+		return;
+	}
+
+	stored = count < (int64_t)size ? (uint32_t)count : size;
+	store(s, off, in + 1, stored);
+	s->dropped_off = off + stored;
+	s->dropped_len = size - stored;
+
+	out.size = count;
+	reply(s->fd, ih->unique, 0, &out, sizeof(out));
+}
+
+static void *server_thread(void *arg)
+{
+	struct server *s = arg;
+	static char buf[MAX_WRITE + 4096];
+
+	for (;;) {
+		ssize_t n = read(s->fd, buf, sizeof(buf));
+		struct fuse_in_header *ih = (void *)buf;
+
+		if (n < 0) {
+			if (errno == EINTR || errno == EAGAIN)
+				continue;
+			return NULL;	/* device closed on unmount */
+		}
+		if (n < (ssize_t)sizeof(*ih))
+			continue;
+
+		switch (ih->opcode) {
+		case FUSE_INIT: {
+			struct fuse_init_in *in = (void *)(ih + 1);
+			struct fuse_init_out out = {0};
+
+			out.major = FUSE_KERNEL_VERSION;
+			out.minor = FUSE_KERNEL_MINOR_VERSION;
+			out.max_readahead = in->max_readahead;
+			out.max_write = MAX_WRITE;
+			out.max_background = 16;
+			out.congestion_threshold = 12;
+			/* The configuration under test. */
+			out.flags = FUSE_WRITEBACK_CACHE | FUSE_BIG_WRITES |
+				    FUSE_MAX_PAGES;
+			out.max_pages = MAX_WRITE / sysconf(_SC_PAGESIZE);
+			reply(s->fd, ih->unique, 0, &out, sizeof(out));
+			break;
+		}
+		case FUSE_GETATTR: {
+			struct fuse_attr_out out = {0};
+			int root = ih->nodeid == FUSE_ROOT_ID;
+
+			out.attr_valid = 3600;
+			fill_attr(&out.attr, ih->nodeid,
+				  root ? (S_IFDIR | 0755) : (S_IFREG | 0644),
+				  root ? 0 : s->size);
+			reply(s->fd, ih->unique, 0, &out, sizeof(out));
+			break;
+		}
+		case FUSE_LOOKUP: {
+			struct fuse_entry_out out = {0};
+
+			/* Every name exists and is the one test file. */
+			out.nodeid = FILE_INO;
+			out.attr_valid = 3600;
+			out.entry_valid = 3600;
+			fill_attr(&out.attr, FILE_INO, S_IFREG | 0644, s->size);
+			reply(s->fd, ih->unique, 0, &out, sizeof(out));
+			break;
+		}
+		case FUSE_OPEN:
+		case FUSE_OPENDIR: {
+			struct fuse_open_out out = {0};
+
+			/* Plain cached I/O: no FOPEN_DIRECT_IO. */
+			reply(s->fd, ih->unique, 0, &out, sizeof(out));
+			break;
+		}
+		case FUSE_READ: {
+			struct fuse_read_in *in = (void *)(ih + 1);
+			uint64_t off = in->offset;
+			uint32_t size = in->size;
+
+			if (off >= BACKING_SIZE)
+				size = 0;
+			else if (off + size > BACKING_SIZE)
+				size = BACKING_SIZE - off;
+			reply(s->fd, ih->unique, 0, s->data + off, size);
+			break;
+		}
+		case FUSE_WRITE:
+			handle_write(s, ih);
+			break;
+		case FUSE_SETATTR: {
+			struct fuse_setattr_in *in = (void *)(ih + 1);
+			struct fuse_attr_out out = {0};
+
+			if ((in->valid & FATTR_SIZE) && in->size <= BACKING_SIZE) {
+				if (in->size > s->size)
+					memset(s->data + s->size, 0,
+					       in->size - s->size);
+				s->size = in->size;
+			}
+			out.attr_valid = 3600;
+			fill_attr(&out.attr, ih->nodeid, S_IFREG | 0644, s->size);
+			reply(s->fd, ih->unique, 0, &out, sizeof(out));
+			break;
+		}
+		case FUSE_FLUSH:
+		case FUSE_RELEASE:
+		case FUSE_RELEASEDIR:
+		case FUSE_FSYNC:
+		case FUSE_ACCESS:
+			reply(s->fd, ih->unique, 0, NULL, 0);
+			break;
+		case FUSE_FORGET:
+			break;
+		default:
+			reply(s->fd, ih->unique, -EOPNOTSUPP, NULL, 0);
+			break;
+		}
+	}
+}
+
+FIXTURE(fuse_wb)
+{
+	struct server *srv;
+	pthread_t thread;
+	char dir[64];
+	long page;
+	int fd;
+	int mounted;
+};
+
+FIXTURE_SETUP(fuse_wb)
+{
+	char opts[128];
+	pthread_t t;
+
+	if (geteuid() != 0)
+		SKIP(return, "need root or 'unshare -rUm' to mount fuse");
+
+	self->page = sysconf(_SC_PAGESIZE);
+	self->fd = -1;
+
+	self->srv = mmap(NULL, sizeof(*self->srv), PROT_READ | PROT_WRITE,
+			 MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(MAP_FAILED, self->srv);
+
+	self->srv->fd = open("/dev/fuse", O_RDWR);
+	ASSERT_GE(self->srv->fd, 0);
+
+	strcpy(self->dir, "/tmp/fuse_wbshort_XXXXXX");
+	ASSERT_NE(NULL, mkdtemp(self->dir));
+
+	snprintf(opts, sizeof(opts),
+		 "fd=%d,rootmode=40000,user_id=0,group_id=0",
+		 self->srv->fd);
+	ASSERT_EQ(0, mount("fuse", self->dir, "fuse", 0, opts));
+	self->mounted = 1;
+
+	ASSERT_EQ(0, pthread_create(&t, NULL, server_thread, self->srv));
+	self->thread = t;
+}
+
+FIXTURE_TEARDOWN(fuse_wb)
+{
+	if (self->fd >= 0)
+		close(self->fd);
+	if (self->mounted)
+		umount2(self->dir, MNT_DETACH);
+	if (self->srv && self->srv != MAP_FAILED) {
+		if (self->srv->fd > 0)
+			close(self->srv->fd);
+		munmap(self->srv, sizeof(*self->srv));
+	}
+	if (self->dir[0])
+		rmdir(self->dir);
+}
+
+/*
+ * Dirty @len bytes of the test file through the page cache.  In writeback
+ * mode write(2) only fills the page cache, so it must report success whatever
+ * the server is about to answer; the FUSE_WRITE goes out from writeback.
+ */
+static void dirty_file(struct __test_metadata *_metadata,
+		       FIXTURE_DATA(fuse_wb) * self, enum reply_mode mode,
+		       size_t len)
+{
+	char path[128];
+	char *buf;
+
+	self->srv->mode = mode;
+
+	snprintf(path, sizeof(path), "%s/file", self->dir);
+	self->fd = open(path, O_RDWR | O_CREAT | O_TRUNC, 0644);
+	ASSERT_GE(self->fd, 0);
+
+	buf = malloc(len);
+	ASSERT_NE(NULL, buf);
+	memset(buf, PATTERN, len);
+	ASSERT_EQ((ssize_t)len, write(self->fd, buf, len));
+	free(buf);
+}
+
+/* The bytes the server said it had not written must really be missing. */
+static void assert_tail_dropped(struct __test_metadata *_metadata,
+				FIXTURE_DATA(fuse_wb) * self)
+{
+	uint64_t i;
+
+	ASSERT_NE(0ULL, self->srv->dropped_len);
+	for (i = 0; i < self->srv->dropped_len; i++)
+		ASSERT_EQ(0, self->srv->data[self->srv->dropped_off + i]);
+}
+
+/* A short reply to a single-folio writeback write must fail fsync(). */
+TEST_F(fuse_wb, short_write)
+{
+	dirty_file(_metadata, self, REPLY_HALF, self->page);
+
+	ASSERT_EQ(-1, fsync(self->fd));
+	ASSERT_EQ(EIO, errno);
+
+	/* Guard against the write having gone out writethrough instead. */
+	ASSERT_NE(0u, self->srv->wb_writes);
+	assert_tail_dropped(_metadata, self);
+}
+
+/* The whole request dropped: out.size == 0. */
+TEST_F(fuse_wb, zero_write)
+{
+	dirty_file(_metadata, self, REPLY_ZERO, self->page);
+
+	ASSERT_EQ(-1, fsync(self->fd));
+	ASSERT_EQ(EIO, errno);
+
+	ASSERT_NE(0u, self->srv->wb_writes);
+	assert_tail_dropped(_metadata, self);
+}
+
+/* A multi-folio writeback request, as a passthrough server would see. */
+TEST_F(fuse_wb, short_write_multi_folio)
+{
+	dirty_file(_metadata, self, REPLY_HALF, 64 * 1024);
+
+	ASSERT_EQ(-1, fsync(self->fd));
+	ASSERT_EQ(EIO, errno);
+
+	ASSERT_NE(0u, self->srv->wb_writes);
+	assert_tail_dropped(_metadata, self);
+}
+
+/*
+ * out.size larger than in.size is never valid; the direct-I/O completion has
+ * rejected it since commit 8aab336b14c1 ("fuse: verify write return").
+ */
+TEST_F(fuse_wb, overlong_write)
+{
+	dirty_file(_metadata, self, REPLY_OVER, self->page);
+
+	ASSERT_EQ(-1, fsync(self->fd));
+	ASSERT_EQ(EIO, errno);
+
+	ASSERT_NE(0u, self->srv->wb_writes);
+}
+
+/* Control: an error reply has always been reported by fsync(). */
+TEST_F(fuse_wb, error_write)
+{
+	dirty_file(_metadata, self, REPLY_ERROR, self->page);
+
+	ASSERT_EQ(-1, fsync(self->fd));
+	ASSERT_EQ(EIO, errno);
+
+	ASSERT_NE(0u, self->srv->wb_writes);
+}
+
+/* Control: a full reply must still succeed, and the data must be there. */
+TEST_F(fuse_wb, full_write)
+{
+	long i;
+
+	dirty_file(_metadata, self, REPLY_FULL, self->page);
+
+	ASSERT_EQ(0, fsync(self->fd));
+
+	ASSERT_NE(0u, self->srv->wb_writes);
+	ASSERT_EQ(0ULL, self->srv->dropped_len);
+	for (i = 0; i < self->page; i++)
+		ASSERT_EQ(PATTERN, self->srv->data[i]);
+}
+
+TEST_HARNESS_MAIN
-- 
2.56.1

