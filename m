Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049459;
	b=h9xCVFpMf0NUUdMr38pUh+IaaJL/3hGB1CUvpaEQuCKW3zqK8bbeSA3drJhBzkHeYPip
	 4NEu4mu4M+Ih27WtLpxERzGmR+jt1XKivfZ77tQHMcAEnPVKYUkOw8tY++KkJJQ0q+Box
	 vdtyDfE8/JfK2IL8bDu/dVvymR4GyVAE7+VQ/hfIs8JnqpBYxUIY79FLUhl9KuXI/DcV2
	 Gu5WwNdgte0g+a/F1JBHKorTrJf3XIyeE1tfLOFuCAUh2T/NCqQlU6wSiGm8NetIUDbun
	 Q/o6Lx4s/N3ZOFV2tbPC/36MfUtiiKqi8nG4TwpHNVmGR1MJdeNH4HRBh8bOAOOSK5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049459;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=CMBHCfO48rJnJSzhEgb16LkkE465o2nqbFsGiuVt1bQ=;
	b=JJqMTLIitBKodtx8hqYhogyBkS6ADFurnrPkkBncafm+5CvCHdOmTBV8VXYBJ3YuouIZ
	 lWzp0gjal14f1Yo+8El16jGALOz1zPqcwigHQ/+v8aCW3GBL/Nm+3vgV6tJfl+7iZFe3G
	 LyPBuj5vE+fQkNuc6VSDEIuHSQjo0xMiPBV+g5lCcA6PG/FnuedN82avgzZgyFIVdVG1f
	 OaXnvCQEkvWFkj9EyLcMUYW6gMipsd4DVjk8IiRYCeNhFbcP22yT/9fLcCBjf1zipU7mw
	 SbUhNJlQ4wZwO+N9BMKyyKRQy+KEwZBkJLHF1gwsxZnkOoDKTFqdr08498ugQ7t5ZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RxHxC2jX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412C5606A33F
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412C5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RxHxC2jX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796049455;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CMBHCfO48rJnJSzhEgb16LkkE465o2nqbFsGiuVt1bQ=;
	b=RxHxC2jXQMznTxEPYqzvMhIOswV45VNoSHKiWx+Tk/WYlt7gmVT5wbBjvbPhIYpJlukTJt
	kM4Q/yTYIMzSvzLe7rFXjgFnil6FXpYJXzleJf3E2Vty9WFud6vR/BZT6ANexxh81CeVLG
	+WnhHeyYLAqMziLm02hhJCbYFpGAIgw=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-367-8oPByMXtOcKZpB1_U6Ajrw-1; Mon, 30 Nov 2026 14:37:33 +0000
X-MC-Unique: 8oPByMXtOcKZpB1_U6Ajrw-1
X-Mimecast-MFC-AGG-ID: 8oPByMXtOcKZpB1_U6Ajrw_1796049452
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fcb657f32so6267210f8f.2
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 06:37:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049452; x=1796654252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMBHCfO48rJnJSzhEgb16LkkE465o2nqbFsGiuVt1bQ=;
        b=l/U0uq5I6Nn/wTh2OIKPsHxeDGAY00umgx8Ycxw9SnvlKmVq5HChHNo/2yBL4sFVOU
         E1PUdtc5AIT29gFPkiCvQFlqDfk+wFBv6oWrAZENyhUHfrkjAAohFaYxmLD9vfAU9iR4
         ZcblakV0gK0BM8KO4dCW0z4bU9KQOKWpdO04ZEU+gV80tOLZPtnRVPXVbbiLGI7VfGR1
         7Huzsix88ouAL7xU4ikIR6KstAfa8a2sKdjUXvupBsm0jiodc/M+WWqlp/iJ8vUIZdLW
         QB73zoxTSR7VWpa5tXjlkTX921dc+YLqyShkNYzxbg4rQySehGVYZd0+6ZfEzoApTX48
         A3Xw==
X-Gm-Message-State: APuU4Z9AgjDbs0o4gpnc0ZfhLxBVWIlqPFSd1OWC47+IHq9FIlcpz//7
	wLffwU0i2eJjmwuEyWznxzo2c9QTapWpXW6f6wHS08BDBCjbjp7H0P+I/VtybQsA/2+gEGmeemK
	JJk/JtiqGleO1HgeQxjptOSrt1k8nBT6ArLZ6v8mLg910mKZx+zFdBJmtwY98re4hVkQVLIE6gt
	mzuxYw81alpc31640I2R17evh+bPxXKvqWXeGN3WeR0xTPefY=
X-Gm-Gg: AZFdTZeNbjCp+xK2X0nm3tDRxKbHxe+SSe0ya9oG/3dr+ecxM7P1Ag5a2Eqn6ktyt8d
	cZUaB87Qg2BYcm0eBM5JBaxwnhbSQLPaPdnk5U7SJTNYxR4orhZ2SZt9DV/mTIxj1/rfv6sDWMy
	r1eBQqAZUKhboZBPXKRs5YFoQ9+EHo1aFqGapLX+ds0VL/YaRq5qL9qgZAL1pqEuN/NnfdAafnR
	AXnwTRqWBLOcRe5rv6nx1YppHA1nGHwMTLLz/b5oUpBj+xtXtx4PlHSAmnIYRRSHP7yxN3VO0Fe
	gG6ERovsOXBoYy0ejoGiwvJpHeBIh8fGvvb4hJ7LBhgcOqSM89Ehez7VfpZOsYM6DJV2KmVplRd
	AuyrwpnyVJAOV2vqIhXHzJRT0HQaGj0UNW+0fv3V2DjG5i6Ie6UnxYrtid2UtCCwZgTI8QGGns9
	ODs5Kw8AoJaV6JWuGIsEnfFDtjuuRQ7qLJXQrzBsTt
