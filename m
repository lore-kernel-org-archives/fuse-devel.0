Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190374;
	b=p3LsjMzbd2f7gdSd9RKEe78yXNa7e5Ni7u5XohnycAYOFOJ/jnkLZu3xK+MjyNK033rW
	 eHZrYb1JIaOrZBIquyV5SoGYjtnLdIfl18ZnSnZ8w1gJABXx8XDF2CKbPzJogu9tSjpeA
	 D0JfRXnNCbLK6ps9G4SaPEQ8gJqEWhaaJlQI++BT10+BlzeTextnuLkqD8pfFTbHATgO5
	 ik9GeAd87cjqTGSyA0ceMQVwDmUkYRwnzv5nnnUSxeKxNrrNlgzV0k/nZTOT2PQtq0gCH
	 FVE0C1mLIZ79ub2pDfW7Ee4pFrjyGucw4sjtlE78MjB6hjp51bM5yRUOdmbb3AMBsdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190374;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uivwkVKv3dqTprQbEC6WQECtINdb2GMQ7HSj6drdqDc=;
	b=U666ccCIYoqfz0qN/OhXmd/zk36EDkk9JD0557JT7b60XF0x/iXeHCcRQYccwNm1eMtV
	 K/XDs89q4KVq0EFiMxkky71DLiZ4raNzWtcptHDvpr4T3N6+54dAx0kJ1ZJDDWcHLfzBB
	 xH5NMollDvDKrPX2o1TQrtjoVjRk8H0SmSs8xS78LI9QHz0k4M6eBxTR0xN4MLhde+iQx
	 5BpGt+ImHrAPoSuAxEiL2gFiIjtSoMad8J3ymqaJv7Hl5NHTOUiQEahzXGQdyxrBBhUnw
	 jwqPTMzFOdqt3mQWDHIuOfBKUKcQOZOm0ntjCiz/BTapPQ8j/vQc4irdnvZn4lyn4lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=itwZaa1f;
	arc=none smtp.remote-ip=95.215.58.22
Received: from out-22.mta1.migadu.com (out-22.mta1.migadu.com [95.215.58.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B41606A320
	for <fuse-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B41606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=itwZaa1f
X-Envelope-To: fuse-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=vE4/n4TSNyjiXjQrRWb5qKYTanohw2QSXGeqouYW1h4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798190372; v=1; x=1798795172;
 b=itwZaa1finvEJ8Wd4/0l0/uXUxDstX/SrNu92LlXNRTMGpo0HWab00JM0YuGobgxfKtiKwYk
 gGWwHvZNPqwOe1uwp2Swsx1ABeODOI6jcDrnp2aWCzUe9VZKm/3dv6UbL5QIL+bKRsnen+ur2OG
 EReonijn6LvzltTBptjKLZ1w=
X-Envelope-To: fuse-devel@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5e43048c84375109;
	Fri, 25 Dec 2026 09:19:31 +0000
X-Mizu-Trace-ID: 5e43048c84375109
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
Subject: [PATCH 1/3] fuse: allocate unique request ids with an atomic counter
Date: Fri, 25 Dec 2026 17:19:10 +0800
Message-ID: <20261225091912.3691160-2-baokun.li@linux.dev>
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

fuse_get_unique() and fuse_get_unique_locked() increment fiq->reqctr,
a plain u64, under fiq->lock.  At high concurrency, contention on
this lock becomes the IOPS bottleneck.

The lock only makes the RMW atomic and guarantees nothing else, so
an atomic counter is sufficient.  Make reqctr an atomic64_t and
allocate ids with atomic64_fetch_add().

The counter now holds the next id to hand out instead of the last
one, so initialize it to FUSE_REQ_ID_STEP.  Also drop the now
redundant _locked variants.

Benchmark: 64 fio jobs, 1 KiB direct random reads at QD256 over a
single FUSE-over-io_uring mount on a 64C/256G VM:

             IOPS             P50 (ms)   P99 (ms)   fiq->lock%
  Before     3.77M            4.31       4.62       63.4%
  After      5.03M (+33.4%)   3.21       3.73       0.7%

Signed-off-by: Baokun Li <libaokun@linux.alibaba.com>
---
 fs/fuse/dev.c        | 36 ++++++++----------------------------
 fs/fuse/fuse_dev_i.h |  7 +++++--
 2 files changed, 13 insertions(+), 30 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index e6a9aab17b2d..c7f5f156c3fa 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -194,21 +194,9 @@ unsigned int fuse_len_args(unsigned int numargs, struct fuse_arg *args)
 }
 EXPORT_SYMBOL_GPL(fuse_len_args);
 
-static u64 fuse_get_unique_locked(struct fuse_iqueue *fiq)
-{
-	fiq->reqctr += FUSE_REQ_ID_STEP;
-	return fiq->reqctr;
-}
-
 u64 fuse_get_unique(struct fuse_iqueue *fiq)
 {
-	u64 ret;
-
-	spin_lock(&fiq->lock);
-	ret = fuse_get_unique_locked(fiq);
-	spin_unlock(&fiq->lock);
-
-	return ret;
+	return atomic64_fetch_add(FUSE_REQ_ID_STEP, &fiq->reqctr);
 }
 EXPORT_SYMBOL_GPL(fuse_get_unique);
 
@@ -273,18 +261,8 @@ void fuse_dev_queue_interrupt(struct fuse_iqueue *fiq, struct fuse_req *req)
 	}
 }
 
