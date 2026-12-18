Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597606;
	b=v5yUrwKJLAm1Xa6nAWWCaFru04qj1UWHikhVhFjN7GO/wpdKKIke8DiR0X6VC+L//V0B
	 SxhU0I8H+YiDVqDguJElvyaqdEnO6vpTiOJDAXFMEr+rcEoI6v4bvhvMNt16s5QR0cB/V
	 zLvnN7VSwwcVF39yQb4YOrCIqTjBbfYwk5IxLMuFd7UE5oW+7vBm3udtmIamnHRmrDXU7
	 +ME+67wHSz7AlBPuEB31cBHGRmxC42dQWhQYrvjRV3DjhHfq9ftICsLusfVAdPYkusJz+
	 d4n4sUboDb9llIzCYFvZ6uPb/gduF3nKch9foNecyw14+Mozt/O3jM9fhmr0adsV+RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597606;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=0+VnZJtJVNN0t84MuDE65EU35thm6frbOYQGBNc6njI=;
	b=1kLnE6VQi5yBoXAdJ58QGxWVnIQgr5coBXUbssI3wX+HDa22Xwp8Qx8ZFkjLYCu+fW79
	 086O+wD+5FKHpApsCT/QTIwzH7zMJh3YDZz3kwy2XUwGXi8NAVQq39aRH44CGVHJQWciv
	 tVvGmbvJQMcao+Yw4o2ACekEqs5lIxb4wxIZJFofj2C9/ba4PMn2Xt0qD1wv00sEFI8gJ
	 yYGKGi3NFuehNvZVkhh1TGFH9NfG9RA+FdiC6lS5k/LQBZs68oAWthUyvOcCh1n71J0M1
	 fdAXCiDWvqQBGBPIUQ3tErP9wCbIDrcBWe75JueXtWmo2rJWU0BRybgG/9FCwKIEKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E9niMKXf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC27C606A6AA
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC27C606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E9niMKXf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597602;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0+VnZJtJVNN0t84MuDE65EU35thm6frbOYQGBNc6njI=;
	b=E9niMKXfdDLx1htI6sxWEMhQvjum6VPoPv8kiy9d1xsJeemIUmVNy6J+6HDOsO2yWSKdvW
	XId9nClQJbjytBPV8eEJ2rm28e3cG8p+cGY7pNvnfDvkSEb6/773XZuZUZllHQYmIRedI+
	OGXeB6HGkkVpsPU7blLj2tHvWwq9bjo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-630-QG2dg742PMOjoG1BqIRhEg-1; Fri, 18 Dec 2026 12:40:00 +0000
X-MC-Unique: QG2dg742PMOjoG1BqIRhEg-1
X-Mimecast-MFC-AGG-ID: QG2dg742PMOjoG1BqIRhEg_1797597600
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4ec819f6442so1032045f8f.1
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:40:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597599; x=1798202399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0+VnZJtJVNN0t84MuDE65EU35thm6frbOYQGBNc6njI=;
        b=lSSUHvhLv8PlaJR8lVwQDDZ7Vlku4fFqVeikWIpNRh9iioCzTpYBYs8mVa78fs7u2a
         d3TClAYVlZPyc+r+oi4Z1oPzbWVPhPmqAySiX5bBdOUT9JedR/uD0YTIGK6LKuMyBTaE
         iFImLUqn3el/I7D3hXZVDwv0Wzac4VebKQTj92LdOnU0kv3MW1ynoGZyBQ2yc1pfh26O
         UGrfQfl5n+aqaNRQACNmIYhvzKMPYTwKFsvkUIcQJ5Yunehrz0LEZGLymhOHF4sfavin
         CosuyyEUbQviCy54+PU7hU2n6ffkxDPXhCjSgH8kaj738oZc2w967psDdJ/njnbikR26
         Vffw==
