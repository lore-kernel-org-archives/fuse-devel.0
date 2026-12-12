Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092000;
	b=ke3JTzehEy/jeuHXFP5WdT2cNBW/EWMFR3eW8PJlGA08pdB7S6PfMvOn5lBM52QcUIc9
	 MDDeKbGW1FvZMEycKppzHj2ZMfbo35+TMuvo+4pjY2dziBxjja7jSYmW3nMukBAThv5XR
	 a0ffyXJAw1HmrSqQ2/5VEOmsQZxMgou2uQ9lPCV1pYVGTu8tsLwjMWq26d3JKykP1PxLP
	 /heF0dR7UMxTVyEgjjm2QVV3SvVUMULH0LIU4JeeNLlUU1ImWlshBuiw4XXiw/tmAMvQ+
	 YYFzgpwcIWam/gZ4Dtj2Fpl1c4DCIHd8WsbzIBWtY+rVdORgbQiIHL1KTAfsOlJUDPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RN3DIXbltSgR3oheJI0HbJzCU2hvs2if4gLA2U08HJ4=;
	b=u2A+UdNgNLcNHi3FaBIyLG3b4a6tfWYjkZWY/tNhls0tlADvUlHEbLmhJyW/11Gyjv0O
	 DNvzGSu3e5MgYnWYW5Pj4/6vDLbi16x95H5GQZOPQ5SHG6HBB3xSDRLGy79N4hubyIIcO
	 yEuoIy60qT4Z8ZmHz8AyGjJPGp9b17Ii5QLGosVMriGV2omOSMQbkiy0VJRphio21PBAl
	 e04qdOqSmbpuU8a87MtBEMtn+B1P4TpHiy6ef9pmJydJlNGTqmUCbdGaeqP4R7IGZsKr2
	 +jOXijTTEYsJK3/uNIWROj4j0Fscf+TqUdSsF0AGuGwMKGllMsdy/lUyKF2Hlcf8SLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCf9GaI1;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B75B606A31A
	for <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 16:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B75B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCf9GaI1
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so7354535ad.1
        for <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 08:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091999; x=1797696799; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RN3DIXbltSgR3oheJI0HbJzCU2hvs2if4gLA2U08HJ4=;
        b=QCf9GaI165gp79fU+d58Jfbjc4IC+zBQA1FgvR+BjNUQzvv0DvMawEP6CQTf4Wn1D/
         4s3sLENIXTUwUSFP5RO945oWyUvJIvj2FEYkoSAH35wB7aUwSV8NJzfzbkGB4SQsF1r0
         ZhY93Aq1INabZMMrlybVsty9rrhJGF4e95kALTipQ6/65QuFibJ3AP7r34rsjN5grBrs
         WDqxXr77f+GRwsdklVKwMQzmeKVqz1mjXoAe7niNMOEQcGx/9F36g1HQQrpJPzqTCT4t
         i7cyPZGkz08NYpsnvAb3QE8/nXZInKyhJZTr9qZBvlZLqaHycaxhEGJaalNiModPYg2D
         aX2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091999; x=1797696799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RN3DIXbltSgR3oheJI0HbJzCU2hvs2if4gLA2U08HJ4=;
        b=vj7h4dBJ5P8QcK3m94IVnjG8EGlYaM0qwr5RHrDUgJF5MogHvwOxZoivw6eC8h9QAM
         sj9x5C77bDhGrz8jMi26XPdehoGsRkvhDQ/g/uvl+Ci4STJWI7E1M0f+2W/RejgMxbL1
         aFu1T/OuWh16pH6MvQO2LvhnGQCB7vuCpvMsr+CvsNv1zOn6qsHvOTYwIUJ9aJ6sizuT
         nbJyHfQMEnSPrj7lwAzQXpi9aKxnE0950FWM2taOCvbkbJRJJP+56uTi5SQaWF6oeXiE
         0L00OI4vRUaLQL7Qv0BHzm1Hx5hbmikDwubkutPigdIB3be5zsPSdrC7LNF9/BKkApUe
         4DGQ==
X-Gm-Message-State: AB4q+uEG5w7lKDQN2xelbtAYzx+ftOPIaYkFuVjhzVgsEp/IUYFAa59r
	ukmELyRoCkCEJXtEkVFgrNe5cMgBPHnjkP7DF0Juu/dmbjmW3dKN9Qcd
