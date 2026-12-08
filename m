Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748082;
	b=zHdOpni9iwUdZTsfRRazyRNgAubMbk9iAotf4DnHKlksJ1YT77UNPvFsSvSk9759kTgp
	 D/RCk222/3zePML3/Lmbqph3rqlZWoy5T2VEyNDjLThGG9H4kC4D078S5go8KFSQN8TUq
	 s5Y2ZVdUzOguaWISDP1KxymrFqkELnP/42mDf7rmmLvrqqEA+hjtqcPQymAl5i72woVgF
	 Fx4jXuvOxeJMQ0HOsVVCsdX+orBbhy7jKZcBVuqXR5kx+rNygYGC8bCf0xHooFX3wwFI6
	 nD12guBq7fWoKfwML6yf0rQRjbhzcYb9VA7wLIpm7GzlTt1NSR3iQg/nh3AF6weVGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748082;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=ncEg/QGRG5MmhC7Pk4nFLeVAG1OlwdJx1IiuD8INOfc=;
	b=4U8eoJiOv6vyKvqEnBFOAb7aCiQ4EuWiT6Urf+UBpo2LeRr36d+JA83UTU9niDXMbBdm
	 2VisI61BIBqe5bgYrAPrF4TcM14Kjk+w7hu47hnEuPRYCKa3cNvU0+9LCdVK17uaaXN7r
	 qYsNYtFkID6we+ZWqYWiILsmg4+iiQ964wcc1VCDkT4d1356on393b7RJfTvBVqXgyt3x
	 zziK7VsCF6j677rhQSTigrRJvUdWbyp9BBjmSqoyaXx2+axzTWmTfMoq4YiZuRqkpDqIB
	 sW9DHV5QRg5LSF6pkjhAR+tNmITiPozWZ8Vs4ZttfHBq9DVSPSGJ+JEpcVbfTT+Aciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eceGG1oL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696FE606A682
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 16:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696FE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eceGG1oL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796748082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ncEg/QGRG5MmhC7Pk4nFLeVAG1OlwdJx1IiuD8INOfc=;
	b=eceGG1oLhpICYtTyNtLm9ojaG8o68KVp4xyoiRcu7e06r7UcFMnifAHCDr9bc2oGNKqea7
	U00ssfuOd9jX2j00iNW/0wAYj8fRsCqF/lkREMBkKfAXHuI6m2vcqFIyRgffsur7CxFi1m
	LQonrufZPosuFLwKrmZSCdwLqSCFt/o=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-488-W7EXDLXzMymbDCehlnXoYA-1; Tue, 8 Dec 2026 16:41:19 +0000
X-MC-Unique: W7EXDLXzMymbDCehlnXoYA-1
X-Mimecast-MFC-AGG-ID: W7EXDLXzMymbDCehlnXoYA_1796748078
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a82fb7e71eso35035f8f.0
        for <fuse-devel@lists.linux.dev>; Tue, 08 Dec 2026 08:41:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748078; x=1797352878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncEg/QGRG5MmhC7Pk4nFLeVAG1OlwdJx1IiuD8INOfc=;
        b=0mZ7rLvz7iuUm3a8qpQBUToU6Occ3AYVsVfQ32ic3fB7l+hLKlPPqVSy8MsI1zZ48m
         Zo46t6PUygJj1dtJcNxdM8krZwl9bKoD1fkj1GMJOL6HJmhOW3kbZV3NimYcWwVFcNvE
         f6rp87OI/Cs2W3hFVqaZ7MVLZSJtmNlU4+U6wWBg2NaBMP1HVi5iDxawTz8CWJZbykqI
         nLlPvRCXHII+SlhRWc6FeL9WLi5Yogqwq6wugctnGPLUi9POCVYJFrz4pO9upCrLDqSp
         l+7UaetQyAH77jmlH2VOyeU3JbtO6DqGDI3LDXXg3VU84CcUMcDleFlM49EVusipGIcC
         CicA==
