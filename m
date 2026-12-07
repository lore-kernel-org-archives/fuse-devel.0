Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654335;
	b=g+5BVeNQlKhQZ/WOvSmHMBq6LOcyBH4hRJ5oq7Jr1vKx+1KzldrX9qeXXwoVxax9c1iq
	 5pNVUSEoeHrxrTaFkupK+4vE5DgiK8KCCZfzklyZphyZghpUPGU9RBxoMvUjVOPA05QZR
	 KCX6heyHxq5oyIvDAFWEKWWIVtrNFD6wFyyUpaVoKUPlQWfZMBP7odvSaeNMIz5R9aWbD
	 d1cKbXNip49KPgq1PYeafhanPl4mWiqFViirFC84X35AudvpGC9GOGKn5C6kb1up5e5BV
	 0llXSeP+ZVswR19Mo7gXNBZvFTeYE5rrVyCCNVNDs6shUrnTvwS1Nordo8Y3Wr0gnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654335;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=DSSCh7wsZxUDTuFh4duxZhvIDLcks+WuIXAQjbWwhz0=;
	b=LsU32soCU6BfcDpOEqBKkVcKtz3C/rvfDjK1WC1SoLtG3SLOkUQ77eS7rIpEUE+GpbgX
	 iHTr5ETlJL6cp5EKqLiGLClJNGZoKLANcNoknTUVxqtbM9s9Ahgt02Ex/ndGmOnoB22DM
	 vSFyy9FgdgZuKx/awG0BwdBx8CuTMLyz1TiMyDHT0vr42kLOh319oZT/Sv7cCoSuuIjkL
	 INQ+alW7TIK73re5SXWUwMpdfPEHfV87Jdtc6qGQxofuhxqxYQ+FzrpuOV+qy9oH5U+Tr
	 wFD+K7GI+xz5jbrWzR3YArCdvs3XcuSkyUEV2J29Xjbd+GZqAsgL5YUka41VfaCT7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UwBC+JfZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A977B606A32F
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A977B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UwBC+JfZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796654334;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DSSCh7wsZxUDTuFh4duxZhvIDLcks+WuIXAQjbWwhz0=;
	b=UwBC+JfZtvgjbsC/Lj3ZgbEKFjRJUunbHUFl58eEkCtJEQwZ2QRRa6jU+iTNP4zzUNS5cn
	Auj279XlGCw0vIlTsOuGtolZMXRkZOZNWRTrG8u4xDgPJIkZ/8oGNiGMdtEHx9NkP5JjWr
	I/OPC5bmIFeTfspjrohoZ/dXGVOf/HI=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-250-OBTfN-34Ode3r8UyRPiXPA-1; Mon, 7 Dec 2026 14:38:51 +0000
X-MC-Unique: OBTfN-34Ode3r8UyRPiXPA-1
X-Mimecast-MFC-AGG-ID: OBTfN-34Ode3r8UyRPiXPA_1796654330
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso27195125e9.0
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:38:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654330; x=1797259130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DSSCh7wsZxUDTuFh4duxZhvIDLcks+WuIXAQjbWwhz0=;
        b=GV4BmLLkXvHM9nRQdVZJOZZnEzGoy10+3FNVy6tFmd7OyC4DnQDX/BoaF+IULe5PrG
         NApk8v9pjbGGcuF0kws/2CrD+ujM6ppmFwtH3+swkP76pnGB9JhxncC+p6elnn/WTldU
         sY85MVErERp7Zq9opbvat98aAlzdqWgBwUYs/Jd72aGxwqJrgR7IrjxhWYPbJt1LwxQI
         8erI5iXe/1ZsFHh22JOBDDZalNn8LrNsDJTLbcgQUkdpAJkqJxcig6f+acJ8R8Lr5RRD
         rNgMyAR5CcPuz6NSJFpZVBGx87IHvMiAg1WG3gEAfsCiCk+uZk0dQNRFJtWNyan35r0W
         eAfQ==