X-Received: by 2002:a05:6000:2c04:b0:48e:7470:9e98 with SMTP id ffacd0b85a97d-4abb683b5edmr74648888f8f.39.1796049452238;
        Mon, 30 Nov 2026 06:37:32 -0800 (PST)
X-Received: by 2002:a05:6000:2c04:b0:48e:7470:9e98 with SMTP id ffacd0b85a97d-4abb683b5edmr74648808f8f.39.1796049451650;
        Mon, 30 Nov 2026 06:37:31 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (193-226-214-34.pool.digikabel.hu. [193.226.214.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm62452044f8f.36.2026.11.30.06.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:37:31 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev
Cc: Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH v2 2/4] virtiofs: don't abort DAX removemapping on allocation failure
Date: Mon, 30 Nov 2026 15:37:18 +0100
Message-ID: <20261130143728.326871-2-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: mJJrVyuO_ogLr__Nlv3Cmcgpr9IZM_AEVPadwV1AEV0_1796049452
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

dmap_removemapping_list() allocates an array of fuse_removemapping_one
entries to batch the FUSE_REMOVEMAPPING request, and returns -ENOMEM if
that fails.

The batch array is only a convenience: dmap_removemapping_one() already
sends a single entry entirely from the stack.  Move it above
dmap_removemapping_list() and use it to remove the ranges one at a time
when the array cannot be allocated.  That is slower, but it cannot fail
for lack of memory, and it only happens under memory pressure.

While at it, initialize ret, which was left uninitialized if the list
passed in was empty.  The current caller checks for that beforehand, so
this is not a bug today.

Fixes: c2d0ad00d948 ("virtiofs: implement dax read/write operations")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/dax.c | 49 +++++++++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
index e20a5ae6fecc..c5bbb5d91026 100644
--- a/fs/fuse/dax.c
+++ b/fs/fuse/dax.c
@@ -248,18 +248,46 @@ static int fuse_send_removemapping(struct inode *inode,
 	return fuse_simple_request(fm, &args);
 }
 
+static int dmap_removemapping_one(struct inode *inode,
+				  struct fuse_dax_mapping *dmap)
+{
+	struct fuse_removemapping_one forget_one;
+	struct fuse_removemapping_in inarg;
+
+	memset(&inarg, 0, sizeof(inarg));
+	inarg.count = 1;
+	memset(&forget_one, 0, sizeof(forget_one));
+	forget_one.moffset = dmap->window_offset;
+	forget_one.len = dmap->length;
+
+	return fuse_send_removemapping(inode, &inarg, &forget_one);
+}
+
 static int dmap_removemapping_list(struct inode *inode, unsigned int num,
 				   struct list_head *to_remove)
 {
 	struct fuse_removemapping_one *remove_one, *ptr;
 	struct fuse_removemapping_in inarg;
 	struct fuse_dax_mapping *dmap;
-	int ret, i = 0, nr_alloc;
+	int ret = 0, i = 0, nr_alloc;
 
 	nr_alloc = min_t(unsigned int, num, FUSE_REMOVEMAPPING_MAX_ENTRY);
 	remove_one = kmalloc_objs(*remove_one, nr_alloc, GFP_NOFS);
-	if (!remove_one)
-		return -ENOMEM;
+	if (!remove_one) {
+		/*
+		 * The ranges are not reusable until the server has dropped
+		 * the mappings, and the request is never retried, so failing
+		 * here would take them out of use for good.  Fall back to
+		 * removing them one at a time, which needs no allocation;
+		 * slow, but this only happens under memory pressure.
+		 */
+		list_for_each_entry(dmap, to_remove, list) {
+			ret = dmap_removemapping_one(inode, dmap);
+			if (ret)
+				break;
+		}
+		return ret;
+	}
 
 	ptr = remove_one;
 	list_for_each_entry(dmap, to_remove, list) {
@@ -350,21 +378,6 @@ static void inode_reclaim_dmap_range(struct fuse_conn_vdax *fcd,
 	spin_unlock(&fcd->lock);
 }
 
-static int dmap_removemapping_one(struct inode *inode,
-				  struct fuse_dax_mapping *dmap)
-{
-	struct fuse_removemapping_one forget_one;
-	struct fuse_removemapping_in inarg;
-
-	memset(&inarg, 0, sizeof(inarg));
-	inarg.count = 1;
-	memset(&forget_one, 0, sizeof(forget_one));
-	forget_one.moffset = dmap->window_offset;
-	forget_one.len = dmap->length;
-
-	return fuse_send_removemapping(inode, &inarg, &forget_one);
-}
-
 /*
  * It is called from evict_inode() and by that time inode is going away. So
  * this function does not take any locks like fi->vdax->sem for traversing
-- 
2.56.1

