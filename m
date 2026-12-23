Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022833;
	b=lZXbYQiqTSyC8vsGVFWCgGIAY91XSrLnzcC1aMsLAlpG8TWddcTVospqCWx/pih22oTg
	 F5s5sRyzcPWXmb0ZMqNB+oUduwTXa8S0EtjFxdXy0yVJJvl05wLrR22MFuBr4eMBNxbCK
	 tTWg/qO4nVYDK6yiNTxe7P0YIx437EX2ydcXjm8LE9jYoR/2k5bkMIyGT/diRaC5Yv3uw
	 zNUVkP8HuFVS77EWiA33Gaa8usRlOgYI4duaxdJBoDU6Y8vE0murvvioSB943YHWAUTcQ
	 HTsPy2hppwklPuHZhdumQEQDzHO3JQ8GUc2aACjY0vcw95CJt35onvTiByS5q/CIqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=amCn1yyIKyX6PDxXC4SYH/LvTy+1Jug9rne3h27fbfY=;
	b=dSTlq3P3N3S9QVS6usMDYtEPSYM4Odmf6QmzS2QPcmF683O00o+sO9G1WoPb7LH4pFVu
	 ekKPBcFCDu1MhMML5MWUmwn2+hxpBclyWyutCuPItePph+06m8M0jMa+bHOcZb+YEmaY3
	 jyqcB7Ui9vRfdpl6Wgqit0JByQ5mvjF+I5rE+G9eH2fCYMfVzkOo+wxdUn9C20GipGxSz
	 W8ZoTlhqj3xIhpGeF0mPmSdDPp98TjG0E14CtCDVqY1Nj1QZlCBTNJYL4/o5O+dVDyG+J
	 DiTuBRJCFXtz2Nm5enKouIlL4ipFlJnPVMa+Yf4TGN953eDc+wyEUwschGuOYDFeXFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnZOVRir;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44AE606A31A
	for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 10:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnZOVRir
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1045728f8f.2
        for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 02:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798022831; x=1798627631; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=amCn1yyIKyX6PDxXC4SYH/LvTy+1Jug9rne3h27fbfY=;
        b=XnZOVRirbzHtTaEdgfL9lMBFjxx0oPKSIm4TM1FqpYIEUDFn4T5F3+cBYSv5gMtxnh
         kcneDyqIY+kOM1mwZncCiI/rKkGidFyQ8YxcQ4cmNMhOAR7LNygiMI7BSRK2epvhxS7l
         vsbrqF/1VAWZj319/SxJ9a2tU3ip1Bp0430uEiWNZo3lSFfKHPmGMk5mQaPO8QBYxfuH
         8qpuhAeDKJVe1oSXaIfhuhQfMcrdU8CUekKAHu3TukpAz/tZSLPvo7JfSRRB5m3/rELY
         CTXKwMG5dUAbPEjQRVYMlawoyGTq4E6z1uSNDim8FkORN9wPsgdQyVB1TkVwV10tlz11
         RFgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798022831; x=1798627631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amCn1yyIKyX6PDxXC4SYH/LvTy+1Jug9rne3h27fbfY=;
        b=0pg5Hu+mwVZyUnGEKY6ygVYkwn+45G/FyUEAjELXJJTHJVONU5XoWOD1WKJee5Cpde
         9HJI5MyPhba+GyfLktNUB9OiMn7h9iM1Q40LGgatMY7sk1NQmPmn/qY7Ia1OJ8TJSI9X
         yXHxjbK+QcSmGGvZw/wXm97uw5YGSTROnCPUcc+SF0noIv1Ih/UjA3yMJOltTLIk97hq
         drrlIg4P8QKh3HtkvCKygwsJxV4tZGrKuXPmVY66eICJFyj7LgchI1QIiVmeX0o3QBwm
         5skvChZo+fpjnssCF3ZWCATqP1ou2oLsWbReq72LjwopfvgnNW44iOvcf7hQ4Bl7KRtf
         t3nA==
X-Forwarded-Encrypted: i=1; AL+hErETrEvL24Zwd8sTZDMk0azFKBioiN9FEIBVvBn2ubS4q69PTVpugDag+D79ZfSvejDmXhn1OK8P4G42@lists.linux.dev
X-Gm-Message-State: AB4q+uHV2s/EFWJGfivmNh2JKIn79Yv9lFfVqNdddkMH4h61barBFBZ6
	qROSZhdv1j/5qi86hEoO1/YsjMSVoisRRToD9PK+clNjlAWBg/muMl8T
