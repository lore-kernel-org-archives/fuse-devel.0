Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079638;
	b=djLC1gJbEoOScoT/dDhetvvHdsIX4YA3VUOIp22UDFBLwWtRjhk8ELFg4y4xX0cva+Y3
	 2sfb8ZZfK8ZogvA3GkEceikph+xiJ+q6bFzHagp/0Rh++vx0e+fl/GuEqx/c2rw4Xj8AI
	 O3iueo5+xRq4/rTAR3jBFmHv8XzOgpweaGei/6mH8e2QR49NUQyKccwL42loH621mpcqT
	 DX/sQYNQdVCghq2oyOqWyWkvjHAvgIG5TVYxPwzG1N4XoejC62C/moPrPfCs/BhZHwlBr
	 3ggv8w4diQneEy6LWJYRQ7IAOg28oxolI1E0Qw+amAOg7jMg1xr2hwHSeubim4bmwvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eWsKD+R69z0aQYoKoo3nyfcC24crfY9XPJesgOX8UFk=;
	b=pqae4XB7oFtgiecqAQQrMTLHeglBWc29mkGpNEJZgGzT5sMTPM41hAWwdBVlx4ww32Ag
	 Q8t9fs6S7fu8RuERbBXZDWiqpYoE1KXrNJGo/nIE/irdIQobOzVx6Jr4eR2uaAWLfSek+
	 tRQ/Szc+WuztDMaIzbKWnoqSZEvjHQEKR+llgVu3d220jXuuSzPKPRSOqs1zK571JlJ5q
	 booOKW991LZMhrx2Fe6Z3C9sKjmfkIGAiLa0sDrk3cJKIbYlcCZASudgRJZz6v013a1II
	 apTwM3NwcxGE/JFPL+2d5jUSzWBFgUk7SF0xP9mei+pLA/usoBqsKfgNU7TtxOpj8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTqFtfNH;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E72606A334
	for <fuse-devel@lists.linux.dev>; Thu, 24 Dec 2026 02:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E72606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTqFtfNH
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38abd922fc3so3822500eec.0
        for <fuse-devel@lists.linux.dev>; Wed, 23 Dec 2026 18:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079637; x=1798684437; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eWsKD+R69z0aQYoKoo3nyfcC24crfY9XPJesgOX8UFk=;
        b=eTqFtfNHw5jDueqfgM9Tqs1hDrLPIeS1AElnGHdg3RviOBF3Xu22IzH0/hntmUBPif
         EOS14HuqBJUO5q+CucVHqznO+UlkNPum2gtLFuMZMxI49kN4uGRg+8n5c3qgfCuDXGsT
         wk3IttEadE9pkHed7jbES9eXmWdwp//J1P8do21z1kqxHLR55+PflceifNOY2VkKMC6V
         CoiEzYlb8VI0QiYSUCU5BMUw4JDLfeyGf6s6CQKaloIDPAHoUPHrXerHScU4nx0xb2hd
         YKlPGkvgxaCXv0mKvWyHruRv57CiRKJJ29EijDxKYWfIlAscP69b3tpR7/3OEndbCHtG
         aTWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079637; x=1798684437;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWsKD+R69z0aQYoKoo3nyfcC24crfY9XPJesgOX8UFk=;
        b=C9Kjx2Y/FygOXrvwz5VyhhfB4xSVh6BJQHYbHoBMgPZEOdnHXJuzl8zh+G4vxgqTGy
         tpq62xyWdVLOO1Dlq3JwrWxQEVVUOX3yattH6IlZa1klD9vy1l7qxxMBScMT7zzUkvA+
         iFBiCe+OVlXStcfwZQmyAMWmPxbNAxkRre66oI2Se7GxKq2ehukaOnyI6EO4ih3YT+NN
         GRaGuAURlIP3ltH3Gw2VwSn5+yYX91+f2iHuivtkNq6DtSEk14uXRl175GhwpvZmk9a1
         gFJqVaVjtjM2GtmaRZTBPGI6uHMxiQR6ebubAc72eUDtinVoKzcleD8lLEu4od0vkzF4
         BWtA==
X-Forwarded-Encrypted: i=1; AL+hErFI+DhEKXXHFOZtcfCXyk0wf676i1Ak4y77FeCI2CQAqVnD8x7s43kjrbdI2Kf6JmXhgc3j4gojvUZJ@lists.linux.dev
X-Gm-Message-State: AB4q+uFXOzoYGjqVcSjNuE1kEvdjWzM9YatAjc1xKU/+LBRvbLWHfPWo
	xEHGfS2rYc7VLEI4EyiIkHtr8XXglIlslNbptHkb2HoCPcrZTTuOzXPK
