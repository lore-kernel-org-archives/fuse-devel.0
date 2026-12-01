Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122782;
	b=XnXi+zs6sL0/QwNzXM3rhkXjtfkp8tL1fPz7fA4L+dt8wA57sHEtY9anJ9HCRoUypFAn
	 dOv+Nzd5LyKMzxFV0N1tkbPQe6Uz9BwKZ3ziJz2sFM8EFIEkgsAn8AbXrJ+jAwNzZvMQp
	 BygbJEj0miAm6/pzZlZj51oUFNVlD1c0VkyK0pTNoe2lCFk7XtClGGT8OW9PFB6QI3J8L
	 mnOhZ68f3pJugSFjeYfOAs9+wlhrqsNSCuh3C5QURWQ8lQpluyCiT8Sn0vMjr9iZFYATx
	 W0sg+ZP4QaTS58Xrak/rw/cqb9BM0cjD511ar6b/gEGxLaR/l0MZvRWhu1INLZfX87Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122782;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=ZY7nsKyFQVIp49kpKGxWxV831YSfshYCBXzx2OAg65E=;
	b=2TYkWEzmHA438QTnXuhBQdnSN512ZBNn9a0RyoxJ0KjrjPbVevL37ViUOJXdDDbXn3Rb
	 A0Yb00jTdFWIWWa7t7V0kQ9CQbql5bGiCe6nvUfgrkC/TCv4CZ2OJVwyjWuNo9OlhEv3m
	 b34S6lskL/gUAn2AGZwGGDwwCe7u68gdzh1aI80O/qnvZ13HeguqbVKfoCnFFLnqqro8m
	 mq2i+E4Vs9/iUjaOC8MuIp/n+cKmeI/ggCu7BusGJCQeuqF0vcJfiIl6GZjwnkaSMfXSn
	 aMb95Q1whyH79rXbcwAIhKGkjkjjRCZ4fDVqMFYoPZ668ZxPvNDgNcrCdZJ5mNxHkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f7QJg7IY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4E7606A31A
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f7QJg7IY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796122782;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZY7nsKyFQVIp49kpKGxWxV831YSfshYCBXzx2OAg65E=;
	b=f7QJg7IYKoRJNYNmYbjOPDtB5oJ+PJNUZ+P9LkHUip3mbQzNxEqdyVmH1M7Ks/6XpeR5EE
	1NNL6xnPUh201QzlsyPYFo369wqWnS6IefID8OvdiKBZtK5HqE9frEnpF1kZkcUgx/R/D9
	xJg9aZgTDo+0Bb7gQBTVsB/qNwTt64U=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-648-PWXuM1SHP2mO3vyeKX1qoQ-1; Tue, 1 Dec 2026 10:59:00 +0000
X-MC-Unique: PWXuM1SHP2mO3vyeKX1qoQ-1
X-Mimecast-MFC-AGG-ID: PWXuM1SHP2mO3vyeKX1qoQ_1796122740
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4915ba023d4so7494655f8f.0
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 02:59:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122739; x=1796727539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZY7nsKyFQVIp49kpKGxWxV831YSfshYCBXzx2OAg65E=;
        b=g6uhj2qhHAXO13FP4YVO5qQVTxR9xiAgBl36K1xJMeAip0lhDvTOgMbqwd24NdJOj4
         B0KMhIiU3AuZTXYGezt8W4Juis6YEIKo0p6faFQIxLd6IcohL37wsZdZTcR1K/cwI1uG
         kUeOTkt4jYQBBogRljHxFA9D4YZHrwBgWorLpiKhvCodJu7mb9aDZRJs+VyNYmgou/Fy
         GnmoIR1XHa5b/Y9IXnLRVUSVFO4LQHzfiYJswYkpbfsyzYLsjEa268I6oj8raPgWItjq
         YTCS/PzMK7LWerLZllUIVf1u25COR9tKzthxMwdKJCJ8Ow/rcAgjVJxT7coZ0Z6MZiMV
         3z3g==
X-Gm-Message-State: APuU4Z+j2pYhnr9C8EpmZYKp4WcnuzMtyui8cWn1rZdtes8TCyLlLCg7
	2XCXMtxMovnV7uf3ezAxpR1xllF6Vg3Ue3PcFaCu0fOqYONyAXaIfcOhvZRMSL7uqUH8xndXwWm
	Zu2ArTP2YqH3fh5GwN2uXD2UKvnYHCwawXphZ3CH7ZQ0G7kxHhq9kbLMupTHm0e4m4UWl8EgN2C
	MNHrT+6++9MBjwi3pVtPtYGcRWpEO3kukVh46rQd9sTe3dTqk=
