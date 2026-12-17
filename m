Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550868;
	b=FmdHQtMyetnRBNp6XbV2iEk3DRRCHVpazsf+5vlHwh1VBA9hPCu6xKn+ulyRzueOaAIU
	 r9h3aq/ey+UCdkEv7CDx5MUSdX6s+oh9yiDWpIGfvY1jNaVTyynuyniB/neVTzmMBbNT6
	 cFY48ph0hTd92SaTmoWECchkltk/AND1Qu7xMtpwQFxxb6tCcS9WroctcoFrc8naxdeS9
	 qOGYY3vDOIFzaFTCDf/JY98T9u1FEV9UtRnz59/nmGORVff7/jXVafYtyn3vqABSzl0Z9
	 itLv+nBNA1yp499tkAVS6AP/aRyvSHf9Sn2WLNBwssObHZLXXsZuhliBHglzIXcDI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
	b=fmb30nxIVOijrIeX6z8dOu1xsN5sB1wGruzKAHWH1xWcKp0tqC+uk1BKEYl9kk87ZiUi
	 nn7inTlbxCq/VMULR6lvdtwY3LnO2KQ3h7EkSWcWAiXQXtnrT8yfuBzRV3pMinxL+fHmX
	 W1rO7BU0KsPmCWpsl+fn55fzr/mSIOz8N8fubpxAsrpcO+YXeQV84heeqnKp8b9aKWJMu
	 EQjM0+Qu+HDs/Ot/6qjbhELFv3qJWpT9vsqIVNBCE0XTXahmVKZWHp4t8wxB7OU0UcXUR
	 SOF8c8YM2xLO21TKVCBUOK8LsbMwuQQwxG5XXjwDSdMPN5xhbUzi40JeNOJUGmpIUXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Kia/Gl6w";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395F9606A336
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 23:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395F9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kia/Gl6w
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so1725151eec.1
        for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 15:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550867; x=1798155667; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
        b=Kia/Gl6wbarMwc2ssIYYBpDnr2IytgzopPyGErFQMsajbvX9YXhlEPPFoa23YU/yiu
         NiRIvH5OMf828A5o9YdAoUgrlP7igi9Oh7QGHLT0xyRDK+Ai/mNCWjBo+At4ZT+SWzzK
         6iZ0zGmYs92K1lj+n2TAZ3vv6VubwKf7+CBXpSjcXQPL72WJtucJVZ/f/qioN08Yq+sE
         BaNgCdL/mo5spcE65TAnfuU+j97DNk8Dlcsi/vTxs65/DK45hS9ZqEKC5kGp74zE97g+
         fXJMyyEJTXWLbwsavcBuVyMnX+pOfiGQh0RaDWa3uWWyW0P2Zfcvkg7edpRnz8b6ssi/
         OjgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550867; x=1798155667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B/hIsrXuxSmMLADB5TyPP0ERRKiO5O5FQZqGEgMMz38=;
        b=P8qA+s8GDXRTjL3Tdi6p07yWHAQd5rhbb7gT0RWWVW/hZQCyeXSsq4hWfn0l6K3Eqr
         3+Mx84JhgYtVZbRWby0ZsUo9EVDGC0ocJpQkR9b0QJ7H72UVl+yDz3ZHM4lijuCgpi8Z
         h4zJ3dzdqaDJHWzjWk9yyZhEVczQiLagf/NaE8U3l7PZKMj+Hk0y7u7wNlP0js8b+Inu
         zuYHcWe4Qv4iVRpTfoCqSSPgW6IdtxhNpfl9ZYoEJ8UP1kCoY4pTZEEXQwHp5f9oyuIr
         RyNfVuPJ3o2i/+26LpFl48aLmFU32OQPYLaBQvFyFW0uvBaV0R6pgjUaskjWiG8OTvno
         IVuA==
X-Gm-Message-State: AB4q+uGECaulXHIz9/0h+lVCM7fU31v2lfSIdJMU+pEO/jrnFVifPbzX
	lkweGLNprfaeLAxZyFQ352bo/nbLjI3FAZ4cEZoDCYa772AoAJnjeUxv
