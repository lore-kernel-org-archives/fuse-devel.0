Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122744;
	b=5qxTM2TLjrUEPh22nxNYQOZzOVM2Iv3f9R+d9dCG0hse5gTinK5pWZjqWpDdFPwI9no8
	 comrHAUCtil4iqgvsciKd5qRJy9rX0CCiXKDrlbGaRVK3qDgAq6+NL9E5yQSdIDKqQthw
	 iwon7ANPNBCNr5fAPbUhrejQQOHcWXnF98QqVZNZ4y2YDhoruLqruWLriACARNIm815ei
	 oNodaJWJiaqVvuRMhGZrWuszr1PtktMkw/kLp0ZC55XSDOeDRJT9f/ra6U6GspAyWWoFb
	 IDHRsH+vFKzz2dzlknCnUggIMW6irjW8guTscFgPgRcRJqWdfBHdPmL7vDoUS3sDNSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122744;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=hoLoCywEjKsAGFH4/oL1SJ9AksF1s+WcvzVytXvtBpg=;
	b=0b4PXTNgdOk9d1Amhp5uieOY6Y33WxPRzrlNycU4gjp2GUYOnFjUFvkjAqV9Rrrv14KO
	 l2+EEngjEOVLsiBIktsa0EChzm8MckDmi+k6L/qbKZ73kfp1EHGuDqlf+rpheqKY2FSDK
	 ug4Hg3v88cFpN+hG5Iq7wm1B6s0uv3zCDMZwcyrPYCEwh5xZKGcDKFOJoLF2djs3472p5
	 HJfjTtglisRoSkUyf775eyC2SoYrG6+00Fmt3cc3o3avsntCQyk1bxsS+Zg5EyYG4h61A
	 MM+cu/cj9Ibe4ID4M5wVGTIQqua8O4xxCxpLZ88ouBYxf6gCQ11u4ks+/99104ydpZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jVvxg+VV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA1F606A31A
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jVvxg+VV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796122743;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hoLoCywEjKsAGFH4/oL1SJ9AksF1s+WcvzVytXvtBpg=;
	b=jVvxg+VV3XHz9FbvFr32Hjy/h1TvwrNzw25vd0mkBbRANKJWkFtRIOapG5xDE44gDREQb7
	z928wEzcvuCLe7Kd87OgxTqGeQ3sl/4NB1YaAJTF++CKweofr06k2T69eQrJx2QzlEenBg
	2wDFJ6oxTL4n0ICPvB7imSXRjUeb23A=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-594-oLD2ojQMP9iDV95L8f9RJA-1; Tue, 1 Dec 2026 10:59:01 +0000
X-MC-Unique: oLD2ojQMP9iDV95L8f9RJA-1
X-Mimecast-MFC-AGG-ID: oLD2ojQMP9iDV95L8f9RJA_1796122740
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a799d93bc3so5518299f8f.1
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 02:59:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122740; x=1796727540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoLoCywEjKsAGFH4/oL1SJ9AksF1s+WcvzVytXvtBpg=;
        b=JMbN74INx/JW0oTZ0lkk6zq3HPByf6FWBAxU4gqnDY8Pr4O8CXOzDFXMHcGtErm2Wj
         gEUdfhcm23tjWrOwfGrf0g2NiXn5NPAj6udT4vZgGpa8sMPt3h8jn6AiV3eGKGHFiv8p
         Sol6NP48sbuiKJ0eBwVOHC41h19KtZ3B4iHozzo4I0hUvpfRAKQ22TWwbFiu4FZBtzCI
         5mtQvbslnBNJYoqV2VbdqLY2kq23rcGSTcB1rmoDKHVNqTnNu3etzsNGqe96KWsnxl/6
         zFCnuLVTHj//LVqBmZh5BWlIlPsx2jNDjRfIpPRAZyRTGBH4eF/fs9oF/IMIEW93XMyM
         /kFQ==
