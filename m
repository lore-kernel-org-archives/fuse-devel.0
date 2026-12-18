Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597608;
	b=PdokKyzSl53swQ78tBer83t7hfwJ3xfq0kXGUS++bGHKTQS/E3/itLR5Mh2dIsVBnyXG
	 t3LWCx8a0Uhposcnm+Vuxfxb6z5olO7DAsmxB0L5tMuo0OQPjn1MxGYXRmaT2WZzUd0gL
	 7XzIwzzztFbg/3RO+FFvmu4WA5f1wBiHQ2689I9fRhyKciI5/HSEShuGIga1XOfJ8cHDB
	 2Vhb6Yq+DOVsnvP8hXb9lv0g3Dt/j2Szw3FkXvgmy2t55uQ5VhyQpG8vwksxcaAzWuNrv
	 nYeaxXbQtqEoWZ3eF1ULgvxSIBnCNm8xTI74BJ6OyNGSVrlX6jO5mMqos93s1ryxWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597608;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=QytcPdo0/42My0PLRaqHGpSN1iqnAXhrApnGPA4yRNM=;
	b=DQDNwHwvmgm6oDbyDNiJ24OVeqT/MJPqWmPDhlTuT91+n0v4YFqugkB+KYVPZbQmO+Ww
	 V+vKTjKE6Zban/YvEZzmiOHLRYwJIzoyx4eEhbMbJCKZZyhict9mpHJkzXaAcN3OpAjJA
	 q9PRezKcb+CV8kq9xA0buoA6753BfadAl33dGQldyj4yKpsgUYzeGTFIhdONctt7v/nJa
	 mY6NcficqLiL6tx26xB3HLcQzh+AFhsl9S9APD9HdIErP0I60yTWSrhxJ92ddl/C5qL1m
	 UrAc9Oet1RknZjpkk9Jha4GXSvM12Zfp2eFwL4OjoTGW5iQrxQTtQu3n352G6uFJA8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hpZJiXLo;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC61606A6A0
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC61606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hpZJiXLo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597603;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QytcPdo0/42My0PLRaqHGpSN1iqnAXhrApnGPA4yRNM=;
	b=hpZJiXLoTPypgu/SaDHLaKfyDdO2UDBKzQUIlEeBlovSaOEzSXoPcPXStTslqKOHPH1juy
	Eu32G2o+YtiNSYnTFW64ImKbcaEgPUjmyuPGY1/XUs/6aKllI4EVIfNriMALfDx1fJTpTY
	VJJqGXY6/YvZNdqkoGkfz6fAW/LzNC4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-587-ZSW_Ns65P7ixBTn4U_HHrQ-1; Fri, 18 Dec 2026 12:40:01 +0000
X-MC-Unique: ZSW_Ns65P7ixBTn4U_HHrQ-1
X-Mimecast-MFC-AGG-ID: ZSW_Ns65P7ixBTn4U_HHrQ_1797597600
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-490c1867460so1241593f8f.2
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:40:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597600; x=1798202400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QytcPdo0/42My0PLRaqHGpSN1iqnAXhrApnGPA4yRNM=;
        b=hR5WPVuX8A3Bf2avv3ewBXOJJsbvFv1IyLntEshieXxLz0uD/2gHBAGjWmf2P1g+j2
         +48nRcy2QRaXRSYAztX9Tix5Zy5P2kUEz7Lr8M2FUwivpfubjfAD3fARn2Y+wGcBVr1U
         vpe91STdcgxSGYMLu6Zt9Tx7L17PonoyNibt9oGyyrTJLJjUwrzpdnt4xmAcnJj/CXCc
         9oAopKp4juvnHswD92f1IvVuG32H71Utfaitw9nLzXlZXHjU7QsCZPLNFfbZ+3+5mdse
         qsjZkNqJRGhBv02INh3WsmRwxbC98jk1gCZen0hRGNhAtoHe9+R50nTkdMw8OriCt+Lb
         AHLA==