X-Gm-Gg: AZFdTZcKOHQWpzDauETsffy4lWIrn0sbnVH0y2flJG8QJXshr5qHjlny1s3xa5Fx4+o
	HCY9dVmEoUw8i4A9vXp25AkK44RnAMaYy+kWf5+sVlZOZETaKF4knwI6CUDVs13maL+MFHJkbtS
	l6x+/uQPb6g0EW1tV+pKpd52zcyPqzlwFlRUQ+ztwNQj6jbNEL1MwKPnpJsCLHp8mgf9izJGln+
	RZ50ARhUKulA0AVcH1MKk6KwzizEwMoPv0GwwdCDWrQAXNGQozgc4z/r6u2WJATQqT4oYX8KIH6
	tprnAq5qE8IpqsNQqgkEWWLRwHZwCLgHvtRXmQDDWkdqfZ7xBkekVZuOtTuIJ2ZLXczIbdtt3WL
	jMyPFIv4IZXR0/oltZWcgn3z8S2/ptwRDv1TxL/DHXvKxKnxjJXusBAXedswRLQGlaQVwEDsa7V
	kTh2InR7ww8h9iudqG60u+L1V62AvU57+UkCYUMa2p1vo62DbQRbzgFr6R/bhNxUKPjdjU3cdtQ
	OJflnhW0Ru0d+rmqsYNoatiT9I9QA/aYBKvDLWYAy7hv9bafXz9RdhuQ79Ut+CxBuwXP2eNAAik
	Cto0cBfxjZZ4f03rMlyXXBmhO5om631UbOXFDngiAbavE1NAMu6Krzao1FJi6pP+3IVtlVigVB3
	kaoKni22mkuDNnaSMEWNXfIpC0JTA
X-Received: by 2002:a05:7300:5408:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38a725b2c9fmr3837069eec.12.1797550867222;
        Thu, 17 Dec 2026 15:41:07 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.41.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:41:06 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 2/2] fuse-uring: keep active rings enabled after REGISTER errors
Date: Fri, 18 Dec 2026 07:40:49 +0800
Message-Id: <20261217234049.29580-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261217234049.29580-1-fanjingbo1@gmail.com>
References: <20261217234049.29580-1-fanjingbo1@gmail.com>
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

When fuse_uring_register() returns an error (such as -EINVAL, -EFAULT,
or -ENOMEM), fuse_uring_cmd() unconditionally clears fch->io_uring and
wakes fch->blocked_waitq without locking or checking ring->ready.

Clearing fch->io_uring on a fuse_uring_register() failure is only valid
during initial setup before ring->ready becomes true, so blocked
ordinary request allocations can fall back to /dev/fuse. Once
ring->ready is true, fiq->ops has already been switched to
&fuse_io_uring_ops and requests continue to be queued to the ring.
Since commit 1f59015e9581 ("fuse: Fix the condition to enable
over-io-uring"), which shipped in v7.3, a cleared fch->io_uring causes
all subsequent FUSE_IO_URING_CMD_COMMIT_AND_FETCH commands to fail with
-EOPNOTSUPP even when enable_uring remains enabled, leaving requests
stalled until the connection is aborted.

Checking ring->ready without synchronization also races with a
concurrent fuse_uring_do_register() finishing the final queue: fallback
can clear fch->io_uring and unblock classic /dev/fuse allocation while
the concurrent registration still switches fiq->ops and publishes
ring->ready = true, or vice versa.

Serialize startup fallback and ring activation under fch->lock so
whichever transition acquires the lock first prevents the other:
- In fuse_uring_cmd(), clear fch->io_uring with WRITE_ONCE() and wake
  fch->blocked_waitq only when fch->io_uring && !fuse_uring_ready(fch)
  under fch->lock.
- In fuse_uring_do_register(), reject registration with -EOPNOTSUPP if
  !fch->io_uring under fch->lock, and guard switching fiq->ops and
  publishing ring->ready with fch->connected && fch->io_uring &&
  !ring->ready under fch->lock.
- Pair WRITE_ONCE(fch->io_uring, 0) with READ_ONCE(fch->io_uring) in
  fuse_uring_cmd() and fuse_block_alloc().

A REGISTER that passed the admission check may still queue its entry
after fallback. Accepted registrations remain pending and cancelable
until IO_URING_F_CANCEL or channel abort (fuse_uring_abort()) drains
them.

Fixes: 3393ff964e0f ("fuse: block request allocation until io-uring init is complete")
Cc: stable@vger.kernel.org # needs adaptation for 6.18.y
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/fuse/dev.c        |  3 ++-
 fs/fuse/dev_uring.c  | 50 +++++++++++++++++++++++++++++---------------
 fs/fuse/fuse_dev_i.h |  2 ++
 3 files changed, 37 insertions(+), 18 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729..c8067c299 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -96,7 +96,8 @@ static bool fuse_block_alloc(struct fuse_chan *fch, bool for_background)
 		return true;
 
 	return (for_background && fch->blocked) ||
-	       (fch->io_uring && fch->connected && !fuse_uring_ready(fch));
+	       (READ_ONCE(fch->io_uring) && fch->connected &&
+		!fuse_uring_ready(fch));
 }
 
 static void fuse_drop_waiting(struct fuse_chan *fch)
diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index c3a0e9dc2..08f929048 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -1365,13 +1365,15 @@ static int fuse_uring_do_register(struct fuse_ring_ent *ent,
 	struct fuse_iqueue *fiq = &fch->iq;
 
 	spin_lock(&fch->lock);
-	/* abort teardown path is running or has run */
-	if (!fch->connected) {
+	/* abort teardown path is running or has run, or io-uring was disabled */
+	if (!fch->connected || !fch->io_uring) {
+		int err = !fch->connected ? -ECONNABORTED : -EOPNOTSUPP;
+
 		spin_unlock(&fch->lock);
 		if (atomic_dec_and_test(&ring->queue_refs))
 			wake_up_all(&ring->stop_waitq);
 		kfree(ent);
-		return -ECONNABORTED;
+		return err;
 	}
 	spin_unlock(&fch->lock);
 
@@ -1386,9 +1388,18 @@ static int fuse_uring_do_register(struct fuse_ring_ent *ent,
 		bool ready = is_ring_ready(ring, queue->qid);
 
 		if (ready) {
-			WRITE_ONCE(fiq->ops, &fuse_io_uring_ops);
-			smp_store_release(&ring->ready, true);
-			wake_up_all(&fch->blocked_waitq);
+			bool wake = false;
+
+			spin_lock(&fch->lock);
+			if (fch->connected && fch->io_uring && !ring->ready) {
+				WRITE_ONCE(fiq->ops, &fuse_io_uring_ops);
+				/* Pairs with smp_load_acquire() in fuse_uring_ready() */
+				smp_store_release(&ring->ready, true);
+				wake = true;
+			}
+			spin_unlock(&fch->lock);
+			if (wake)
+				wake_up_all(&fch->blocked_waitq);
 		}
 	}
 	return 0;
@@ -1679,15 +1690,12 @@ int fuse_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
 	if (!fch->connected)
 		return -ENOTCONN;
 
-	/* Once a connection has io-uring enabled on it, it can't be disabled */
-	if (!enable_uring && !fch->io_uring) {
-		pr_info_ratelimited("fuse-io-uring is disabled by module parameter\n");
-		return -EOPNOTSUPP;
-	}
-
-	if (!fch->io_uring) {
-		pr_info_ratelimited(
-			"fuse-io-uring not enabled on this connection\n");
+	/* Disabling enable_uring at runtime does not disable an enabled channel */
+	if (!READ_ONCE(fch->io_uring)) {
+		if (!enable_uring)
+			pr_info_ratelimited("fuse-io-uring is disabled by module parameter\n");
+		else
+			pr_info_ratelimited("fuse-io-uring not enabled on this connection\n");
 		return -EOPNOTSUPP;
 	}
 
@@ -1695,10 +1703,18 @@ int fuse_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
 	case FUSE_IO_URING_CMD_REGISTER:
 		err = fuse_uring_register(cmd, issue_flags, fch);
 		if (err) {
+			bool wake = false;
+
 			pr_info_once("FUSE_IO_URING_CMD_REGISTER failed err=%d\n",
 				     err);
-			fch->io_uring = 0;
-			wake_up_all(&fch->blocked_waitq);
+			spin_lock(&fch->lock);
+			if (fch->io_uring && !fuse_uring_ready(fch)) {
+				WRITE_ONCE(fch->io_uring, 0);
+				wake = true;
+			}
+			spin_unlock(&fch->lock);
+			if (wake)
+				wake_up_all(&fch->blocked_waitq);
 			return err;
 		}
 		break;
diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
index a8eba46a3..8eaf48f5c 100644
--- a/fs/fuse/fuse_dev_i.h
+++ b/fs/fuse/fuse_dev_i.h
@@ -194,8 +194,10 @@ struct fuse_chan {
 	/** Lock protecting:
 	    - devices
 	    - connected
+	    - io_uring (post-INIT fallback/activation)
 	    - ring
 	    - ring->queues[qid]
+	    - ring->ready
 	 */
 	spinlock_t lock;
 
-- 
2.53.0