X-Gm-Message-State: APuU4Z8wnqLiaADA0TXGEVfKbZe67OgkTyygDJsc+HSz2X5NQnE90/s9
	iLiniM2bteAX4NhER1LjR5DIwQST3WbKUgIY24z4GjjIkrIpBbbF3AH5KGbxkYBOA0/cltFnVkX
	BkJeZrxJmhThqjfdKDtXFHzmxDYlnFtWVBrIDhoq6N138qGqWb+1DIKySo5yuQ5UlfHWtLQIvwy
	zU1w5of5yJQhV7er2NKtLjD7LwFBoUfo1vTECsm9TG8/x5f4g=
X-Gm-Gg: AZFdTZcv1AnwrxFbDU4gq/7nXBJ0sbEffemZfmA+njB9CBPAGhWjt1fOKZnDWG3cpeP
	ab42gnlkXcE820hVvnUDdekfa1fLiAaFgMAe8yxUeYDml0a/CmTJLjhkgBwkBt/DIoLGVxMbNRh
	Xe3ZnHsojwS5KIaQIxhi93NkNh8ZLJIEbNifNHWIpzJFiwnp3bUXxhDip7/IGZUUK/hjmJSAhgo
	k32HS7DZVy2hGWQdKGuRD2X4KphFzle8T6towrvkg3ttThnqjwKm8H5wvPxS14z2R7/f18Jibkw
	gOMzkCqQZ7oVBMdDiqCBClWbcJb5zwHAswnJZhExy+MwvzARHHfoSMFU0L75TN0o3qcv8TCgyhe
	FGMyOPOzHo+M3f2cXuuU5pus/w3HHhmKBJvF4CCTO03n4WhDHrXOGM0aV9kzu0m//UrCXxIHN4R
	0kkeSISh/PgGyeT3rTAQTiGqhdxIPMLX7iYO6d6A==
X-Received: by 2002:a05:600c:628f:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbeb88b99dmr230407165e9.8.1796654329903;
        Mon, 07 Dec 2026 06:38:49 -0800 (PST)
X-Received: by 2002:a05:600c:628f:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbeb88b99dmr230406685e9.8.1796654329472;
        Mon, 07 Dec 2026 06:38:49 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (91-82-183-160.pool.digikabel.hu. [91.82.183.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm423636635e9.3.2026.12.07.06.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:38:49 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH 1/4] fuse: don't allow changing the size of a DAX inode
Date: Mon,  7 Dec 2026 15:38:42 +0100
Message-ID: <20261207143846.1151497-2-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207143846.1151497-1-mszeredi@redhat.com>
References: <20261207143846.1151497-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: F-jbSMGsM0POnbI7GDOlPy61F2r_F68L6Ka8bLFyLpY_1796654330
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

An inode with a extent map on a dax device never uses the page cache, but
truncate_pagecache() is not a no-op on such an inode: it unmaps the PTEs
and deletes the dax entries from the mapping.  Doing so without
dax_break_layout() trips the WARN_ON_ONCE() in
truncate_folio_batch_exceptionals() and tears down entries that may still
be pinned, dropping the reference on device memory while DMA is possibly
still in flight on a range the file no longer covers.

truncate_pagecache() is reached from fuse_change_attributes_i() and from
fuse_do_setattr() whenever the server reports a size that differs from
the cached one, from fuse_create_open() in the atomic O_TRUNC case and
from __fuse_copy_file_range() when copying past EOF.

Refuse the size change in the first two: extents can be neither added to
nor removed from an extent map, so a server changing the size of a dax
inode is a protocol violation.  Mark the inode bad and fail the operation
with EIO, as is done for other server errors.  In fuse_create_open() just
fail the open, mirroring what fuse_open() already does for O_TRUNC on a
dax inode.

In __fuse_copy_file_range() only a copy that would extend the destination
is refused, with EOPNOTSUPP, which makes fuse_copy_file_range() fall back
to a splice copy; that path goes through the extent map and is clamped to
i_size.  A copy that stays within i_size is still done by the server: it
changes neither the size nor the dax entries, since the
invalidate_inode_pages2_range() it performs leaves pinned entries alone.

Virtiofs DAX inodes are affected by the same problem, but need a
different fix (fuse_vdax_break_layouts()), and are left alone here.

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/dir.c    |  9 +++++++--
 fs/fuse/file.c   | 13 +++++++++++++
 fs/fuse/fuse_i.h |  2 ++
 fs/fuse/inode.c  | 19 +++++++++++++++++++
 4 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index 76df2413ecdd..e36cdffcd040 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -932,9 +932,11 @@ static int fuse_create_open(const struct mnt_idmap *idmap, struct inode *dir,
 			fuse_sync_release(fi, ff, flags);
 		}
 	} else {
-		if (fm->fc->atomic_o_trunc && trunc)
+		if (fm->fc->atomic_o_trunc && trunc) {
+			if (FUSE_IS_EXTMAP_DAX(inode))
+				return -EINVAL;
 			truncate_pagecache(inode, 0);
-		else if (!(ff->open_flags & FOPEN_KEEP_CACHE) && !IS_DAX(inode))
+		} else if (!(ff->open_flags & FOPEN_KEEP_CACHE) && !IS_DAX(inode))
 			invalidate_inode_pages2(inode->i_mapping);
 	}
 	return err;