X-Gm-Gg: AZFdTZexakI/ftLe9Z3n2lyK32MsJqG9fdWbA6b4nat2hDbSm0ws/G0I9agkjjiCk++
	XCDe00d2ZhPoFS8gmJu4aWB5DRtKNdsExjtDDRCZk3bKrxLH/kGJNyq87mEDBEkFnuVG7w4+zl8
	79pNwICGQirBDeyY0PtdUDWD7oJrikwg9oMIeXCrTHpK6YITeEMiafQhUkwCtM/RmqGk+pazFb3
	MHACoRtYepuetEd25rXhBTY5W2SxaT+p9ALTFtCwBxkvDcTA+ffiYwDBEptVyI2/KUQie943bO0
	Zzzq31iIcTzLyrDZTS1xoHxMd7IFJhjNlXOESAPj9wt8P5vwm03NyzO90rsq85YPzcgObPe6zL8
	jhNACXCe3zlLWCOvA0l9ZzKv7tjmGvtab/DGxn3VmP4lehxWxtpXPHyZ/bd7VPzBgpPk2yGrQbD
	U1XrAQXpVWEc9wpyBW93soQjI4v8af6Hsx1lAVEfESBJFN47ib9SCpHdWPjaAbwBIq8TmPqfW6P
	2jWCmwWfDcHNMGbAdi5mEC36jm20SUk8LGGoVZ3hhxJaO0b1+3LOnnGc4YJlW8XlfkQalr0rmYO
	7+YaPxHO64/mloEGAyd7OJ2xNCrDIvpdhBr8pweV2u31gqovVTSIA8sqyR/IcBwRqUk+GLkd4qh
	3443Y9xNW3Udb3WMeiRWnSxmiNWl8/xdH8Oc=
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25dc with SMTP id ffacd0b85a97d-4f1492d2726mr1915931f8f.56.1798022830805;
        Wed, 23 Dec 2026 02:47:10 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a4:13:60fb:8452:86a6:96f8:918e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15306sm23984437f8f.3.2026.12.23.02.47.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 02:47:10 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Bernd Schubert <bernd@bsbernd.com>,
	fuse-devel@lists.linux.dev
Subject: [PATCH] fuse: account fuse_req and retrieve args to the allocating memcg
Date: Wed, 23 Dec 2026 13:47:07 +0300
Message-ID: <20261223104707.53082-1-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A FUSE server can queue an unbounded number of notify-reply requests by
writing FUSE_NOTIFY_RETRIEVE notifications to /dev/fuse and never reading
the replies back. fuse_notify_retrieve() does not limit the number of
outstanding notifications, and fuse_chan_send_notify_reply() takes a
non-background request, so max_background does not apply. Each
notification allocates a struct fuse_req and a fuse_retrieve_args buffer
that stay queued on fiq->pending until the server reads them or the
connection is torn down.

Neither allocation is charged to a memory cgroup: the fuse_request cache
is created without SLAB_ACCOUNT, and the argument buffer uses GFP_KERNEL.
A server confined to a memory-limited cgroup can therefore grow kernel
memory far past its cgroup's limit.

Create the fuse_request cache with SLAB_ACCOUNT and allocate the retrieve
arguments with GFP_KERNEL_ACCOUNT. Both allocations happen in the context
of the task writing the notification, so they are charged to the
server's cgroup and its limit contains the growth. SLAB_ACCOUNT applies
to every fuse_req, so ordinary requests are now also charged to the task
that issues them, as fuse_inode, fuse_file and the forget link already
are.

This does not cap the number of pending notify replies; a server whose
cgroup has no memory limit can still grow the queue until the connection
is closed.

Fixes: 2d45ba381a74 ("fuse: add retrieve request")
Cc: stable@vger.kernel.org
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 fs/fuse/dev.c    | 2 +-
 fs/fuse/notify.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index e6a9aab17..ffff4956d 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -2342,7 +2342,7 @@ int __init fuse_dev_init(void)
 	int err = -ENOMEM;
 	fuse_req_cachep = kmem_cache_create("fuse_request",
 					    sizeof(struct fuse_req),
-					    0, 0, NULL);
+					    0, SLAB_ACCOUNT, NULL);
 	if (!fuse_req_cachep)
 		goto out;
 
diff --git a/fs/fuse/notify.c b/fs/fuse/notify.c
index 272423dfd..a1724198a 100644
--- a/fs/fuse/notify.c
+++ b/fs/fuse/notify.c
@@ -269,7 +269,7 @@ static int fuse_retrieve(struct fuse_mount *fm, struct inode *inode,
 
 	args_size += num_pages * (sizeof(ap->folios[0]) + sizeof(ap->descs[0]));
 
-	ra = kzalloc(args_size, GFP_KERNEL);
+	ra = kzalloc(args_size, GFP_KERNEL_ACCOUNT);
 	if (!ra)
 		return -ENOMEM;
 

base-commit: 485cabb01826ac645a668ca4b652a527142bd063
-- 
2.50.1