X-Gm-Gg: AZFdTZew2uwLAc+rr/2SOCFuI3xU7SBtt17vPnzqQPJLWXoqyEmGVyo8RrbKvRNRsKv
	owDHDhJ6CT7BaqeKYjyS0xcqurVg61Lt9LknifLJmgYrgT3aWOALoLuJEGnGXeUhePWE30oulVs
	6LB1+LlH7bhLoX4hXazF8G5gCsPrrJ4rhbIUgR7cE0tRNNv9dt5OuSSrppp93bfxq7tWcl4Uffz
	JEYLr3vs8Id8jPMTMGlk9pSrgTUtpxXenEIzAiaFhZxpuYxRqzN8DTHRKIPS+NqBxVtSlUhlnz7
	Z5DTE5YhSu70p7lNo4u6V/l1Tdtuos0BqWiHX8IwBO9JdtHgUA06IKvB2nbzFydALjYSzX3jTDD
	EeJ+YSqVbOghkRUAXxLY19sBHDieaKya9fCTCl9YFFzRqewIv6LGC6RQjOxzHd4vNwzYKHDUNhr
	zNL8yPTJv1QEFiudG4RIE5WjAGBE2uaQqNUt9XTcin
X-Received: by 2002:a05:6000:47d4:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4abb400ae31mr46544655f8f.38.1796122739575;
        Tue, 01 Dec 2026 02:58:59 -0800 (PST)
X-Received: by 2002:a05:6000:47d4:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4abb400ae31mr46544621f8f.38.1796122739074;
        Tue, 01 Dec 2026 02:58:59 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (193-226-214-34.pool.digikabel.hu. [193.226.214.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm72464829f8f.20.2026.12.01.02.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:58:58 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev
Cc: Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH v3 3/5] virtiofs: retry request submission from the worker on -ENOMEM
Date: Tue,  1 Dec 2026 11:58:51 +0100
Message-ID: <20261201105855.430993-3-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201105855.430993-1-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Eu0I6INYISWxQCWEfRu74M0tH2ZIkjjkydZki7vVb6w_1796122740
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

virtio_fs_send_req() enqueues with GFP_ATOMIC, because it may be called
with fc->chan->bg_lock held.  The sg arrays and, via
copy_args_to_argbuf(), the bounce buffer are allocated with those flags,
so under memory pressure a request can be failed with -ENOMEM even
though nothing is wrong with it.  The buffer is as large as the request
arguments, so this is not limited to tiny allocations:
FUSE_REMOVEMAPPING, for example, can ask for just over 4 KiB, an order-1
allocation out of the atomic reserves with no reclaim.

A virtqueue that is merely full is already handled gracefully: -ENOSPC
puts the request on fsvq->queued_reqs and virtio_fs_request_dispatch_work()
retries it with GFP_KERNEL under memalloc_nofs_save().  A failed atomic
allocation is just as transient, so treat it the same way instead of
ending the request.  Unlike -ENOSPC there is no completion to kick the
worker afterwards, so schedule it here.

virtqueue_add_sgs() can also report -ENOMEM, but only for a DMA mapping
failure, which the retry will not fix (failure to allocate the indirect
descriptor table falls back to direct descriptors and does not return
-ENOMEM).  Such a request is retried once and then ended with -ENOMEM by
the worker, so the two cases are not worth telling apart.

virtio_fs_enqueue_req() queues on -ENOSPC only after checking
fsvq->connected under fsvq->lock; do the same here and fail the request
with -ENOTCONN if the queue is gone.  req->argbuf has already been freed
and cleared on the error path, so the retry reallocates it.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Reviewed-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/virtio_fs.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 8bd63c6165d2..6ddb2f181a16 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1586,6 +1586,23 @@ static void virtio_fs_send_req(struct fuse_iqueue *fiq, struct fuse_req *req)
 			 */
 			return;
 		}
+		if (ret == -ENOMEM) {
+			/*
+			 * Only the GFP_ATOMIC allocation failed.  Hand the
+			 * request to the dispatch worker, which retries with
+			 * GFP_KERNEL, rather than failing it outright.
+			 */
+			spin_lock(&fsvq->lock);
+			if (fsvq->connected) {
+				list_add_tail(&req->list, &fsvq->queued_reqs);
+				inc_in_flight_req(fsvq);
+				schedule_work(&fsvq->dispatch_work);
+				spin_unlock(&fsvq->lock);
+				return;
+			}
+			spin_unlock(&fsvq->lock);
+			ret = -ENOTCONN;
+		}
 		req->out.h.error = ret;
 		pr_err("virtio-fs: virtio_fs_enqueue_req() failed %d\n", ret);
 
-- 
2.56.1

