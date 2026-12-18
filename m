Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597603;
	b=BHaN+iu3ipcSvEdjq0++nAmPQi6VFH+iwSPtOrO66ta7SqrLEtOsNYwGS8Fdh5t81REu
	 Q5a6qQsPUn6TkqSmrU4K6ZrPhcqEbM1XewUfFJ9+4Sn9eSknKq89NLnRy2vyIPIAaSVoK
	 7ZFniYhXWDTBMGP9hu6oFbZKoVwiv54lWhGzgZP8BdBjH8dg6t5IEh96gHaNqxHLNX9B2
	 LbMrQxsx809jpn9w6R9Of54cU9bu0fST+Wmr+M4QECMWHTrURt1/yEEkjYFx9E5Fqhr0t
	 l0TxsHYG7vEylLfNA9a5+yfalU9Z0L7c208jlUC5u9L49V36+T58hun5HS6DULjuikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597603;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=up/Eu+M77gWvnTTAMr1/RAdyIBXaRvUwK+EKUvpqof0=;
	b=y1a5GAe0aGRW3Cyt8fQUbfkvY1rY+qNOJMtCDXt/x4WxaZ+Z4ASMC1NE4biIFnsfn4Mt
	 CxbQlR592ZPauS5nu8cZJ6wAINv1oPaQM2HUVjlXUN3wGCCsDqhQgF0RyOLtwO6IJCa2q
	 eZ0SlzNHX7WWW/gqHS1DAQ+MdX3j/YPlqt6YBXReDe7ZciY6ZPORt0BXc4kMVuxuAl9Fb
	 dex7a+ScMz00DikY6p//bOKG+KQ330CnXQE6ETvzsU3Cqz/OOEtshEOjPjF4KA4Fh2eWt
	 zD0J6Q+PM3w9JrUZuxp7jiIdc5SVaQB9iEbrJl3KtBmkVtYooPu5CWhmqRka3IrbI+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gO5iIn2j;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08458606A6A6
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08458606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gO5iIn2j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=up/Eu+M77gWvnTTAMr1/RAdyIBXaRvUwK+EKUvpqof0=;
	b=gO5iIn2jI0eoSQqNs8HjOj4l+x2jjM1ULnzTOcJ/m1aBtCtVcVYTbKXQrexCVcYB7GUFTb
	cs5+22+HQTyoB+pshszXrIMjESewi/fjucSPl3bcRUbMYgPY6DZ9cOkIGuNdcwJXuFhfIJ
	Yh+jD0L86zg6esF2s7QiqgWQk4bUS1Y=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-694-H2zsU2aKP4mdlxKNMB-Mmg-1; Fri, 18 Dec 2026 12:39:59 +0000
X-MC-Unique: H2zsU2aKP4mdlxKNMB-Mmg-1
X-Mimecast-MFC-AGG-ID: H2zsU2aKP4mdlxKNMB-Mmg_1797597598
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso1714536f8f.0
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:39:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597598; x=1798202398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=up/Eu+M77gWvnTTAMr1/RAdyIBXaRvUwK+EKUvpqof0=;
        b=p89St4+2O50N5wCo7eCBs2/4+OtZxCCx8qBy9N2Og/6GVDb3FZwsuOUJLOVCZi25jP
         X0W+olF8H8lA0ZIlC5YWqFR1H1gTz21IOd76BJNyiisx+mvyF1m5A6pxdebvcMS9Poej
         V/MLQUQtdQJZ/HNUffsWEkHsZVHjgxdSMRYC28tksyomOukC8FpWSTB600/ub6gkPv47
         0rMwja2aEFWAgyuaMB5f6cQaopIwcXwMvQw5Bk1WHhkPmVsR61VgyDqXknCIUFuaPgxQ
         Gfp3NEFtlz03VmCTUu5PUsKIywcNAcxYFqecbZW+OWGKwumP9JgsVGMn2iBuqYghGpTU
         L2Qw==
