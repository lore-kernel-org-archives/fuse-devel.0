Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122742;
	b=vxQAtU7E3koiA7L1g9kYnIkpwsnWm6KMxbqmTkxHa6ER+R9Pno9gQecrhCwNL99il/ux
	 m1IUrLZQcVsN7d1NCEA0mVLj6/barN3TBnaki5f1rhUreKMw63+A7QegAypmKjtwMUimZ
	 DJ6SAx9ApxWAMXPuk8TQTSvcWm1kfEhhyuNVU+PuAzVuuG3CSlrC8tNeDtlCeXKgaYMWC
	 zxepH4/H4QDXnpaFmzgTuRrrLRJkIbyYZQJngpKUCJWohnw/VRYI1SBG3FyIBmc+rSBSb
	 ee0pifGzBdiFCqv/IvxwDYrH4uTGrBD8EXs8A1c3Gqsdc1okrddCCRbaBdisG6nQnHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122742;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=QPkCXrHQqhLctzYuZ5CZ8c++vXOJ2VKSO1qdrC8W89U=;
	b=DTF+FDGUmg32+uo61AdKlflBUUwqAe7U8TAt+qqUZfpAuIjRaio/zz7RNiogGtR+OPwJ
	 voFpl2bqfgUJONto0O2QfUpnFRVff5DL2c13E6wLpX+yv9Kkys+4wU7ao9D2Qe1bqyvmm
	 hwsTz3cZbcmXRVdZf1HXhcJrs33B6A2gY7a23dWWqJ0ooq5crKS2iFdCqjcPrwSPSHBv+
	 LXstjurk7O/THwAcaNHQD+P2MQbI3zSoLYYiyJ+1fXmFBCxHJErBc6nDeU6zs95XWV7C0
	 ha0d4qjzCEUctOeM8Ix2Glb4bmzAb/71pPhfBZEoQg47JjuEOnV16g12GelqZHrjONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rcypxoks;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6FB606A320
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D6FB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rcypxoks
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796122742;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QPkCXrHQqhLctzYuZ5CZ8c++vXOJ2VKSO1qdrC8W89U=;
	b=RcypxoksLZ4/Vcso5NgoRA/JUVAR3pUtBEJaX+8COoaI9Gyvj8FMl9bbXdtwl03i9VRwrX
	ytlYFCLEgmPwh/qZ3fnUUN66dKDoOf0xn4Ro+mvnuFby/0CIHF8Vzd/dVDevOOwx1cAAS8
	VvT1bx8Lm/RJgCtaU/eqWhh7KRtPsGY=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-41-gJpzaqYCOPWWikKxUW6jrA-1; Tue, 1 Dec 2026 10:58:59 +0000
X-MC-Unique: gJpzaqYCOPWWikKxUW6jrA-1
X-Mimecast-MFC-AGG-ID: gJpzaqYCOPWWikKxUW6jrA_1796122739
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso3237856f8f.0
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 02:58:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122738; x=1796727538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPkCXrHQqhLctzYuZ5CZ8c++vXOJ2VKSO1qdrC8W89U=;
        b=Sp2BV2cTnXHr+4WNrTrpf3zTZ9q3CFvaNh9rH4fI81V+iWila6e8GygOnJpHxjfwTz
         J0y4qTbDv0uva1E7Ac4UpUGxHBCpXO1mG72HM5Lr6jqu1xyAb3TEZOrK8G4OLazoMFHU
         +4Z8LRvThcVE63p4816e65NoSXkcw5ugPvwYM4RE79SXIin+XgU83CHw+kO8ltYFdrJI
         1WBydvYpYOhs54wL1Dqdd0RAPrK0xBj2F9km0y/j/NZcO0BxYl0/UKZ1w2dZcmQTVW/Z
         LKQKhuE3ub50WzaZE8JTSlCdmMbVVamnUtqwIuZsM7dKiq8O+W5rZsDW6X90EztRy9Df
         UIXw==
X-Gm-Message-State: APuU4Z+UqTWjAQX2IC2+/vIhzKozMht6gLYI7yl3CZxtMK25ROyWQ2k7
	GzExxi5kPG2WzZimIs2QP/XpHF9My96vJXH8mMuPxXa8H1Rv/qUZmlsfy/Wl6y9ZlEyJpb/dPkc
	K12Fly8YXawtQc9khCv7T1wubWUoaezeFukHPI74MTiXOzdnZWDz9hdk4jDun/V6+awSIVov7eP
	A4GiMOnGmehrdOTRg7Vi81GICz/k/bHUNzC71XoaHR6r3jV18=
X-Gm-Gg: AZFdTZczBduXMUYY6eIQV5hQHGuvwYZMziM0tKAUN5qdTMG5JgckiF3GTn5qz4BqM1o
	jj+ErhOcuyfE+rus+vwceEa1QQRHFKc/n3ZuC3Ij/dOmQKDdVqbk2ybevNnPheFG1wYDDZuzPjP
	TZ3V12OoNgbXgOlmx5Z4x25j7ZYk8Y5WKCjIHWKMIskRZr3ewzSCsdIKqSP1SFlqcpUiQqQfixD
	KtypozX3iKqFqF9aECaCsyd6MiUmg9YJLhnrdg7z3SY1mCNr6TpSG+vHWxq1vYRQLKkDOtrdcKN
	jyHe24umgOGM3QNV71yI38FuJuJnUl31mMjy7e4vre4qr6WLhrPRGhYxhwREwoc1WrpSO7OoFf4
	G+DlpI8DWSpy0Dp5+XNzjNLC5a9B+wrz9IbDoFN5UQuKxEF8t9L//DAwg96F+Dy4/Gq3yqQCiVA
	d4pLxhu4hXIUghQVY0x1nxt/aiQ2WNMp/PSm6gym4c
X-Received: by 2002:a5d:6f05:0:b0:4ab:f5b0:a7ed with SMTP id ffacd0b85a97d-4abf5b0a91cmr65277816f8f.12.1796122738536;
        Tue, 01 Dec 2026 02:58:58 -0800 (PST)
X-Received: by 2002:a5d:6f05:0:b0:4ab:f5b0:a7ed with SMTP id ffacd0b85a97d-4abf5b0a91cmr65277766f8f.12.1796122738019;
        Tue, 01 Dec 2026 02:58:58 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (193-226-214-34.pool.digikabel.hu. [193.226.214.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm72464829f8f.20.2026.12.01.02.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:58:57 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev
Cc: Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH v3 2/5] virtiofs: don't abort DAX removemapping on allocation failure
Date: Tue,  1 Dec 2026 11:58:50 +0100
Message-ID: <20261201105855.430993-2-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 6qflbjL4iRQhnxIbuZIMj227uoVayzZaz_sICriShb0_1796122739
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
Reviewed-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/dax.c | 49 +++++++++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
index e20a5ae6fecc..e60665bb597e 100644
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
+		 * Fall back to removing the ranges one at a time, which needs
+		 * no allocation.  It is slower, but this only happens under
+		 * memory pressure.  The caller ignores the error and recycles
+		 * the ranges regardless, so bailing out here would just leave
+		 * the server holding mappings for an inode that is gone.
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

