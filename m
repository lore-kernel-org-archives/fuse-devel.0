Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049460;
	b=fkhrK27CU5raKRCnbBZAaOyuMZ2Ia56J3Z952P8Bbp2YAknyh0PRsVFzDetPlY2z4OiV
	 XCa85XIefy2mryDEO7jFFRGUbMPFI+cT3pBmVZDCf+A8yvEiGc/P9UAXqN1Xxo0Lw106F
	 xEDTd7TogWVT3k75cbcMfF4rdcjUqVj2JiOpfofytZ+AfbORDBAIVaCqPqKjvwX0RJ9Ra
	 hP7fD9zunUIJrCXYha03hUdyI1HC9+VMYY0xT7UPutAGxOa2L0nqoGMTNGOFAM6CM7jGY
	 ibo6k0nx6VA4GOCnQmcoq5VoouNqbuEv9mKtDinh/Z3s3c4eLxg7m1kk51Gjf2wXPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049460;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=ZY7nsKyFQVIp49kpKGxWxV831YSfshYCBXzx2OAg65E=;
	b=B8nI6wZ181Vy6MVYRFjMYaBAnPmGiuIH5jfDNPGDNiEdPZHyJOawnVicvV6YaOwzPTcQ
	 67DanaR0gKZwPLs5kCPPJr3MWE44QWttsS2WaHp6xlKywG/ZLb4csiw5yzMSx3S2f2pDY
	 INAL7HS8XPX45b+n2HYeKGlU1FreXKV/oG8dKhctkuYBweuXC6zD7iG6U+L7kSQRRIXd5
	 aqbadl4PCg2rk89xPM5DmsuE6jlRw3tdCym9MJXOZ/XQBSYHIoL6MT2kuuENnzwwH2INz
	 1ecTFi09PJ6P5Fw53K/ZPAVTmafaig9V4RRQDeO20ckKvqZcJxQIRXCuIsBCSaQiGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I3M62e3A;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D0C606A687
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D0C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I3M62e3A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796049458;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZY7nsKyFQVIp49kpKGxWxV831YSfshYCBXzx2OAg65E=;
	b=I3M62e3AJVYe8aFj/xSD1Et3kGo9Xq3f3lpdOFdk8UugtbF8F6bArBbzks1gO6jzdVzwdh
	VahNql+YRTUuBUQ5oHScYy4IT5BT/ybjV+yZbGzHsiLIn/44f74ZjTqV+WOOnZEOpbl6Nt
	C2VtgX7eiZw8NUbpYRZlAQrj/qW0LPA=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-640-2fPXEyvOMyqjnHUy6mmAKg-1; Mon, 30 Nov 2026 14:37:34 +0000
X-MC-Unique: 2fPXEyvOMyqjnHUy6mmAKg-1
X-Mimecast-MFC-AGG-ID: 2fPXEyvOMyqjnHUy6mmAKg_1796049453
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4903fc8537aso7118250f8f.0
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 06:37:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049453; x=1796654253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZY7nsKyFQVIp49kpKGxWxV831YSfshYCBXzx2OAg65E=;
        b=Chhm+P5Rv0YCVU6/O4lyN2QiscaeTlIAbtMEzHS0/tgTV1sgjCArKYZgDVdyNs9pJi
         +FPYTbKAkTfqUHrG2FjqK11/19FADOriIamj22CYdVaeSlVARpKcqlZJnDWakwycuPSI
         d1SURrbxpY4GVusm8ikv0Od+NDwtPStChApSynC4Q3jjc+b/A4Wq5543CSc1zjZo5qqp
         fR1SAEM1lojMQifKlOgiOhl1OHtpKyo7sj8nU53Q7MMR8Gl5luLqpEt9amcdWjjDFQDm
         KJG4WfpAJvXbtGarV4RZpLyt9gqBNInJJIlv/e6+XZx7Og+Og37TjMAizo3XkGXau+sy
         mimg==
X-Gm-Message-State: APuU4Z8etDgOutuAprZ6gavb1/IxE0r4EY2HZkqW6dA0j7VwNjWzeJ83
	HVpi3riNmLUKBmF9lLLZGylkTV/BRmxQMVAC9Q27QR1fy+0uFJDEr4JlN14462Xd0kgerWU84GE
	32iBvf39IPN7OY5FGpDaknQpGV54JhW/J7W23Y8bSGmwpa+wP1ac1lzcJ77ipTUa0FgX/2AqZ0M
	HQ9mgQB/HDPANBvUl+gagenj+PXEBs9vcFHIVJDwuH/7KeyFA=
X-Gm-Gg: AZFdTZdH/2WrWanbM4P3zFGVt4jrIN8U+4afEO0jDNKTkxTeqU890cSFKhiCCFBAnyN
	YMUctEik2+3IhtK3WyG09eYboiNfVT+AhALrMYGJbbKI2vaYWA67JFEvhKu/lWWu5/LXrYrXGdm
	ogJ2+x4CnXSVTQoqfUvMLeKyoMqxlnpt+PH31T8E6ggspLhlwOQn1gL1utXGfPZNdHG7PTVBi/j
	YjGfnOuFzOtC7EG+Me57OKuhqlJ2OJ9sg1YzlbkEzFJAomA4g7ZfIeK5u+sql2oXwrvaw8UKjZZ
	cMP8SbHjJ1j3Pw8v2HMe4iRiHYIcqqxWA3NIR9S7U3N7OceNFj9v8QYitWtk82Q92mZm6soBUAI
	6Ib5rAj4GuyQ8t26lv22Z5g53vzMcNYLQ/DE4of2vpkwKg8oqd8yInJxJ0K1E1BTMrDH9un5vB6
	nrBMicjGXCgGvUNLcW/pO4WTISPxIbr0fkEnXdjqpN
X-Received: by 2002:a05:6000:2883:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4abab02c469mr63981864f8f.2.1796049453033;
        Mon, 30 Nov 2026 06:37:33 -0800 (PST)
X-Received: by 2002:a05:6000:2883:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4abab02c469mr63981806f8f.2.1796049452476;
        Mon, 30 Nov 2026 06:37:32 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (193-226-214-34.pool.digikabel.hu. [193.226.214.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm62452044f8f.36.2026.11.30.06.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:37:32 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev
Cc: Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH v2 3/4] virtiofs: retry request submission from the worker on -ENOMEM
Date: Mon, 30 Nov 2026 15:37:19 +0100
Message-ID: <20261130143728.326871-3-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130143728.326871-1-mszeredi@redhat.com>
References: <20261130143728.326871-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: JNQZcNpxrMsF6uB2Q7bzj-aAH5bvnZOPLfg7z6b9v64_1796049453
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