X-Gm-Message-State: AB4q+uFzI3hoI6PJ3B9Bk+Vmztu2itO85nihijnV7Gkgy3WaxA8SY8UZ
	W4AueQuwMeF1LrlsgMRGcWRcAxKcpsi7Mmh7SMH6U+Hu+V2y5XrMQCwQn9ahVy3YIkic4zFQ2cc
	eOAJ4wk+Fd9wHcFIgr21U8fMuSuZCnrmVIU3XpYRySQlAlMGhVt7Jv083MZNRj2oa6KkTfd4cD1
	cPxYDKc5kztMCHUb9qF/mAg+JJBtCw3rUjsN9CCAvUgemxG5U=
X-Gm-Gg: AZFdTZd5Lr2i3v+k0n370bXo0y6TMML0MpTGdEqUPQDNs+u1rYoXYehHbvLCMEBz3qF
	PcKqyK/RQD2VNOZ8XeYX0xZzx8snwSY23Tcqd5BHxR2Cz5Y15/TnxglkH/kNKvorxgg0YMzKu14
	VsDX6rW0M54+NRCvEqBr0CLbEPJhjmbWxMaf5tuISQTf784xn90vH3LOlHDn2xl5CxaHsO5AgM+
	jnpejVxltLsyGCnEv9TidwFDhHfmW545b7Nb9097D/0pxrSWnWm/8y5J5nQNlkgl6DJyB4XlPZM
	j6ZySJi6EkI32EX2+VT13CVd5Z9vD9qOK50egtnmapXX6PrVKByQ0NaQIp8B7pFQQZ3nlbEBRwA
	Hb5KZdeZg0ExRphsvx2clf18CTOU2somS4TrcdioSLwLO+j/RIIGuukw9t6YCthIAzkjp+740+E
	Tbh4+kHV7pzf2vEo+g3Pil7BY3A+UbyC7kAyzlKLaoDtckZA==
X-Received: by 2002:a05:6000:2b86:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4ec1edca98amr6150616f8f.22.1797597599420;
        Fri, 18 Dec 2026 04:39:59 -0800 (PST)
X-Received: by 2002:a05:6000:2b86:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4ec1edca98amr6150579f8f.22.1797597598915;
        Fri, 18 Dec 2026 04:39:58 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (84-236-2-109.pool.digikabel.hu. [84.236.2.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9169217f8f.1.2026.12.18.04.39.57
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:57 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Subject: [PATCH 2/8] fuse: check connected state in fuse_get_conn_for_passthrough()
Date: Fri, 18 Dec 2026 13:39:49 +0100
Message-ID: <20261218123956.502621-2-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: OFMuIZdrqql3PSSj4Yq3vOv-0ma9iND9FWAkl3Ty-Ac_1797597600
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

With CONFIG_FUSE_PASSTHROUGH enabled, fuse_get_conn_for_passthrough()
exposes an uninitialized fc->backing_64_ht to passthrough ioctls when a
channel abort races with process_init_reply() negotiating
FUSE_PASSTHROUGH_V2:

  CPU0                    CPU1                  CPU2
  process_init_reply()
   fc->passthrough = 1
   fc->backing_id_64 = 1
   fuse_backing_files_init_64()
    rhashtable_init()
     memset(ht, 0, ...)
     bucket_table_alloc() <- may sleep
                          fuse_chan_abort()
                           fch->connected = 0
                           fch->initialized = 1
                                                ioctl(BACKING_CREATE)
                                                 fuse_backing_open_64()
                                                  fuse_backing_add_64()

Fix by checking fch->connected in addition to fch->initialized.

Closes: https://sashiko.dev/#/bug/linux-acbccbee-e18f-413c-9b7d-ad7cce3b33fc
Fixes: 2f19d54c055d ("fuse: support 64 bit, server allocated backing ID")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729cba..e6a9aab17b2d 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -2203,7 +2203,7 @@ static struct fuse_conn *fuse_get_conn_for_passthrough(struct file *file)
 	if (IS_ERR(fud))
 		return ERR_CAST(fud);
 
-	if (!smp_load_acquire(&fud->chan->initialized))
+	if (!smp_load_acquire(&fud->chan->initialized) || !READ_ONCE(fud->chan->connected))
 		return ERR_PTR(-ENOTCONN);
 
 	return fud->chan->conn;
-- 
2.56.1

