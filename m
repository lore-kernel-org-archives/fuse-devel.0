Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748081;
	b=jRsfyxdWPOjy+b0R81bdQw5NLHJig2rBJqNRv/5ZE2UJU2oAiXbwzolNFMVOnpLiSx4U
	 KGXzZu8Mx61y6v/1/m2lUf3RoeZzuF1Kg+kax9mOIfATodWxtXgD3uKURMRfoIKvuVARF
	 JpZXnIN285yFQbCd3l36vxtUabImxTDuXQKFO5+X6Z4eqy3HmcK0A4OqXrW8PxVg62ZZT
	 cu5KEqpTvx/fkBnzetD0sgR5IbACUowki3TGd73/tPQ8E6go42RR6zQmgG38V4puFp05u
	 HAp2ABMGqy6GtOWUIJrtj66m2DGP5zIkyUP77xqg+1btXEP8UF3uh6HEV1/QC6H+hRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748081;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=t/XeMrSGZWFlDRrEv7w3nzoYxNpfFAB/wxfHrQQYONY=;
	b=at984hUjIVNhj5fz3bjxyvihnN2Uma9gH1YUW7v6Nl1OxYjyrqWrpSnkiHJOay4EB8qh
	 /cbldqeFJ74vyHGHTues9ZjEVB1n6/HTY1iSbDepgY4XJlQ+EPaFni+6TUo82CAVJ+kbr
	 dvEa40slrMQW2X1T6g3U2cWvuPTTRCnEyuTrQIyte8R10GS6yOjrWLE19ihvEMPzPkdsH
	 shlf6hSpAawoTA8LaN/RhzX1YwaiSYHhkOx3PeHnvjJzHsWeKxMP2k1a9kfbYHPVRaOax
	 6650b5buzlwAvLk12ZQU7IW5tmNYFMupOtuBoRMTJQexP0m4xZcgE5JoWXpnaGdlwdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="bgC/OBVR";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDE3606A330
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 16:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDE3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bgC/OBVR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796748081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t/XeMrSGZWFlDRrEv7w3nzoYxNpfFAB/wxfHrQQYONY=;
	b=bgC/OBVRl/neHGribKkz5oROuMc+2JCatnjb0RDUqg9YnEgI/VSXA+ReNQqXo8ksqKBhGf
	3nlA3cOMIJKWOiaX8M4Hq3LhsTFznQ2b6/fs57mdaroi+ki9offi/cDiB+WU9aD4vLdQvF
	wtIRuG1BFcXShVyIGAhXoDfoEsFvzbI=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-247-hYxUiH2uMIi97zVjGCI84w-1; Tue, 8 Dec 2026 16:41:18 +0000
X-MC-Unique: hYxUiH2uMIi97zVjGCI84w-1
X-Mimecast-MFC-AGG-ID: hYxUiH2uMIi97zVjGCI84w_1796748077
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4db89ee9994so24202f8f.2
        for <fuse-devel@lists.linux.dev>; Tue, 08 Dec 2026 08:41:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748077; x=1797352877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/XeMrSGZWFlDRrEv7w3nzoYxNpfFAB/wxfHrQQYONY=;
        b=nNDYzhL8XZmiBRlVcyWYtEhEj3s12Y1z+0u8qjTDsXtWPpaex4PXU6U9HGdryKedm7
         9yP7P8M9pUvOoxW5jZ1V3bjfCyQRRepXm6V7mnR2gerl16KReIx2NmxcTVGDDvlYqjG9
         xo+Bie6FDTvUl6wTFuWZKLQj93bPd+1NkJdQoVPBjm+ld9fAWlyT7NwJLAZRqUsMV1S7
         np2fTrtiCQcbQxINXpOTMvls0N0JpKi3kJNOsDHB1irBXgme9pVIM+4HKhwpieOyWdjO
         8/f4986lv2IzMO9jYqekJ5sZKeIJW4dRfJgivUwZkynMpjRwMjzKnXk6LDhTqVAQbnSD
         umUQ==
X-Gm-Message-State: AB4q+uFV4Y5mKc2+bSfS4kzOy1GW52+pPsU8VgOw1y2UV2dPCBQZKmOy
	bgyXEyhLp8u5rulH23ghx9EN5hesNT3LnFA+Sq7eLsN+WFd2k/qaI0VzrMLMH/0zb491cWhSTG4
	Ffw4GJohYixnHk6M7bvgw9xRTQpEZkdsEJfdOSxqR5mSrS2eabUtzDH0RJrtPofNCQC7nooADFm
	nUZA1nb/vw+bCD36wf+olYTGQfS48QZkrIFUbbI15fea3zfsc=