X-Gm-Message-State: AB4q+uHFTsCHYAVrqr9+aZwOAtLMM7/qwwTqYXiSv9YdUK3pd4TZj8Cj
	Wm6cqtvBpPndoB6JnoYQIhNzKNGxFJ+YJsmbrUpXgeDX2Umdq3BCup9tJ5UZ4E+P/G4W1E2MjHm
	oLpQePgYLmyJRap0JmNkuNyG1qzruTLxi7It01u8fDLdfSfrT7QWC7G539lhr3DM504NQUiPGj0
	DhTpFpnXo30uoV0VO0tcpxWWwvOROiViZDqw0GEfdbUhshITk=
X-Gm-Gg: AZFdTZfi2X9TBfbVzip8uv6dOwPLH17ET1Q2Yndm+VQaCmvI3+Xko7/dEqW44CJ6SIJ
	5CL5TIsZqwcPY2WQ2eu1LcNoshYhX7jceaGlnlRFzVHCtGwB05hHEw9xED07k9i8UK4FuDJnzku
	2mX++naHFT+i/x/S8sIi4DGutUiJtZ+GceRiZhKEuoMwMHoHGR7VgesiqSoh9b6iB1oX56biXoI
	LTixorsEI/78ooGt18rSDxp72sSdx58LfsJNUmS8a7mLUQTr/HoyU9dC9/cj12vNEnAlyZsjJmv
	KMG6pOOaxvgOujFTwUkJ+b3RZC5Pq13TMNEXXPEZVy+65hdjB+8VsKz9NRJaDedgt+FU9KytKnO
	+LnMWPqpQ3gzoTQcWT/W6cEkN9uH39fuH6HqetU9vIej1s7xOwZFkZnsAWkP1/DFgZWBI8Dq3L7
	cDXqHDPwrAAd0Zxf1pdBkUUYGYL7RRzoPIQRglhtHPZiA=
X-Received: by 2002:a05:6000:2282:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4d1ea3be884mr31720015f8f.31.1796748077805;
        Tue, 08 Dec 2026 08:41:17 -0800 (PST)
X-Received: by 2002:a05:6000:2282:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4d1ea3be884mr31719961f8f.31.1796748077365;
        Tue, 08 Dec 2026 08:41:17 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (188-142-154-113.pool.digikabel.hu. [188.142.154.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm113329f8f.19.2026.12.08.08.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:41:17 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH v2 2/4] fuse: don't allow server side copy into a DAX inode
Date: Tue,  8 Dec 2026 17:41:09 +0100
Message-ID: <20261208164113.1308905-3-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: jXdldElVAim_2XdQ_eVK42VINvy88Te3ITOQMJRKMww_1796748078
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

__fuse_copy_file_range() lets the server perform the copy and then drops
the destination range from the cache with invalidate_inode_pages2_range().
On an inode with an extent map on a dax device that is not a safe thing to
do.

Refuse the server side copy and let fuse_copy_file_range() fall back to
splice_copy_file_range(), which reads and writes through the extent map.

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/file.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 8db147fbfbf8..c64b2a8b5e04 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -3050,6 +3050,16 @@ static ssize_t __fuse_copy_file_range(struct file *file_in, loff_t pos_in,
 	if (file_inode(file_in)->i_sb != file_inode(file_out)->i_sb)
 		return -EXDEV;
 
+	/*
+	 * A server side copy cannot be done on a dax inode yet: the
+	 * destination's dax entries would have to be dropped, which needs
+	 * dax_break_layout() under the invalidate lock.  Return EOPNOTSUPP so
+	 * that fuse_copy_file_range() falls back to a splice copy, which goes
+	 * through the extent map.
+	 */
+	if (FUSE_IS_EXTMAP_DAX(inode_out))
+		return -EOPNOTSUPP;
+
 	inode_lock(inode_in);
 	err = fuse_writeback_range(inode_in, pos_in, pos_in + len - 1);
 	inode_unlock(inode_in);
-- 
2.56.1