X-Gm-Message-State: APuU4Z8UCn6TqYNOiSrXoYkXReAHW28z5zNkqLnQhwfmQ/PI9FWb0DTd
	xgewNgymKdBjKQ6oQ0EpGo4j+cFBRQIdMHUe19DAuqLVoCp6Mv7YKLqojvfJMvlvhYq+cSFtPjB
	ed5egQ4d8feIbcw0l0WRniSLPemOKvCUW3yfrndKLEAl6MOpOcySOwrIqeLaZN/Ml0bBOPWe7mw
	kl0A7GjDgcHf8hSnhfMiG2J7eDRQMqSqY6X4dz6kvFxRru4oQ=
X-Gm-Gg: AZFdTZektPA07b6M65qwu4PliXKaAC7Q577kxepGSxG9vPQohO2DAyCdKBd7jWhXmHB
	gNsEfLcvtMVcWpTB4An2cDDBDAc3oqDhFw4/heW4gCwQtpyPFQX1vFxERd4XPUhQlrfjiiCJuzC
	JejAD755cxwy34/6H0G33Rgy8/SzE8dYlCGuvWsJAEei+2ZoNHkvBihqx0jcfIPjUlg3sic5fF+
	E2c1PJWHxHTkd4LWTW9txZPttrd4U5vlDS3x3x4YL/aXiVDZ6qnou61gTF+V9AnGL8ME9+urUlu
	SIkvVjx6Ih47SkUYN4YVwlFyVFtjHbESf6z7zDpW0Rd9fzd4CgVbPgwbP/WPXvRnwHLyNzvWDfg
	h815dgIhn7UNLJdPAIYICOxKvFBTiKkWrThoKgKgX2OYQU/QQoCwfpfHO1rLZnuCAN20DPKt9i/
	icGGbPbmAeFlMt4XItISpKihQ60hA3vACGQCuOiwAv
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4b875e5306amr48959922f8f.0.1796122740279;
        Tue, 01 Dec 2026 02:59:00 -0800 (PST)
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4b875e5306amr48959875f8f.0.1796122739871;
        Tue, 01 Dec 2026 02:58:59 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (193-226-214-34.pool.digikabel.hu. [193.226.214.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm72464829f8f.20.2026.12.01.02.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:58:59 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev
Cc: Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH v3 4/5] fuse: don't take a lookup count on the root inode
Date: Tue,  1 Dec 2026 11:58:52 +0100
Message-ID: <20261201105855.430993-4-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: m4Va2Ze3Dof9UznDi42cgOdmp_lW7f-eqpe3ghQ-sUg_1796122740
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

The root inode is not obtained through a lookup, so the server holds no
lookup count for FUSE_ROOT_ID and must never be sent a FUSE_FORGET for
it.  fuse_iget() increments nlookup for every inode it instantiates,
though, leaving the root with a lookup count of one that does not
correspond to anything on the server side.

This is harmless today: the root inode is pinned by sb->s_root for the
lifetime of the mount, and the only eviction happens from
generic_shutdown_super(), which clears SB_ACTIVE before calling
evict_inodes(), so fuse_evict_inode() never acts on the count.  That
makes the invariant depend on eviction ordering rather than on anything
explicit, which is a trap for future changes to that logic.

Drop the bogus reference where it is taken, the same way
fuse_fill_super_submount() already does for the duplicate root of a
submount.

No functional change.

Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/inode.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 344fcb55a64b..7849cbbdcab6 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -1085,12 +1085,23 @@ dev_t fuse_conn_get_id(struct fuse_conn *fc)
 static struct inode *fuse_get_root_inode(struct super_block *sb, unsigned int mode)
 {
 	struct fuse_attr attr;
+	struct inode *inode;
+
 	memset(&attr, 0, sizeof(attr));
 
 	attr.mode = mode;
 	attr.ino = FUSE_ROOT_ID;
 	attr.nlink = 1;
-	return fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
+	inode = fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
+	/*
+	 * The root is not looked up, so the server holds no lookup count for
+	 * it and must never be sent a FUSE_FORGET for FUSE_ROOT_ID.
+	 * fuse_iget() incremented nlookup, though, so undo it here.
+	 */
+	if (inode)
+		get_fuse_inode(inode)->nlookup--;
+
+	return inode;
 }
 
 struct fuse_inode_handle {
-- 
2.56.1