X-Gm-Gg: AZFdTZe5w9T2S8BQWeoeRFlriwxQ7JtQwSZdDvSYfWwl2u3wUIs891QCh6Oxqz6Do/c
	w7XvLvI7uo9n6kEEeiFTTxyijf00VFE5Wci8uXXwLTM37K8gr6ok4MAAOdYs+VrbQZCSrmZxJvQ
	CkXf7AtaA1mGr6r81uQrBDfKJC0YNgEugWi8t5OQtuuyvCSHqu8lbt8U9wo83M1t6UjZG7M72Jd
	2fmuckSBYEEh94mSlgdHv57Mt6uolla6i9rSIIzrNUG0u8xp5694OEUncA/ODiBdmLI+gpuRSl7
	tXSjqjM1MjsiaNz3i+WWUKfnDey9M7b16tubESg2z7PnQ19m9kVDSGK8+XrKZAnx53z9h50oq6H
	PghKKtsV+CPfcaeilh3AlOdoBbUDnE5Il67pt8XqLGypQmAi5oR2MH/cHhmm89CiAFfogLLuIGP
	6UohJes+UJk5NfxrYRqS6RabAkjaskligIZbfu5RbuVkWmtuNXs2dNu9j9jXppz8Y/lwAU2kAMr
	iv/ZKYWQqRTCuE9SMcpYHLUBHcdei11rvdFvsvQZmSuOYIOvJOHNvh+Djb6hFk/0mHXnzejE/zp
	aRD6rUk3lY5hr78MhVl26FzM2sesj4yKdkKHlyoTdFXOQXVaq41cB/LxN7FPIhHUC7E5U3H9XFI
	o2vaTlpvkDRFCnHcsSOwWo1MTcezmXISWSiGD
X-Received: by 2002:a05:7300:1157:10b0:38d:1dbc:97ef with SMTP id 5a478bee46e88-38d1dbcad07mr687458eec.16.1798079637083;
        Wed, 23 Dec 2026 18:33:57 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm1352653eec.12.2026.12.23.18.33.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:33:56 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	fuse-devel@lists.linux.dev
Cc: Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	John Groves <jgroves@micron.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] fuse: avoid touching torn-down DAX pages on inode eviction
Date: Thu, 24 Dec 2026 10:33:52 +0800
Message-ID: <20261224023352.97985-1-zhuruofan.zrf@alibaba-inc.com>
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
with MF_MEM_PRE_REMOVE, while the vmemmap pages backing the device are
freed.  DAX entries left in an extent-map inode's address_space are
invalidated later from fuse_evict_inode() via dax_break_layout_final(),
which walks them with dax_to_folio()/pfn_to_page() and faults on the
released vmemmap.

Make dax_break_layout_final() take a live dev_pagemap reference before
dereferencing each DAX entry's folio.  The reference keeps the vmemmap
mapped while the page is inspected or waited for.  If the pagemap is gone
or starts dying, remove the stale entry without touching its page.  Each
entry is classified from its own page's pagemap, so cyclic extent maps
with a mix of live and dead devices only drop entries whose device is
gone, and a live device that reported a hardware memory error is still
disassociated normally.

Waiting for pinned pages uses a timeout and does not hold dax_srcu, so a
pinned page cannot block kill_dax()'s synchronize_srcu() for any DAX
device, and the pagemap reference is dropped as soon as the device starts
tearing down.  Annotate the concurrent FUSE dax_error accesses with
READ_ONCE() and WRITE_ONCE().

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/dax.c          | 107 +++++++++++++++++++++++++++++++++++++++-------
 fs/fuse/backing.c |   2 +-
 fs/fuse/ext_map.c |   2 +-
 3 files changed, 94 insertions(+), 17 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7..41b0284 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -21,6 +21,7 @@
 #include <linux/vmstat.h>
 #include <linux/sizes.h>
 #include <linux/mmu_notifier.h>
+#include <linux/memremap.h>
 #include <linux/iomap.h>
 #include <linux/rmap.h>
 #include <linux/pgalloc.h>
@@ -953,11 +954,10 @@ static int wait_page_idle(struct page *page,
 				TASK_INTERRUPTIBLE, 0, 0, cb(inode));
 }
 