@@ -2313,6 +2315,9 @@ int fuse_do_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	 */
 	if ((is_truncate || !is_wb) &&
 	    S_ISREG(inode->i_mode) && oldsize != outarg.attr.size) {
+		err = -EIO;
+		if (!fuse_size_change_allowed(inode))
+			goto error;
 		if (outarg.attr.size > oldsize)
 			truncate_pagecache_range(inode, oldsize,
 						 outarg.attr.size - 1);
diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 8db147fbfbf8..0500ef67406e 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -3067,6 +3067,19 @@ static ssize_t __fuse_copy_file_range(struct file *file_in, loff_t pos_in,
 	 * cache over the newly exposed range before the new size is published.
 	 */
 	old_size = i_size_read(inode_out);
+
+	/*
+	 * No size extend for DAX yet.  Fall back to a splice copy, which goes
+	 * through the extent map and is clamped to i_size.  A copy that stays
+	 * within i_size is fine: it changes neither the size nor the dax
+	 * entries, as invalidate_inode_pages2_range() below only invalidates
+	 * entries that are not pinned.
+	 */
+	if (FUSE_IS_EXTMAP_DAX(inode_out) && pos_out + len > old_size) {
+		err = -EOPNOTSUPP;
+		goto out;
+	}
+
 	if (pos_out > old_size)
 		truncate_pagecache_range(inode_out, old_size, pos_out - 1);
 
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index 744e1020df2e..d2e670f3a0fc 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1270,6 +1270,8 @@ struct posix_acl *fuse_get_acl(const struct mnt_idmap *idmap,
 int fuse_set_acl(const struct mnt_idmap *, struct dentry *dentry,
 		 struct posix_acl *acl, int type);
 
+bool fuse_size_change_allowed(struct inode *inode);
+
 /* readdir.c */
 int fuse_readdir(struct file *file, struct dir_context *ctx);
 
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index a69d6a7701ac..2d1a2b5f842f 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -328,6 +328,21 @@ u32 fuse_get_cache_mask(struct inode *inode)
 	return STATX_MTIME | STATX_CTIME | STATX_SIZE;
 }
 
+/*
+ * Changing the size of an inode with a passthrough extent map on a dax device
+ * is not supported yet: truncate_pagecache() would tear down the dax entries
+ * without waiting for page pins to go away.
+ */
+bool fuse_size_change_allowed(struct inode *inode)
+{
+	if (!FUSE_IS_EXTMAP_DAX(inode))
+		return true;
+
+	pr_notice_once("size change not yet allowed for DAX\n");
+	fuse_make_bad(inode);
+	return false;
+}
+
 static void fuse_change_attributes_i(struct inode *inode, struct fuse_attr *attr,
 				     struct fuse_statx *sx, u64 attr_valid,
 				     u64 attr_version, u64 evict_ctr)
@@ -368,6 +383,10 @@ static void fuse_change_attributes_i(struct inode *inode, struct fuse_attr *attr
 				      evict_ctr);
 
 	oldsize = inode->i_size;
+	if (oldsize != attr->size && !fuse_size_change_allowed(inode)) {
+		spin_unlock(&fi->lock);
+		return;
+	}
 	/*
 	 * In case of writeback_cache enabled, the cached writes beyond EOF
 	 * extend local i_size without keeping userspace server in sync. So,
-- 
2.56.1

