Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045337;
	b=HzLPkNe31gxuLk7Px9KbNIoEY47OnDrJF1E0lU5oeoW7fRdLWbCINKpSv9UfN1fVHMBu
	 8I/foRQ4MEdAYbXcvWNWrjz6fiqPVrJXDj/i7vArat8W9bdvp3Fp3JzdxUQLAOufU2D1U
	 Ju3thvVjUZLkeKuWXsi2Yl9F4w4JhEWmMa0/kMjT8KKRvYGR+cUn4M5SbxD6sYN9FIR82
	 7+RM7ybROcA0WS2k3IDda/VmruxfoOW/n1YmvyvOrNtRi2zPKC/+UPyxAdGVFDF1a0btZ
	 epW9rlvltXea3f6XbbHxzQMHHAWHWTfXuXiovecEoQXLlxJwNuZ5FfLR6Uh9dGU4tmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
	b=y0iuItTInsYbdiEcyNqgLL/C+CRf88Xt04cmXGXYS6/Grj7yfLUBq+Dhv9KT8ZIqAwuF
	 CfBlWnZNl1SAPm7yOIDNxGsL0aIN9S8j7UbftXuQC6rv5xNc7590G/Ly7HQOGAHPIb/jC
	 IfaJ60I1lkAMnzx/PGVCCsYK+WQmxDyU/EkN/2fAfT3eTMkGLUM6WYNPZ/G2zAmCKP26h
	 qDYCP17dAJsc+TMWyubQA78E11Q4syUwcZPtQtlIiFSjphabbNLTO25ZWAVZbbh1r5fo/
	 hhPYbzo7bh9tlbwW6QjWIeSXl1M4G2hsyp20JeKhV7QcM3JAXqaUNFAVBDX01W7RDEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH5YcUm1;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C489606A333
	for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 17:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C489606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kH5YcUm1
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso456172c88.0
        for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 09:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045336; x=1798650136; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
        b=kH5YcUm1s9FCUkgDl22DkIBSz6sJMPEOWux2OVjXyVJZf8S7TUkkXfAMg1DRSoX9x8
         0NzxsYMKtPrkFRKVxGnrCS2VomPjU6lXIG8gGUjkrNx1+BRc1wrPhMmn23ya114qGDUA
         0MkHp9mFKWK9qlEGBwuKL98sffNKEn49Z9AetbbPHBdOPUbig5BebgzAJpPcLLgef1ys
         S2/rO9gkYZZc5z4VkLDkbQJs/xx/orSaECD3jCkTc64QwwGel7Vvkwt31CcdECp+8CXB
         IJnW/+edHQ4GL96j6JuW2PHNloISzDBlFydHVC0/eqkPUeDGvbRfIV8P7u0iMpPZ7r/9
         3u3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045336; x=1798650136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkIJSS9MOyGTJ2pGx8IH+F935UnxZxGi7XDyi0v6/Vk=;
        b=wIW0iMCwOfXchHxeI7KnlXeVLc3rX5iUYxLOhVyGRGrl9AyhhThGzLrnzD6b1sNLiU
         W3DYGPekuStM3MsBDozYvXjWnR0Enp6dzrd/syHjAMt3hx/ZHnIrDERLG5ffA53Xi2aZ
         T9jTh5Q6zeEtDye32UOLxPiYWW2wRi2K7xq4rF+U0m54pMsEp0J1QbvtMPcNvtljXAkx
         lgKlsEnjX67ll/L6XBxOBnx5MLkJxBcCtVstXrY7iB8hp0xQEJxrL0k4xaWfsKeuwL2+
         CH2fVBKn5tYMSJOiqdzocYdgWVOz4HasUmt3nxlCnt9/0UhTgLvLC+Q78eYy26O8dRBD
         RkRw==
X-Forwarded-Encrypted: i=1; AL+hErFRA1UVtDaEyOHP1+WmjE9dNqR5MlzlIeLUCSOD/VK4mMYiYdCFKsR3IZlyy+vEU0lI6reaXnLjZ/OM@lists.linux.dev
X-Gm-Message-State: AB4q+uEltnyOzWFCA7Ta1ZdbXnffZSPtXJAlPU8Vh8QtGrDl1eKOTgT+
	IE96LMeDRC1tQo5ZGaxFspmuUW/bm2uDoB6mjq9KE49ToRX9oJXACo3/
