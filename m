Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597607;
	b=jFGlhSn6XLWJZayLnXZlInFqO8Hbg8urf7EEYW1XGdWwWfYoasDjSlX21dSUlYnwnN0M
	 pupWbUJljCecxFVeVbxQ4geh2n/IgNrc+vWrXWN5TsV64srbEoZbQMduVsy0tJJ4u9RbX
	 c9pdrqR9WdxOhuLb+Ie9oY0jKCOFhi7BKoc0MXVNMhBlGfgaU17tOrshiSTl6oeBskQIb
	 ArkR1nhfiKBGBlgPG1p6DuYi3Yti1ix+rhu3FEjJy1CuvsW/Zo2FgD6W//EoGqKIPAZJC
	 VBrJcbVUalzPVzkp8SD7dc0u3xdaSOF3952QnPA5FQevZ9IRcNkw5+/lubA8OocZp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597607;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=Khldr+Ydb72uS+fIlpXvvWJV9NNLsaWqqqb7rdNwKKY=;
	b=NearIZdLFD1+UUN9UvikLAEQwosvXKcG5zT0a3tGDRYofxvaFxJJyi/i6EMnkFIBpEa9
	 Ens1eI6E3d4fC1vyHFB4XUG9uLfP1u6yX6vnurHl0qHHqdRZM39AToNWsC1C7AwhQxTf4
	 FUlIO85TP+T7tS9xLMV31mCysXrhlUdbxgEiaDu+7F7NUHFp46+cTKz9tprUeSG7gaZU4
	 CW2OkZsfZgOF1SsYa4sSSSqRp/qZLRy0ThGtIRlUuk+kNI5Wc84KsKsW9MNiNQqjXBD5W
	 vfKy6NNIht8ZGY7Fqzu4yvWtIVkivQ/k4kAIV3vf3Az22ywn9Ept3jYQn8bZ+DXykcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fk9RCzyG;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601E7606A69C
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601E7606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fk9RCzyG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Khldr+Ydb72uS+fIlpXvvWJV9NNLsaWqqqb7rdNwKKY=;
	b=fk9RCzyGz1CA51ldvfC9a/022oLAP3fEse8dr+B6fxUi85MDlOSml9YX4TEMAw/ZPQxdKM
	4y+7J8MB69oIJJ3i/2X6xtidKflUu85hVhU0GI9oYUiQeGPuel/iLzauWRuL6KA7LFUOPC
	NqTbLsme7wrWZMXEZfpkM5erPIDRels=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-564-6DiA56lvMCmEIrEgtOrnrA-1; Fri, 18 Dec 2026 12:40:03 +0000
X-MC-Unique: 6DiA56lvMCmEIrEgtOrnrA-1
X-Mimecast-MFC-AGG-ID: 6DiA56lvMCmEIrEgtOrnrA_1797597602
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4ec47f25787so832446f8f.0
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:40:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597602; x=1798202402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Khldr+Ydb72uS+fIlpXvvWJV9NNLsaWqqqb7rdNwKKY=;
        b=UgdMqwo3cmAyuQ1EPkKr1PG0pMKopryZBBLtLfRfOhya3kV1ypdJCvTs1hVYlBelTB
         fcnwGR8zIpB7IOnMPCMkG7xZM/A9Wn7f0IwIZmOOo3YiAaCl/TA+yU+TgfOBZvSpu+xB
         dte4L4kdj0bQmPxdARij3W7WMcWb76WTJB639O3jEliW9ppfWZfE3QOJioLszQMAGhj/
         44kq9xhCpxcJENSIuhUTOPODEl16KfvpuJzKCC5oJGPqMotjF/OVJIraol3xd7c6y7HK
         mlrpjPFKhfrCrrhnwiyXsOm12vBrjCI6wr9D/VwFqEGHGh3HfEWQQtYTa4nSZ/JFtjk3
         Wxeg==
X-Gm-Message-State: AB4q+uGAcptr4FH4tfMMj8WFh4WSYjk3iHPVfXxPhyES1WyYHcV+yeLK
	BlTrKcSDk10plYHIFF0IyysZvEAcsJwpv6bgXWQ13dSjLvMRXvFa6wqIIQBW+FQzwRN45OcTD+q
	kSJRcCQvRq+17wlsC29G1B/1mySMdrknJNTjTm/CTUHuavn0wcBITdE7WWtzluRDXi5y2jfyrQw
	rSkvEH721Ij/axhrqJJTXn8UaBvKnAilrqoo7BN4/zTRTwN9M=
X-Gm-Gg: AZFdTZdjHXQSiwPIMzPwybSI/L7HIACVVLrHcfQ5Eq3gvD0KGofXu+RNYWYUVMgxfd4
	ImjiY0H24sg+UuAN3gPFqMapq4kZQ3G1SrE7RNxh9HJrxSD1F/mWexGE4JGE9RYK+zflVNTktLO
	5G5WYxTVvcPkVExSMpzlvQDrnDNXuVs+cWi2TKPTBAEGLj5u6jPqyMw05tvdezQ6fIoxpQFceZQ
	GJY7/Ynj+DC+RfSfjwHoghUekRmYh1Qac6bFJlqDEcEEMTbZIPfTgAmhb97Iod0KmEtDwmLiVNv
	9qAjA25Dm9TrrmlHOsJeJuCfKTDUGJubF5hVDMcuq1+ZlAAzyoRFDNJW/peuaXOUlx+vtZ4ar7F
	bdD+XzEfC2UHg5sTpUIvImJjf3y7N+c/n2MIEJT/9yuicttJMH+OGvnHV/mCU6t1X2KbcvBBLiN
	a5fwXQFV4DAWy7+cmSFIIkxk+Yzn5K0v8UhBtvv6t2N6d9HA==
X-Received: by 2002:a5d:5d0f:0:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4ed70add9f1mr3135689f8f.13.1797597602530;
        Fri, 18 Dec 2026 04:40:02 -0800 (PST)
X-Received: by 2002:a5d:5d0f:0:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4ed70add9f1mr3135655f8f.13.1797597602128;
        Fri, 18 Dec 2026 04:40:02 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (84-236-2-109.pool.digikabel.hu. [84.236.2.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9169217f8f.1.2026.12.18.04.40.01
        for <fuse-devel@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:40:01 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Subject: [PATCH 6/8] fuse: torn read of i_size in __fuse_copy_file_range()
Date: Fri, 18 Dec 2026 13:39:53 +0100
Message-ID: <20261218123956.502621-6-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: tFJ0WhpPDsOVKHyIrg-I5-9ohdMgTsnDUlLCQs8UOi0_1797597602
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Use i_size_read() when calculating is_unstable.

Fixes: 88bc7d5097a1 ("fuse: add support for copy_file_range()")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index b5fc63193375..e2e2c6ef886c 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -3053,7 +3053,7 @@ static ssize_t __fuse_copy_file_range(struct file *file_in, loff_t pos_in,
 	/* mark unstable when write-back is not used, and file_out gets
 	 * extended */
 	bool is_unstable = (!fc->writeback_cache) &&
-			   ((pos_out + len) > inode_out->i_size);
+			   ((pos_out + len) > i_size_read(inode_out));
 
 	if (fc->no_copy_file_range)
 		return -EOPNOTSUPP;
-- 
2.56.1