-static void wait_page_idle_uninterruptible(struct page *page,
-					struct inode *inode)
+static bool dax_page_idle_or_dying(struct page *page,
+				   struct dev_pagemap *pgmap)
 {
-	___wait_var_event(page, dax_page_is_idle(page),
-			TASK_UNINTERRUPTIBLE, 0, 0, schedule());
+	return dax_page_is_idle(page) || percpu_ref_is_dying(&pgmap->ref);
 }
 
 /*
@@ -995,24 +995,101 @@ int dax_break_layout(struct inode *inode, loff_t start, loff_t end,
 }
 EXPORT_SYMBOL_GPL(dax_break_layout);
 
+/*
+ * Remove all DAX entries from @mapping, waiting for pinned pages to become
+ * idle.
+ *
+ * A backing DAX device may have been torn down before the inode is evicted,
+ * in which case its vmemmap is gone and the pages must not be dereferenced.
+ * Take a live dev_pagemap reference before looking at a folio: that keeps
+ * the vmemmap alive, and entries whose pagemap is already dead or dying are
+ * removed without touching the page.
+ */
 void dax_break_layout_final(struct inode *inode)
 {
-	struct page *page;
+	struct address_space *mapping = inode->i_mapping;
+	pgoff_t index = 0;
 
-	if (!dax_mapping(inode->i_mapping))
+	if (!dax_mapping(mapping))
 		return;
 
-	do {
-		page = dax_layout_busy_page_range(inode->i_mapping, 0,
-						LLONG_MAX);
-		if (!page)
-			break;
+	unmap_mapping_pages(mapping, 0, 0, 0);
 
-		wait_page_idle_uninterruptible(page, inode);
-	} while (true);
+	for (;;) {
+		XA_STATE(xas, &mapping->i_pages, index);
+		struct page *busy_page = NULL;
+		struct dev_pagemap *busy_pgmap = NULL;
+		pgoff_t busy_index = 0;
+		unsigned int scanned = 0;
+		void *entry;
 
-	if (!page)
-		dax_delete_mapping_range(inode->i_mapping, 0, LLONG_MAX);
+		xas_lock_irq(&xas);
+		xas_for_each(&xas, entry, ULONG_MAX) {
+			struct dev_pagemap *pgmap = NULL;
+			struct folio *folio;
+			unsigned int order;
+
+			if (WARN_ON_ONCE(!xa_is_value(entry)))
+				continue;
+			entry = wait_entry_unlocked_exclusive(&xas, entry);
+			if (!entry)
+				continue;
+			order = dax_entry_order(entry);
+
+			if (!dax_is_zero_entry(entry) &&
+			    !dax_is_empty_entry(entry)) {
+				pgmap = get_dev_pagemap(dax_to_pfn(entry));
+				if (pgmap) {
+					folio = dax_to_folio(entry);
+					if (folio_ref_count(folio) -
+					    folio_mapcount(folio)) {
+						busy_page = &folio->page;
+						busy_pgmap = pgmap;
+						busy_index = xas.xa_index;
+						put_unlocked_entry(&xas, entry,
+								   WAKE_NEXT);
+						break;
+					}
+					dax_disassociate_entry(entry, mapping,
+							       true);
+				}
+				/*
+				 * If the pagemap is gone or dying, its pages may
+				 * already be unmapped: drop the stale entry without
+				 * dereferencing the page.
+				 */
+			}
+
+			xas_store(&xas, NULL);
+			mapping->nrpages -= 1UL << order;
+			put_unlocked_entry(&xas, entry, WAKE_ALL);
+			if (pgmap)
+				put_dev_pagemap(pgmap);
+
+			if (++scanned % XA_CHECK_SCHED)
+				continue;
+			xas_pause(&xas);
+			xas_unlock_irq(&xas);
+			cond_resched();
+			xas_lock_irq(&xas);
+		}
+		xas_unlock_irq(&xas);
+
+		if (!busy_page)
+			break;
+
+		/*
+		 * Do not hold dax_srcu while waiting: kill_dax() synchronizes the
+		 * global SRCU and must not block on a pinned page.  The pagemap
+		 * reference keeps the vmemmap mapped while we sleep; the timeout
+		 * lets us notice when the pagemap starts dying.
+		 */
+		wait_var_event_timeout(busy_page,
+				       dax_page_idle_or_dying(busy_page, busy_pgmap),
+				       HZ / 10);
+		put_dev_pagemap(busy_pgmap);
+		index = busy_index;
+	}
 }
 EXPORT_SYMBOL_GPL(dax_break_layout_final);
 
diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 7d01990..288234e 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -120,7 +120,7 @@ static int fuse_dax_notify_failure(struct dax_device *daxdev, u64 offset, u64 le
 
 	fb = dax_holder(daxdev);
 	if (fb)
-		fb->dax_error = true;
+		WRITE_ONCE(fb->dax_error, true);
 
 	return 0;
 }
diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 0c55440..25749a1 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -186,7 +186,7 @@ static int fuse_ext_map_iomap_begin(struct inode *inode, loff_t offset, loff_t l
 	if (WARN_ON(fie->backing->type != FUSE_BACKING_DAXDEV))
 		return fuse_EIO("wrong type backing for extent");
 
-	if (fie->backing->dax_error) {
+	if (READ_ONCE(fie->backing->dax_error)) {
 		fuse_make_bad(inode);
 		return fuse_EIO("dax error");
 	}
-- 
2.50.1 (Apple Git-155)