X-Gm-Message-State: AB4q+uEmG2B339/rwbWNgFnNLoyPVcO7BUZrb6UZdPXdo/f2b25qwuVt
	OV9cJ94KB4rhclRqtB/bCPsJ7AobnRrF01IWXfZhBs3e7eQhy7JR0a3yReeiUimrUmZhW0Do8w5
	M22p12/DgPALSWYFDgzprB03BTZ8Q65j2YlX2G+bsX8iVmkD98bKJTfb/noq46oJ5Sp4Otp1fmD
	XsnO9QK5smjLQqoTlfwoj4FauGAoaRudbyHlr1WfkU+696j1Q=
X-Gm-Gg: AZFdTZe4Q+krNXyYxCYhbffa63+rSmQjlo3+9vwM7zOCDbqBgy8QJKE5uS7OEs0kLbd
	bcfNT/4VzPjUPEa3m7IsurS+5ER0h1mADUSzRk9uPAT9ZIO09ERdeCGjgsAGftk43/2eguCFG57
	ujbfINz4+EoXYdxtwc7XOE4pXrIsyu4KHbZVIK1igUfzspW5JtA6b0j4wQjMsLoJ2QWPV+H07u3
	9b4zQp0Y3wW30SXnfZmEjBUEqtmTjlYYnNOWlHzVPl4dYxp46Dstt7rUXE4yxp8YSn1hljO2vgh
	Y402p0KuKgkxovsvu5r2JRYmmT7J8iPrPfWinKV+lUWXdZRcFw9IIWHfcm18fOhuecpz2FNjtOV
	9m46q0jPkyLkQrLaxfY3AFIzKVMr9Ht5cf8Nxtlc2zeskcJR6t167sP81+8i6PdtiQsxmAri/C6
	4PgS7UviyLzJCQIZLjaH28Hjaq4XyU5xsQSlyG+CSuOJ3Fuw==
X-Received: by 2002:a05:6000:22c7:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4ed709e96d8mr3699292f8f.14.1797597599989;
        Fri, 18 Dec 2026 04:39:59 -0800 (PST)
X-Received: by 2002:a05:6000:22c7:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4ed709e96d8mr3699240f8f.14.1797597599524;
        Fri, 18 Dec 2026 04:39:59 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (84-236-2-109.pool.digikabel.hu. [84.236.2.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9169217f8f.1.2026.12.18.04.39.59
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:59 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Subject: [PATCH 3/8] fuse: don't invalidate the data of a DAX inode
Date: Fri, 18 Dec 2026 13:39:50 +0100
Message-ID: <20261218123956.502621-3-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218123956.502621-1-mszeredi@redhat.com>
References: <20261218123956.502621-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Ls2Hv8vKMauZlUraYlQaDYxZyetR70BO8Y4ehpChoEM_1797597600
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

invalidate_inode_pages2() isn't a no-op on DAX inodes with a passthrough
extent map - it can tear down live, mapped, or pinned DAX entries while
racing with faults, triggering folio warnings and metadata
corruption.

Fix by gating these calls on !FUSE_IS_EXTMAP_DAX(inode).

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")
Closes: https://sashiko.dev/#/bug/linux-26b71b0f-b691-4f62-ab29-56e36b0bd59e
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index b93a43a09636..aad3e3a10703 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -417,7 +417,7 @@ static void fuse_change_attributes_i(struct inode *inode, struct fuse_attr *attr
 				inval = true;
 		}
 
-		if (inval)
+		if (inval && !FUSE_IS_EXTMAP_DAX(inode))
 			invalidate_inode_pages2(inode->i_mapping);
 	}
 
@@ -636,7 +636,7 @@ int fuse_reverse_inval_inode(struct fuse_conn *fc, u64 nodeid,
 
 	fuse_invalidate_attr(inode);
 	forget_all_cached_acls(inode);
-	if (offset >= 0) {
+	if (offset >= 0 && !FUSE_IS_EXTMAP_DAX(inode)) {
 		pg_start = offset >> PAGE_SHIFT;
 		if (len <= 0)
 			pg_end = -1;
-- 
2.56.1