-static inline void fuse_request_assign_unique_locked(struct fuse_iqueue *fiq,
-						     struct fuse_req *req)
-{
-	if (req->in.h.opcode != FUSE_NOTIFY_REPLY)
-		req->in.h.unique = fuse_get_unique_locked(fiq);
-
-	/* tracepoint captures in.h.unique and in.h.len */
-	trace_fuse_request_send(req);
-}
-
-inline void fuse_request_assign_unique(struct fuse_iqueue *fiq,
-				       struct fuse_req *req)
+void fuse_request_assign_unique(struct fuse_iqueue *fiq,
+				struct fuse_req *req)
 {
 	if (req->in.h.opcode != FUSE_NOTIFY_REPLY)
 		req->in.h.unique = fuse_get_unique(fiq);
@@ -300,7 +278,7 @@ static void fuse_dev_queue_req(struct fuse_iqueue *fiq, struct fuse_req *req)
 
 	spin_lock(&fiq->lock);
 	if (fiq->connected) {
-		fuse_request_assign_unique_locked(fiq, req);
+		fuse_request_assign_unique(fiq, req);
 		list_add_tail(&req->list, &fiq->pending);
 		fuse_dev_wake_and_unlock(fiq, sync);
 	} else {
@@ -327,6 +305,8 @@ void fuse_iqueue_init(struct fuse_iqueue *fiq, const struct fuse_iqueue_ops *ops
 	fiq->connected = 1;
 	fiq->ops = ops;
 	fiq->priv = priv;
+	/* The first valid id is FUSE_REQ_ID_STEP */
+	atomic64_set(&fiq->reqctr, FUSE_REQ_ID_STEP);
 }
 EXPORT_SYMBOL_GPL(fuse_iqueue_init);
 
@@ -1340,7 +1320,7 @@ __releases(fiq->lock)
 	struct fuse_in_header ih = {
 		.opcode = FUSE_FORGET,
 		.nodeid = forget->forget_one.nodeid,
-		.unique = fuse_get_unique_locked(fiq),
+		.unique = fuse_get_unique(fiq),
 		.len = sizeof(ih) + sizeof(arg),
 	};
 
@@ -1369,7 +1349,7 @@ __releases(fiq->lock)
 	struct fuse_batch_forget_in arg = { .count = 0 };
 	struct fuse_in_header ih = {
 		.opcode = FUSE_BATCH_FORGET,
-		.unique = fuse_get_unique_locked(fiq),
+		.unique = fuse_get_unique(fiq),
 		.len = sizeof(ih) + sizeof(arg),
 	};
 
diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
index a8eba46a3e51..77b9d7f7994e 100644
--- a/fs/fuse/fuse_dev_i.h
+++ b/fs/fuse/fuse_dev_i.h
@@ -158,14 +158,17 @@ struct fuse_iqueue {
 	/** Connection established */
 	unsigned connected;
 
-	/** Lock protecting accesses to members of this structure */
+	/**
+	 * Lock protecting accesses to members of this structure,
+	 * except @reqctr, which is accessed atomically
+	 */
 	spinlock_t lock;
 
 	/** Readers of the connection are waiting on this */
 	wait_queue_head_t waitq;
 
 	/** The next unique request id */
-	u64 reqctr;
+	atomic64_t reqctr;
 
 	/** The list of pending requests */
 	struct list_head pending;
-- 
2.43.7

