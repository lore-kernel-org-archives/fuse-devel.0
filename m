Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654336;
	b=aAuFKfscVO4qOJNpzBu3K6BxFOiWGgYbxx4TnjOfx1ujS2szXFQAV5QJmrfvYZCAUeFE
	 sM1pU1ByAi6i370I202WbaInpmPe5GlGRVy+9mWgOoXF0GKoCPqgSbU8iJP0jD9kkJL/+
	 KmQNoBhfV9NdM2BklLr28WUB+SJ8Lnmd96kN/tLuEB6Sds5OUfcyPSYz/ebS7GO5eB5OC
	 JYph8ziTXHr2lVLbSFRYlfmJQrjyZInnU9ybzOrk5azq8r2pB2CgLKqH6wKzbcoNnZLHz
	 Ys62Mo0ZpPn21VecNXw5YC2/NFRlQFswTLyn0/msHc2jvo990JXwfUVyMaWs43RGQSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654336;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=1q0xsEWWs4f59YCNEhBj6ZNu4xX9bTSrjUsLrb8q3zQ=;
	b=DQyFxAaRoQ3stzjL/uJ/CnhfJ8pkHXUaLG5yoUXDNzJ5HaOFWybcMpwCZZU9q8j58Lkw
	 mxRdpVhyqTm/v9G8LVFEMmVt/jVH6ZfuX/g+XWB4konOMp0itBMpOfNxiOu+de3CxF63e
	 HlVObwoqunv20u6yiKKGb6AqfIJg/EGwRdByayKuxIfRXeq1KNrEgAXty4xnaewNxER9b
	 vJ93AidGNkg7OqPcGWfczJdeAJp9cpv3MJCpXG2r3OXqRTESBnqi7hvkASVKPMuMrvb+u
	 luw9J2LML2i8NfRLesvDlBz9tYHXW/+9er+OMjlmIVJFfezcejGJoCZ5Q3K6wJT3ZzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZDpq5LEG;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFEC606A31D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZDpq5LEG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796654335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1q0xsEWWs4f59YCNEhBj6ZNu4xX9bTSrjUsLrb8q3zQ=;
	b=ZDpq5LEGBXWTl0LPj2O9ifyWPC8BE3XfjR+df9PWpfsiD6f61QrJ88czakCRSzthaZ+RXE
	bBmWV3uAyoCozlcSqEThp1QC6gb5EKCje5lzn7slXHm4ugw4K/6bbxYy484vQJ4RLyN47V
	+mKK4qYuWSVXvBLZyhwkqIJmegaY0Lg=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-410-4gUvmSvjOkSK1wlwdEoErg-1; Mon, 7 Dec 2026 14:38:51 +0000
X-MC-Unique: 4gUvmSvjOkSK1wlwdEoErg-1
X-Mimecast-MFC-AGG-ID: 4gUvmSvjOkSK1wlwdEoErg_1796654329
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso25731335e9.1
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:38:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654329; x=1797259129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1q0xsEWWs4f59YCNEhBj6ZNu4xX9bTSrjUsLrb8q3zQ=;
        b=HGGmpgbXRBAOhI+fSnFyHlIijPld3A5WnPl25Obvk+pnAXJlFiCl4WgeBtS2YCr7u/
         YSp36+i8ZSzsEtRh3CVjeHnHqYn37gBxVLWqKbN3Id68kRhSLio6Y6VsUN8OF4lOkL7P
         xpwwL7HG0l/3wk5A+dJ4ymT5p5cAQuVL3GmaSzHRwU+bc9de4Yn/P3VApEpm0QPnEOlE
         ZXd0XJankmqOsXZQBQyukdVoL5TviKxcVqCRwM8Y46gGQaFu1lhWWgeFtRsFYLT+Tcrk
         jirb/8C6AflegUPZfDHlyz1fKN15mxSj46ZAZa9ALhcqZV5nNhLguu58g3pa2OBM6T5i
         bnvg==
X-Gm-Message-State: APuU4Z+Axlk4jEErw+snMYT5wmT9VjS5y+2uncS18QYoDqEIqRqsphf5
	Hv+01ltaKjIOGCFch1hRHlzyc7RihJ/5oYycRdiHmEF/9dLouHu/PDDBv7pRvTkolTYQzXS3Qaj
	sQE/06r0RAjZM+BH6I8IvBFUaUVUn+epgFpijvfKNLi2F15jxjEous4GkxlG1X4Rg+cNLbgPXeV
	gDe4GlygkNeN4Hj3cDmDvCh7WbHMKwb+RfoOVNv6WBQs9tDys=
X-Gm-Gg: AZFdTZd2Y1R7R0e3G3TsmCMe0C5J81oTJwNi4GuuE+EvIqHkG5Gv4JD+yLZA540WgI4
	l6pNqx3elpiYogwkYhWOv3vxt5eILKCLb6MDLy0sXydCVEt8GTqHfRCvozLYrUKq1HBmDg50UoM
	zAzoBpmzQk1t9oXeWUlUXgebLv0OT7ypdZkWFDurGCiJYc6Ojr5D3XyBb1t2LVOiGZtY+aaKP+X
	iZcWudCg/4unC76wFpR9hRrnm24gA/0HWzyhEcGwyzLUFWhpqNeaG+dFdCHohMJcTKNn30hs2Ls
	WXPnPE5iFtkJ2u34isYUONXxzmV7BeSkqNp47eCzOKr8qHdS1IQI6Hn5/78d/AKzoZ9rXppH7b1
	b3WoCZGRRB1kZYXVNM+iz1oVSsm8if+DuHnjMJ0f0mCcme+NQWxPDV7jTkzpnq9a3vbbSqNpjIc
	TvJwIcLD0u4Do0QdvQKwNDIRpdf03GOMirbevKYw==
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr205337535e9.5.1796654329045;
        Mon, 07 Dec 2026 06:38:49 -0800 (PST)
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr205337095e9.5.1796654328653;
        Mon, 07 Dec 2026 06:38:48 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (91-82-183-160.pool.digikabel.hu. [91.82.183.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm423636635e9.3.2026.12.07.06.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:38:48 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH 0/4] fixes for dax/ext-map
Date: Mon,  7 Dec 2026 15:38:41 +0100
Message-ID: <20261207143846.1151497-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: fqCxUl4sSTkp9S4Ol7muz5yxYyUVB0DHVovNjdIz_vQ_1796654329
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

The biggest change here is to reject any size changes for DAX based inodes,
which could cause kernel warnings.

I think this is okay, but would be good to have it tested with famfs and I
don't have the test setup anymore.

Thanks,
Miklos
---

Miklos Szeredi (4):
  fuse: don't allow changing the size of a DAX inode
  fuse: don't clear the rhashtable key of a removed backing
  fuse: reject zero backing ID in FUSE_NOTIFY_BACKING_MAP
  fuse: check for zero 64 bit backing ID on open

 fs/fuse/backing.c         |  1 -
 fs/fuse/dir.c             |  9 +++++++--
 fs/fuse/ext_map.c         |  3 +++
 fs/fuse/file.c            | 13 +++++++++++++
 fs/fuse/fuse_i.h          |  2 ++
 fs/fuse/inode.c           | 19 +++++++++++++++++++
 fs/fuse/iomode.c          |  3 +++
 include/uapi/linux/fuse.h |  2 +-
 8 files changed, 48 insertions(+), 4 deletions(-)

-- 
2.56.1