X-Gm-Gg: AZFdTZfM/TX2dIRY+3SDzYAVTFpbKL5ZrqyjL9bcr0pxsQcOu5tNvSrvC4OcvnY7/zP
	6gW0B/BlRnbNI2ACqj02l8PVzMoNdkgN1qqDpFV6iGgFn5cp2i+QhJ6zGHVC48jjjPTwXHtAUYO
	Yn0/BN0y+z+xHUEVYOqt6650+2yyKdLtTBj4gQSgWs4pzMHwX/6vNQatJ1dApX4suaDyhCXxHAM
	T3pp4GJvrKHkdRifg/2V3sqdgLTcWDXRGN2yEF9tkLv68ksuAw3x0hE8SWOsb/Pxf9TMfmHGwhx
	4b+LVhGMXnIdl6oqG5a5TsHVcZcTf2iT7eJYVWV9RBieCb8tJ+JoJywsjvEQtudDLRfl1Q5UGNz
	VucyqjFmUe5xc6GN2IbTItb8LJM3+0m2IhfDuqfMGES/5T3z8vIHtSzlFFUiHcOVO0R4WoMMex1
	c0m4jJJeuccA0hqJjGzOnFc8D7u4jKg5BSwPuto8MJ0OkSYXy1F9Q99pEqlit37PABLOilSH6QR
	XNd15wAJPo/hyFlUkhoWvQc9GFL/tCZDkbLTlridsxIh2SANUUISqxCxVynTiRFZfxsJb/XPa2A
	9q10xFtRezfwIOx+rb9nMeLBZsUZq7KBa3gC5w==
X-Received: by 2002:a17:903:196d:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f4a92d6975mr11320805ad.39.1797091999125;
        Sat, 12 Dec 2026 08:13:19 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b328fsm5124585ad.32.2026.12.12.08.13.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:13:18 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev
Subject: [PATCH] fuse: avoid vmap for readdir replies that fit in one page
Date: Sun, 13 Dec 2026 00:13:08 +0800
Message-ID: <20261212161308.82264-1-enjoyyourlife615@gmail.com>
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

The uncached readdir path maps all the allocated reply pages, even
when the server sends only a few directory entries. The requested
size alone cannot identify these replies. For example, glibc starts
with a 32 KiB directory buffer regardless of how many entries the
directory contains.

The reply pages are allocated with GFP_KERNEL. When the received
length fits in one page, parse the reply through the first page's
direct mapping. Keep the existing map and unmap path for larger
replies.

On an arm64 QEMU HVF guest with 4 KiB pages, a /dev/fuse directory
walk had 256 one-page replies and one multi-page reply. The number
of calls to vm_map_ram() from readdir fell from 257 to one. Paired
directory walks did not show a reproducible change in overall wall
time or system CPU time.

Both kernels passed the eight readdir cache and long-name kselftest
cases. Additional getdents64() tests verified names, inode numbers
and directory offsets for READDIR and READDIRPLUS, including replies
of exactly one page, a multi-page reply and 4095-byte names.

Codex assisted in identifying the redundant mapping, implementing
the change, reviewing the reply paths and running the tests.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 fs/fuse/readdir.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index c94c58114..485d2214c 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -399,7 +399,7 @@ static int fuse_readdir_uncached(struct file *file, struct dir_context *ctx)
 			     FUSE_DIRENT_ALIGN(FUSE_NAME_OFFSET_DIRENTPLUS + fc->name_max));
 	size_t bufsize = clamp((unsigned int) ctx->count, minsize, fc->max_pages << PAGE_SHIFT);
 	u64 attr_version = 0, evict_ctr = 0;
-	bool locked;
+	bool locked, vmapped;
 	struct page **pages = fuse_readdir_alloc_buf(ap, &bufsize, minsize);
 
 	if (!pages)
@@ -427,7 +427,10 @@ static int fuse_readdir_uncached(struct file *file, struct dir_context *ctx)
 		goto out;
 	}
 
-	buf = vm_map_ram(pages, ap->num_folios, -1);
+	/* GFP_KERNEL reply pages have a direct mapping. */
+	vmapped = res > PAGE_SIZE;
+	buf = vmapped ? vm_map_ram(pages, ap->num_folios, -1) :
+			page_address(pages[0]);
 	if (!buf) {
 		res = -ENOMEM;
 	} else {
@@ -436,7 +439,8 @@ static int fuse_readdir_uncached(struct file *file, struct dir_context *ctx)
 		else
 			res = parse_dirfile(buf, res, file, ctx);
 
-		vm_unmap_ram(buf, ap->num_folios);
+		if (vmapped)
+			vm_unmap_ram(buf, ap->num_folios);
 	}
 out:
 	kfree(ap->folios);

base-commit: a316cba8eb36442d3a7a9d077cae2ff0d23d5942
-- 
2.50.1 (Apple Git-155)