X-Gm-Gg: AZFdTZc7NnElF7GpYVfUDqNwHZmNUkBEIcS1BqTw22TT8MmWlZI9eQTUVr7ghSgERKu
	ct6+Y+a5HbRPgU+g69yC7OaUaZ1lF1sr9mm6dHEWZbx8UgexlkSQ7rzQ3d3aVD7nj4ivTzFdYN1
	liP11Uycaxi//29ZcC9p52xHbdtY0gWq2LDCWkmpgodXaLAyfWwiMaKJiErbmz9RMNS8p5ZqXqQ
	m675WDaKWtqeULQ6erdVNUQm0DtjtPbDdTVLA46Of7e7Ccf5YhXjtSaBWL8ugKzBzJFd838U5BD
	bqYQkLfZjTJ4uCPp1iLM06x8YxvcpkTv77gsRmlR6Gw9FypAZ4F8t08+zWepRlNXhARFnZ3Ej3l
	NmYYf+ZbLNbaMkEisA9+b1F9JWyVQ4nIWgtQZPV+1BSS3QKgAd4VDk1oQaYgB4DVxvku9SxbGxa
	iFG5aD04YrDaOVNbc7ghRdicr4R9mj1aPVO6jq16Lr83J6zH5b2I65uSkksEVfP/z21a73rMLnx
	KDn2fY/udI3+oS/5R75HxA0eI1WaKd90aftTybLO0Lw9FfB0+KKVfNcjSB/VHSmtN6fyV2eN02h
	rpLG8QHoXt7fc6AF2iysJvOwksPKa0ZuvP36CL5IK88QkFy/XvPg2avEhhfsuvXdUxQFBFK5q+m
	H6ZYGwbGU2Pwcyak5kJIUSmlPlcS7q9WcUdn7
X-Received: by 2002:a05:7022:b186:10b0:1b7:7637:2513 with SMTP id a92af1059eb24-1c9b818857cmr5863874c88.13.1798045336522;
        Wed, 23 Dec 2026 09:02:16 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43745121c88.5.2026.12.23.09.02.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:16 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	fuse-devel@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	John Groves <jgroves@micron.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 01:02:11 +0800
Message-ID: <20261223170211.76356-1-zhuruofan.zrf@alibaba-inc.com>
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

When a fsdev DAX device is unbound, kill_dax() notifies the FUSE holder
with MF_MEM_PRE_REMOVE.  fuse_dax_notify_failure() only records
dax_error, while the vmemmap pages backing the device are freed.  DAX
entries left in an extent-map inode's address_space are invalidated
later from fuse_evict_inode() via dax_break_layout_final(), which walks
them with dax_to_folio()/pfn_to_page() and faults on the released
vmemmap.

Add dax_zap_mapping_range() to drop DAX entries without dereferencing
their pages.  Keep DAX backings referenced on the inode after the last
passthrough open until eviction so that fuse_evict_inode() can check
whether the backing's dax device is still alive.  If it is not, use
dax_zap_mapping_range() instead of dax_break_layout_final().  New faults
and I/O are already rejected via dax_error.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c            | 33 +++++++++++++++++++++++++++++++++
 fs/fuse/ext_map.c   | 32 ++++++++++++++++++++++++++++++++
 fs/fuse/fuse_i.h    |  6 ++++++
 fs/fuse/inode.c     |  9 +++++++--
 fs/fuse/iomode.c    | 12 +++++++++++-
 include/linux/dax.h |  7 +++++++
 6 files changed, 96 insertions(+), 3 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..259c895 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -945,6 +945,39 @@ void dax_delete_mapping_range(struct address_space *mapping,
 }
 EXPORT_SYMBOL_GPL(dax_delete_mapping_range);
 
+/*
+ * Remove DAX entries from @mapping without dereferencing the pages they
+ * point to.  This is used when the backing dax device has already been
+ * torn down and its vmemmap may no longer be valid.
+ */
+void dax_zap_mapping_range(struct address_space *mapping,
+			   loff_t start, loff_t end)
+{
+	void *entry;
+	pgoff_t start_idx = start >> PAGE_SHIFT;
+	pgoff_t end_idx;
+	XA_STATE(xas, &mapping->i_pages, start_idx);
+
+	if (end == LLONG_MAX)
+		end_idx = ULONG_MAX;
+	else
+		end_idx = end >> PAGE_SHIFT;
+
+	xas_lock_irq(&xas);
+	xas_for_each(&xas, entry, end_idx) {
+		if (!xa_is_value(entry))
+			continue;
+		entry = wait_entry_unlocked_exclusive(&xas, entry);
+		if (!entry)
+			continue;
+		xas_store(&xas, NULL);
+		mapping->nrpages -= 1UL << dax_entry_order(entry);
+		put_unlocked_entry(&xas, entry, WAKE_ALL);
+	}
+	xas_unlock_irq(&xas);
+}
+EXPORT_SYMBOL_GPL(dax_zap_mapping_range);
+
 static int wait_page_idle(struct page *page,
 			void (cb)(struct inode *),
 			struct inode *inode)
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..03b2e4f 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -327,6 +327,38 @@ bool fuse_ext_map_is_dax(struct fuse_backing *fb)
 	return fb->extents[0].backing->type == FUSE_BACKING_DAXDEV;
 }
 
