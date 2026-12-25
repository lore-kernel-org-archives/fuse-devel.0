Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190385;
	b=ov351kbbew2JQtowyDxaEEppEtVFMu4mPzDlVQAR52HxXi74qO04SxJaGovQNGM12Ry/
	 mpTmUu3i6J7LhZqYbdXlDvNhyMlz4pIedOREzLuZuPBSGqItCCTQ8vKmlnmsK6bdM/acO
	 TqN0DM1RhXMSnX84n+F4XOJnEnwxVVlorXrxA9/kXhlt5KMy1NR9EMoR85L+jzpjYWZ9z
	 C/Exwu0jH8s8P4RD3nHyXMiWzxYxn9dx/RJE0C/QGj3Ja14ZHrscNH4CN+TKOwoQVB+Uz
	 GYe+7kJDGCXiqQhuvaNvzWbnocvvSXATET2BtF2Z3YlTZaxaCWF3f+YZ7gIIq3ZDFLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190385;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lb/E8MqyAI9O8W8TF+utyCAP47elLWzDZVQqtupGtVI=;
	b=H17AbzipZUgy8I1uy5yKy9yXsQ1JXyzS8YXAE9hM0i4ycoLAPBL+avpouhopglJnro0D
	 Zp8mynaiVLIrUNmbyQdQZJFfcqR5rQi2gYh5MmRqlooKBIeu3lN3ECkkTScrKHJZsgh6H
	 YOqq9w8LOwtVm1lteFBnAH3E5iyNgxV7k1i/K51TzJlcJMUKPx/e3/RknkLbmeXdavjEU
	 4vgSIFIKtlSWPupIa2orotyrdkddYklStDhRAxkEBrBP8xQ8Qb0/dNgVllSnCSIZmFbaH
	 mYmnKli4apxoIdymmrwg4hHzSs5UazoECurnfeWQbu0Tq+DNRwW9yfK+R1EpqognLmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ih9r49w3;
	arc=none smtp.remote-ip=95.215.58.25
Received: from out-25.mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811F4606A31F
	for <fuse-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ih9r49w3
X-Envelope-To: fuse-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ptYR/B4/k67/68Nqfrusnw37lephxP983/fVY0dMg5k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798190382; v=1; x=1798795182;
 b=Ih9r49w3mkh/f5h0ArNLNsxIbY+YnGQ4qywrKi028PNrkts1WaC8ELFXHh/ZcGmqHGzUAjDj
 cRneB4N3hy8cJyGd1lOp6Qum0+dBkrzI+xt9Iy5G6bOHa5zmjKdPPLJmMXDs+xXHpNkSiGA1JuZ
 GLqKKEm8mLIZtisiV9mqv9lw=
X-Envelope-To: fuse-devel@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b02c3832745536e5;
	Fri, 25 Dec 2026 09:19:42 +0000
X-Mizu-Trace-ID: b02c3832745536e5
X-Migadu-Flow: FLOW_OUT
From: Baokun Li <baokun.li@linux.dev>
To: fuse-devel@lists.linux.dev
Cc: miklos@szeredi.hu,
	bernd@bsbernd.com,
	joannelkoong@gmail.com,
	amir73il@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baokun Li <libaokun@linux.alibaba.com>
Subject: [PATCH 2/3] fuse: allocate unique request ids from per-CPU batched ranges
Date: Fri, 25 Dec 2026 17:19:11 +0800
Message-ID: <20261225091912.3691160-3-baokun.li@linux.dev>
X-Mailer: git-send-email 2.55.0.427.g3ec1f9b5025c.dirty
In-Reply-To: <20261225091912.3691160-1-baokun.li@linux.dev>
References: <20261225091912.3691160-1-baokun.li@linux.dev>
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

From: Baokun Li <libaokun@linux.alibaba.com>

fuse_get_unique() atomically increments the shared fiq->reqctr on
every submission, causing cacheline contention under high concurrency.

Static per-CPU partitioning would avoid contention, but shrinks the
2^62 wrap window (~14 years at 10M IOPS for a 1/1024 slice).  Instead,
keep fiq->reqctr as a shared pool.

When a CPU runs out of ids, it reserves a disjoint range of 65536 ids
with one atomic64_fetch_add() and hands them out locally.  This cuts
global counter updates by 65536x while keeping ids unique, even, and
non-zero within the 2^62 id window; wrap-around is not handled.

Per-CPU ranges are allocated via alloc_percpu() and start empty, so
idle CPUs do not hoard ids.  On allocation failure, the connection
logs a warning and falls back to the shared counter.

Benchmark: 64 fio jobs, 1 KiB direct random reads at QD256 over a
single FUSE-over-io_uring mount on a 64C/256G VM:

             IOPS             P50 (ms)   P99 (ms)
  Before     5.03M            3.21       3.73
  After      5.91M (+17.5%)   2.73       3.18

