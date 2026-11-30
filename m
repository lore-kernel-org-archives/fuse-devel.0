Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049463;
	b=NkDh9LdZC6/ZhgouzBSMiBr/cGb8WqFSnizys7D+JBiMGkyg6A+VvlvrcB3CB510eYdt
	 qqjtxy2vLkuaIq987mV07tO8pv6w1R9wMOprnGcUSATPDpia5Z2MNjtcu4ctSKE1XIZK0
	 bAz9WE6TJoW961BDNspyEU3kIozbxZWKyeQYYgZ0RHH/BkhePm2dUBXpIu2k0dkH6t1gU
	 jm3MSm8RtQVanuR94nJs32msv93ofEhecZCF8f6h4lPiShWIEBIMylKIWHV1SWLwdsXoS
	 mtxkutLP4WnRdQ/W9K8nnMtE9Rz2aipecpd6VlwWBLbSKgwRAftzwuZZTGIFx4ZM1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049463;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=TDy8Tc7Iea+fEMov5PKxcIRAqUaHvg+tY+kOpYhBUi4=;
	b=jSiJCe8KJbGCErcpzABo26vBi/GoGgFVpy0A1PQ8sIyc6f7FN0Kexmd0vN8VOPsM0O+W
	 x3yv/GXEy2QuNSHyduSk98ysq305PTYhVwEO43Yvj6OIj99WR9DD/aOOuoNbfJ8BdvI1x
	 me2BXafqD74q4rE4jafJhh2JTQedg+g+VGXVlbhpYETdgcuIFpaP0kfA9LwAwGhKzrxkl
	 MHW1RBO7Q2mTwyVWrqeOvdNcUwMfCvC1EnqESnNZoqI49hosr71P4EQSNe8euRGVfQZn8
	 lCz8RQTJteuz4djSh4RlvhbW1XoHD++JxW2cDAU0qFtWem1A5SGxA/CBNkuQf2BjCzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FV86+itk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4126A606A333
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4126A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FV86+itk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796049455;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TDy8Tc7Iea+fEMov5PKxcIRAqUaHvg+tY+kOpYhBUi4=;
	b=FV86+itkckiGLN4u47dDsgj13gNr+qZHBibo3j60QVCZtEhH1Cttd+Ubtru8lvOTuIOrcY
	JjCPkOUiIWldpJxpddY078FzXzk6C+gQv2O2fPqqwCMmsqFUvinljzD5T8s41OfmmqUANq
	erDJLQXFNOdWL/phfl1FWZCNpgn3egs=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-639-kKwi53YSNSKMI8o11EtgWQ-1; Mon, 30 Nov 2026 14:37:33 +0000
X-MC-Unique: kKwi53YSNSKMI8o11EtgWQ-1
X-Mimecast-MFC-AGG-ID: kKwi53YSNSKMI8o11EtgWQ_1796049451
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4915ba023d4so6829508f8f.0
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 06:37:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049451; x=1796654251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDy8Tc7Iea+fEMov5PKxcIRAqUaHvg+tY+kOpYhBUi4=;
        b=bWV7sVN19mI2XuTPobwi/oryPhvswXzU5np5O9Zx4tg5SA1B+KI2jRc/23BQbh3qyD
         5TbQcV9qkoeUc0rSeehizjVw+MXs5pqJ9N2lptSxLyhbcVaf/bSVYIxLgx7XOPa77pen
         ZSzrFu8dLazphFLCfVBkCDy8gkiXSemIe9IeKuyfKwutcAeTPP8lpkK+TaO3rfzs/GaI
         JaQxh2z+wWnQs4ZwSYXaSNBxqmyefslwLNZMm+MRUNDSfqnrSY2/MjRCWELiepwuAChZ
         0rT8XaC2GrN7mnoG2KWeaFcGwjSuuBN5Xr3NLxIP6KW32X1HZCvIKVrqzLeO3UipvrBq
         Jeyw==
X-Gm-Message-State: APuU4Z+T0UJ86I1FoSyiVcHh2k7sKiZG/cO7O+z0uP3sdNhYedgq2MgA
	fN99m6ULtRO2SvgMFtwETu8/VuwPeH0eI53GHO3MPh5V90J29xSCV2X1JsI5zfMZAUYq5jlVxnS
	NST4nMTny6JRMpyFR8jDJZLOnaFsrNH1u07HC7Hg22vppOG61HL7UXMFV5A2h+NF72fkRVk6xqs
	KMfV4V7MW6cCT0KI0CgpqIinbzIYx1hkVOi700zsYh3kQNdAM=