X-Gm-Message-State: AB4q+uEExc7XW+HF85/57jg/qZs+oW0SDkk0+yyVXhtdJO8226vxvAN6
	fHfQvnySMDDqFJt4suWSiux0A3En3YEyxisVpCmTkANxvIA4XXRmVUrRoirstvbQz32T6URtfEs
	5stuiGQbtX1dyCVMXTIXhGDhko7AZLkSQFgtSPDDxS49zV6UY+kV88KZ8bWeh8oZlJralzRY/bA
	dntEkc+px/R64rkMkf78+VUQU0EUUOLdhVQ+ZozwT+rrAPewg=
X-Gm-Gg: AZFdTZfYj8AKNQyE2JbpWe7ieKmEfYQjOkHw6Kt0h+mBAWrd1ZkQM7IfVvowOXEWdPt
	9FB12WrvzbKF/hC94jENCofNQPSyif1QcBM1iS/z35T+hO1MpnnuALJ2sT9LZObRSmIE9rn0TPi
	bI//KPC6KoUMSaZ51oNASDhD+Jh2MZxP2kehCoyyijIyA5DhpFM0NFbkQLhlCLJFNjDmt4Wrf0d
	YOnnjpOHKDmYcxYli6tNcG0WtdKFN+6YWCEjakj6mOoRhZSsELy3Vf/z0r1xtww/J8Su2V3mcTZ
	n/f+t6l2mwUY+9O1ytV5/u7QfKV3q9CrwwoLCd+gfK7otUyCh1/mxOpyv2gTjF426hUtqxS8sUJ
	2QjGzV0+bIdBx2+4kK22D6cfYOgFjWj40KeoZPOvmPime1OzGOcTCZboCWmSCVElEBYm6Wr71+H
	PeK/Iu5rlA6J1jPveXph/NvzGeY5w6ufrx5ba97snQqU4QPw==
X-Received: by 2002:a05:6000:2012:b0:4ee:39ea:758c with SMTP id ffacd0b85a97d-4ee39ea76c9mr44618f8f.19.1797597598085;
        Fri, 18 Dec 2026 04:39:58 -0800 (PST)
X-Received: by 2002:a05:6000:2012:b0:4ee:39ea:758c with SMTP id ffacd0b85a97d-4ee39ea76c9mr44556f8f.19.1797597597610;
        Fri, 18 Dec 2026 04:39:57 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (84-236-2-109.pool.digikabel.hu. [84.236.2.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9169217f8f.1.2026.12.18.04.39.56
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:57 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Subject: [PATCH 1/8] fuse: prevent UAF write to fb->backing_id in fuse_backing_id_alloc()
Date: Fri, 18 Dec 2026 13:39:48 +0100
Message-ID: <20261218123956.502621-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 7hlkWQeyU6N9aVKE0S1s1M8fXUmAJr1mlxQ7Gt2arus_1797597598
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Move the assignment inside fc->lock to prevent racing removal.

Also remove pointless zero assignment, which could trigger a KCSAN data
race report.

Fixes: 2f19d54c055d ("fuse: support 64 bit, server allocated backing ID")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/backing.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 4b6159d6448d..7d0199069c3f 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -59,10 +59,10 @@ static int fuse_backing_id_alloc(struct fuse_conn *fc, struct fuse_backing *fb)
 	spin_lock(&fc->lock);
 	/* FIXME: xarray might be space inefficient */
 	id = idr_alloc_cyclic(&fc->backing_files_map, fb, 1, 0, GFP_ATOMIC);
-	spin_unlock(&fc->lock);
-	idr_preload_end();
 	if (id > 0)
 		fb->backing_id = id;
+	spin_unlock(&fc->lock);
+	idr_preload_end();
 
 	WARN_ON_ONCE(id == 0);
 	return id;
@@ -76,8 +76,6 @@ static struct fuse_backing *fuse_backing_id_remove(struct fuse_conn *fc,
 	spin_lock(&fc->lock);
 	fb = idr_remove(&fc->backing_files_map, id);
 	spin_unlock(&fc->lock);
-	if (fb)
-		fb->backing_id = 0;
 
 	return fb;
 }
-- 
2.56.1