Signed-off-by: Baokun Li <libaokun@linux.alibaba.com>
---
 fs/fuse/dev.c        | 37 ++++++++++++++++++++++++++++++++++++-
 fs/fuse/fuse_dev_i.h | 14 ++++++++++++--
 2 files changed, 48 insertions(+), 3 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index c7f5f156c3fa..a1e51b0e1306 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -194,9 +194,40 @@ unsigned int fuse_len_args(unsigned int numargs, struct fuse_arg *args)
 }
 EXPORT_SYMBOL_GPL(fuse_len_args);
 
+/* Counter span of a per-CPU range: 2^16 ids, FUSE_REQ_ID_STEP apart */
+#define FUSE_UNIQUE_RANGE (FUSE_REQ_ID_STEP * BIT(16))
+
+static void fuse_refill_unique_cache(struct fuse_iqueue *fiq,
+				     struct fuse_unique_cache *cache)
+{
+	cache->next = atomic64_fetch_add(FUSE_UNIQUE_RANGE, &fiq->reqctr);
+	cache->end = cache->next + FUSE_UNIQUE_RANGE;
+}
+
+/*
+ * Return the next unique id from this CPU's cached range, which is
+ * refilled on demand from the global pool as CPUs need ids.
+ *
+ * Task context only, so preempt_disable() keeps it CPU-private.
+ */
 u64 fuse_get_unique(struct fuse_iqueue *fiq)
 {
-	return atomic64_fetch_add(FUSE_REQ_ID_STEP, &fiq->reqctr);
+	struct fuse_unique_cache *cache;
+	u64 unique;
+
+	/* alloc_percpu() failed at init, use the shared counter directly */
+	if (!fiq->ucache)
+		return atomic64_fetch_add(FUSE_REQ_ID_STEP, &fiq->reqctr);
+
+	preempt_disable();
+	cache = this_cpu_ptr(fiq->ucache);
+	if (cache->next >= cache->end)
+		fuse_refill_unique_cache(fiq, cache);
+	unique = cache->next;
+	cache->next += FUSE_REQ_ID_STEP;
+	preempt_enable();
+
+	return unique;
 }
 EXPORT_SYMBOL_GPL(fuse_get_unique);
 
@@ -307,6 +338,9 @@ void fuse_iqueue_init(struct fuse_iqueue *fiq, const struct fuse_iqueue_ops *ops
 	fiq->priv = priv;
 	/* The first valid id is FUSE_REQ_ID_STEP */
 	atomic64_set(&fiq->reqctr, FUSE_REQ_ID_STEP);
+	fiq->ucache = alloc_percpu(struct fuse_unique_cache);
+	if (!fiq->ucache)
+		pr_warn("fuse: percpu id cache alloc failed, using shared counter\n");
 }
 EXPORT_SYMBOL_GPL(fuse_iqueue_init);
 
@@ -324,6 +358,7 @@ void fuse_chan_release(struct fuse_chan *fch)
 void fuse_chan_free(struct fuse_chan *fch)
 {
 	WARN_ON(!list_empty(&fch->devices));
+	free_percpu(fch->iq.ucache);
 	kfree(fch->pq_prealloc);
 	kfree(fch);
 }
diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
index 77b9d7f7994e..b77ad3d09630 100644
--- a/fs/fuse/fuse_dev_i.h
+++ b/fs/fuse/fuse_dev_i.h
@@ -12,6 +12,7 @@
 #include <linux/wait.h>
 #include <linux/workqueue.h>
 #include <linux/fs.h>
+#include <linux/percpu.h>
 
 /* Ordinary requests have even IDs, while interrupts IDs are odd */
 #define FUSE_INT_REQ_BIT (1ULL << 0)
@@ -154,22 +155,31 @@ struct fuse_iqueue_ops {
 	void (*release)(struct fuse_iqueue *fiq);
 };
 
+/** A per-CPU range of unique request ids: [next, end) */
+struct fuse_unique_cache {
+	u64 next;
+	u64 end;
+};
+
 struct fuse_iqueue {
 	/** Connection established */
 	unsigned connected;
 
 	/**
 	 * Lock protecting accesses to members of this structure,
-	 * except @reqctr, which is accessed atomically
+	 * except @reqctr and @ucache, which are lockless
 	 */
 	spinlock_t lock;
 
 	/** Readers of the connection are waiting on this */
 	wait_queue_head_t waitq;
 
-	/** The next unique request id */
+	/* Pool of unique request ids, allocated singly or in ranges. */
 	atomic64_t reqctr;
 
+	/* Per-CPU caches of unique request id ranges */
+	struct fuse_unique_cache __percpu *ucache;
+
 	/** The list of pending requests */
 	struct list_head pending;
 
-- 
2.43.7