+bool fuse_backing_has_dead_dax(struct fuse_backing *fb)
+{
+	unsigned int i;
+	bool dead = false;
+	int id;
+
+	if (!fb)
+		return false;
+
+	id = dax_read_lock();
+	switch (fb->type) {
+	case FUSE_BACKING_DAXDEV:
+		dead = !dax_alive(fb->dax_dev);
+		break;
+	case FUSE_BACKING_EXTMAP:
+		for (i = 0; i < fb->nr_extents; i++) {
+			struct fuse_backing *ext_fb = fb->extents[i].backing;
+
+			if (!dax_alive(ext_fb->dax_dev)) {
+				dead = true;
+				break;
+			}
+		}
+		break;
+	default:
+		break;
+	}
+	dax_read_unlock(id);
+
+	return dead;
+}
+
 int fuse_ext_map_populate(struct fuse_conn *fc, struct fuse_notify_backing_map_out *arg,
 			  struct fuse_extent *ext)
 {
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f2acbe4..8098834 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1347,11 +1347,17 @@ void fuse_file_release(struct inode *inode, struct fuse_file *ff,
 /* backing.c */
 #ifdef CONFIG_FUSE_PASSTHROUGH
 void fuse_backing_put(struct fuse_backing *fb);
+bool fuse_backing_has_dead_dax(struct fuse_backing *fb);
 #else
 
 static inline void fuse_backing_put(struct fuse_backing *fb)
 {
 }
+
+static inline bool fuse_backing_has_dead_dax(struct fuse_backing *fb)
+{
+	return false;
+}
 #endif
 
 struct fuse_backing *fuse_backing_lookup(struct fuse_conn *fc, u64 backing_id);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 98af2bb..f9a0023 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -146,8 +146,13 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_is_dirty(inode, false));
 
-	if (IS_DAX(inode))
-		dax_break_layout_final(inode);
+	if (IS_DAX(inode)) {
+		if (FUSE_IS_EXTMAP_DAX(inode) &&
+		    fuse_backing_has_dead_dax(fuse_inode_backing(fi)))
+			dax_zap_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		else
+			dax_break_layout_final(inode);
+	}
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index a571d54..6e99daa 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -134,7 +134,17 @@ void fuse_inode_uncached_io_end(struct fuse_inode *fi)
 	fi->iocachectr++;
 	if (!fi->iocachectr) {
 		wake_up(&fi->direct_io_waitq);
-		oldfb = fuse_inode_backing_set(fi, NULL);
+		oldfb = fuse_inode_backing(fi);
+		/*
+		 * Keep DAX backings pinned until inode eviction so
+		 * fuse_evict_inode() can check whether the dax device was
+		 * torn down before touching DAX entries.
+		 */
+		if (oldfb && (!IS_ENABLED(CONFIG_FUSE_PASSTHROUGH) ||
+			      !fuse_backing_is_dax(oldfb)))
+			oldfb = fuse_inode_backing_set(fi, NULL);
+		else
+			oldfb = NULL;
 	}
 	spin_unlock(&fi->lock);
 	if (oldfb)
diff --git a/include/linux/dax.h b/include/linux/dax.h
index 2e0797e..381e08b 100644
--- a/include/linux/dax.h
+++ b/include/linux/dax.h
@@ -233,6 +233,11 @@ static inline int __must_check dax_break_layout(struct inode *inode,
 static inline void dax_break_layout_final(struct inode *inode)
 {
 }
+
+static inline void dax_zap_mapping_range(struct address_space *mapping,
+					 loff_t start, loff_t end)
+{
+}
 #endif
 
 bool dax_alive(struct dax_device *dax_dev);
@@ -260,6 +265,8 @@ vm_fault_t dax_finish_sync_fault(struct vm_fault *vmf,
 int dax_delete_mapping_entry(struct address_space *mapping, pgoff_t index);
 void dax_delete_mapping_range(struct address_space *mapping,
 				loff_t start, loff_t end);
+void dax_zap_mapping_range(struct address_space *mapping,
+			   loff_t start, loff_t end);
 int dax_invalidate_mapping_entry_sync(struct address_space *mapping,
 				      pgoff_t index);
 int __must_check dax_break_layout(struct inode *inode, loff_t start,
-- 
2.50.1 (Apple Git-155)