X-Gm-Gg: AZFdTZe8Z7fG1n7+/xpM86bMaapLkPuuZCAmsKu+s6da7xGsvb4PE2Qbbmj5w7dbC5R
	n/rgwgOAtueYq6EsEhc51dJSqIqMMgZ7FkkLdka/XZLAMA/Qv3OmvZws9uht1fNBCSMwYAPI42G
	e8wfs4qd7jNfQiW3lfXhrf2DRQgcGaKEjjhfqdcFtvM8AomdtgVnaPZDGAuoogScIJOu/yvDWmz
	rpK7vDq8udRH+n2fCSpi9oCWflERfwoR1TIdOx8mtoVVyWnn9Gt4Kh9ITv94mGGjw5W0HtJj97/
	vWVD+Qm1uYfyR9Jnr/gE3fzeUdzOz7zGL41gaiC7QCYI/m5FG9WEY78JqR5d9d2gKmiJXM17+qj
	cEiTtYsSHUfPgaZ5R/tN2O9FCtxyAFVOc7SL+hRP4BBfAc5LigkUJ6nLsOyvJDNapa/QXqEK+Qf
	DltL1U1h+BtHtaIWTdn+Ow5g373bZcqB28gmHjjZGnGyM=
X-Received: by 2002:a05:6000:490b:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4d1ea1d6087mr31132904f8f.36.1796748077177;
        Tue, 08 Dec 2026 08:41:17 -0800 (PST)
X-Received: by 2002:a05:6000:490b:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4d1ea1d6087mr31132860f8f.36.1796748076679;
        Tue, 08 Dec 2026 08:41:16 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (188-142-154-113.pool.digikabel.hu. [188.142.154.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm113329f8f.19.2026.12.08.08.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:41:15 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH v2 1/4] fuse: don't allow changing the size of a DAX inode
Date: Tue,  8 Dec 2026 17:41:08 +0100
Message-ID: <20261208164113.1308905-2-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208164113.1308905-1-mszeredi@redhat.com>
References: <20261208164113.1308905-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 4gfVXbehPJh_Bhi4g3TJwYWTuphFFpAibt0R05H6kZ0_1796748077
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
the cached one, and from fuse_create_open() in the atomic O_TRUNC case.

Refuse the size change in the first two: extents can be neither added to
nor removed from an extent map, so a server changing the size of a dax
inode is a protocol violation.  Mark the inode bad, as is done for other
server errors.  In fuse_create_open() just fail the open, mirroring what
fuse_open() already does for O_TRUNC on a dax inode.

Only fuse_do_setattr() fails the operation itself with EIO.
fuse_change_attributes_i() returns void and is called from attribute
refresh paths (getattr, statx, revalidate, readdirplus, lookup) that have
no way to tell their caller that the update was refused, so there the size
update is only dropped and the inode marked bad: the operation in progress
still succeeds and the next one on that inode gets EIO.  Propagating the
error through all of those callers is not worth the complexity for a case
that only a buggy server can reach.

Virtiofs DAX inodes are affected by the same problem, but need a
different fix (fuse_vdax_break_layouts()), and are left alone here.

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/dir.c    | 14 +++++++++++---
 fs/fuse/fuse_i.h |  2 ++
 fs/fuse/inode.c  | 19 +++++++++++++++++++
 3 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index 76df2413ecdd..819072489016 100644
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
@@ -2298,8 +2300,14 @@ int fuse_do_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 				      fuse_get_cache_mask(inode), 0);
 	oldsize = inode->i_size;
 	/* see the comment in fuse_change_attributes() */
-	if (!is_wb || is_truncate)
+	if ((!is_wb || is_truncate) && oldsize != outarg.attr.size) {
+		if (!fuse_size_change_allowed(inode)) {
+			spin_unlock(&fi->lock);
+			err = -EIO;
+			goto error;
+		}
 		i_size_write(inode, outarg.attr.size);
+	}
 
 	if (is_truncate) {
 		/* NOTE: this may release/reacquire fi->lock */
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