X-Gm-Gg: AZFdTZe/D8Csk5jrW9F06mchfwObGFhnDl5JYQp0P5URITC6L/P3JoX+w0Og1jSpiiA
	6v5Nq5FWwsCaZlF+YsWfTyUUyFn4fPvO4U6NuMW0e2wbhHgXX1jeMD5n7YbY+1xHUffF9OL8oWm
	ZZehRI8rCUWqFCJ914bDcG1vzrl8jFy5kNlq+e2dYfOGNTcba/KtAl5zu4+bb5WkZIHrqNYCWjL
	vYtCmCw+Txh9sdzKpaZ638bCS+9CwX4ooct8zpmYIY7PUubFsJq3B920WHRc/kIhgZOixVWmHpn
	yKl+BQy/hSABc5XRx4bYBjFKMuxiGo4pnwAmIVs46G9ZuHWy+bp9LWiGImgMcRL84Ye54vmL4Wv
	n8KmCJsRDYExy4FlVMzpgoN73ndnMG+H/SZgjQuKafthGPmUdr6K7W8yNsjS21y9k712c7cqWZ0
	utCy1mMT4ZFgNDqVVyObZZdZ7TB9OpzYOuSPcDsGYk
X-Received: by 2002:a5d:64c8:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4abaab633c7mr72289205f8f.1.1796049450993;
        Mon, 30 Nov 2026 06:37:30 -0800 (PST)
X-Received: by 2002:a5d:64c8:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4abaab633c7mr72289148f8f.1.1796049450540;
        Mon, 30 Nov 2026 06:37:30 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (193-226-214-34.pool.digikabel.hu. [193.226.214.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm62452044f8f.36.2026.11.30.06.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:37:29 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev
Cc: Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH v2 1/4] virtiofs: fix DAX range leak on unmount
Date: Mon, 30 Nov 2026 15:37:17 +0100
Message-ID: <20261130143728.326871-1-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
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
X-Mimecast-MFC-PROC-ID: dHA45KQMM1PPKoRaxv0IaH1CkAyGeKUwjV2gwPlpqo8_1796049451
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
so at unmount time fuse_evict_inode() skipped fuse_vdax_inode_cleanup()
for every remaining inode.  The DAX ranges owned by those inodes stay on
fc->vdax->busy_ranges instead of being returned to the free pool, and
fuse_vdax_conn_free() only frees free_ranges before kfree()ing the
connection, so the busy fuse_dax_mapping objects are leaked.  Nothing
warns about it: fuse_free_inode() kfree()s fi->vdax without checking
that the interval tree is empty.

Call fuse_vdax_inode_cleanup() regardless of SB_ACTIVE.  That is what
virtio_fs_conn_destroy() has always assumed ("Soon evict_inodes() will
be called which will free all memory ranges belonging to all inodes").
Unlike the FORGET in the same block, which is pointless once DESTROY has
been sent, the DAX cleanup is the only thing there that owns memory.

On a full unmount virtio_fs_conn_destroy() has already run by the time
evict_inodes() is called, so the FUSE_REMOVEMAPPING requests sent by
fuse_vdax_inode_cleanup() fail with -ENOTCONN, which
inode_reclaim_dmap_range() ignores.  On a submount unmount the
connection is still alive and those requests are both valid and needed.

Fixes: c2d0ad00d948 ("virtiofs: implement dax read/write operations")
Cc: <stable@vger.kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3b38f8c0-5e4a-4c21-87a6-4f96cc3cf147
Reviewed-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 20fbc99f3590..344fcb55a64b 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -150,11 +150,16 @@ static void fuse_evict_inode(struct inode *inode)
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
+	/*
+	 * Must be done unconditionally: the DAX ranges owned by this inode
+	 * are freed nowhere else, so skipping this on an inactive
+	 * superblock would leak them.
+	 */
+	if (FUSE_IS_VDAX(inode))
+		fuse_vdax_inode_cleanup(inode);
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_VDAX(inode))
-			fuse_vdax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
 					       fi->nlookup);
-- 
2.56.1

