Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654336;
	b=u4lfETNq0wa01esYLn6YQHRPTmMEbrOZt/lWUl49xzhgBEG0bLRqGpW53Ckvn2Of2R+K
	 egAaFWtqORn8cabqhmzLsrrRyovAXfVC04oz0z+YfHHnIyo4eDNrwZnUIVreps6X+/Oq0
	 ulJayxYpiBekKdLCCSk2t5oI7ljMz/VD2cZmk/4N0CGukOGOWjPMxpeH3Uo8NC6/r3xBd
	 /LHETHLIVN/RM+WgtIw2kTsuv7a76+t7FoDnKSdm7n39WeXF6XGvy/lXXwC9k+7uL8waL
	 oU9ZqhpAGBOmCuSdMwsN4Sd7Ca4ZtYi10ly7xgHmRm3TatWPacQ3Pgo7iEnYPCn2YxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654336;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=rtfRitRSltwdpnmAjCeHTBgBpT64gfEB9hTKZ5VuBE0=;
	b=S2q04QROpmXeT/EX2o05k51CkI2KSXI/bUKR7CJV62+uMuCax7xyMMqw0Q3RqAuZ4zSq
	 CgB2+So+c3OXWfqhQVKdKgHLKBwBDOhZm67AAKZ/TSvlzIyJYCZjqWjnj35pGXmAjwmbV
	 asimzxulcCb3Ddue5Q2S77XTW4nQKU7+W5j5mN+vLCXLDwAlC9jWq7IoceA4xf62qXNWx
	 6qhYE4oOvdcdg9fgyDoFY4V7+vMMBoyDGXbS97ZT8nbBDgs/ZxlJQzjrWzKKt6pHee0bS
	 bUHne7yS7idKZtJPWuGecfydwoWMVZYkBBwgdK13orL54dEWFWXoN7YK6clRULYL10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ghwg59QN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED912606A32F
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED912606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ghwg59QN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796654336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rtfRitRSltwdpnmAjCeHTBgBpT64gfEB9hTKZ5VuBE0=;
	b=Ghwg59QNZAnuONbi1w6r193Jq4C/xANJQHkJqfWPtDyMHriQ+tP1BHqiVtz/2anpygMddn
	/Dtp+/RiGwkXk/PgDQ9xj9KIHDZqBmNZqSz4JxZzr24LHJL1gCM/30UcKBdPhIOxXRwcwq
	ypqb4RWO1D6r1xFVof9f69dr88wbfjY=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-154-f67HWDUiPpit1UymYe4nIA-1; Mon, 7 Dec 2026 14:38:53 +0000
X-MC-Unique: f67HWDUiPpit1UymYe4nIA-1
X-Mimecast-MFC-AGG-ID: f67HWDUiPpit1UymYe4nIA_1796654331
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbe8f1fe67so23513085e9.0
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:38:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654331; x=1797259131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rtfRitRSltwdpnmAjCeHTBgBpT64gfEB9hTKZ5VuBE0=;
        b=tqsSulBjma4WN+1bpX8AyEjX61EqV1vDes0qPO4ka5360igJbvPkIMEcQN6o/PM5j4
         m086cwQo+WMZt4XFC00cQV34XZjJu8fdQGXoC8P6TWnauDu/fj3zg6uuC7P1keV0n0gz
         wK5G1rm8b32Blc4QUiQP6N/y4MTdX/Wj6zM4ebX0AHssaCxgBBy6eocOrDbqit/zabr9
         YYAJrzyqI3xdiLwRoFy92CX7LJ81b4bshCcVy8ncEauIn71Xc1SwEON+QSsyYM7517Yh
         HOFK2h1h03GTP3+wNd7Dlk+NRf18pcHQIlEAhv5dKHM+onBWIqgq9jBDPESfryh4JTcU
         idVw==
X-Gm-Message-State: APuU4Z9XrcsPZJeFZNyIYrvMRrLBmqB0RpNt2e6n8rHws9RVhS16V8gx
	YqtCpp4Uxm9+5LSfOC4mW1BBQzc9TCyfJn5N1bluIikJmkr0acPMTIXLQah51FksbqSQ9Y4E9rQ
	lQ3H1errPegGO25n6z2CK60MBmq1dXFnbPeClkUv05UWDE91Pe8xhPG+vfJv8tmqqe0vHBB8o1x
	Cn5uTF2ACcuYAypCoUY1p/WcaSbfZ7tYCm8tC6954AoTqRpK4=
X-Gm-Gg: AZFdTZe0ByKI11T37ZX0HpePdKVR3QVzQJ9Leylim7tz/aqqzWexbLKCDAAwtjezyls
	newFf1nIEmgw/CnPeVvLkYSuXpXxLl9V6IcZi07yBPaadTqeVo0ZOcgfUpRASJlVNnlwoBPf3L6
	iDYJRkytKXg3l4IsN+LPrW4MX5uR91jyxmGXe5bx0FME1YTzS1NOtOJgnBvgWrF/jpANJm3xCP5
	/GTxIPD0XIgjk4B0hHA7HY5Qg4xTTFghX+GVCj4SKCb3Bryk+uqWM4/VbfknoKt0dvQ2lpU6a61
	MHM6UNFRQPc4/uCzUb7EFcGbE5SCm4xRKXgtsJabYyU7F07t7lha1BRHfFFI4hjsJlmyP6ALP7r
	synAlxw2hWsTkI2fzEdDf3IhH0I9dib9pt80ESjAMNM16XjVZ0IlIMi0da76ir8BTIphHixgG4X
	J/QJ4fm2AnccwG5KKq/qNm9A4I8AFksn014Pajzg==
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr216996375e9.18.1796654330723;
        Mon, 07 Dec 2026 06:38:50 -0800 (PST)
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr216995955e9.18.1796654330344;
        Mon, 07 Dec 2026 06:38:50 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (91-82-183-160.pool.digikabel.hu. [91.82.183.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm423636635e9.3.2026.12.07.06.38.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:38:49 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH 2/4] fuse: don't clear the rhashtable key of a removed backing
Date: Mon,  7 Dec 2026 15:38:43 +0100
Message-ID: <20261207143846.1151497-3-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207143846.1151497-1-mszeredi@redhat.com>
References: <20261207143846.1151497-1-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: I33KCwte5vUMLoCwlLEPnajP-56_6PvQPwuecHY4wqA_1796654331
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

fuse_backing_close_64() clears fb->backing_id immediately after
rhashtable_remove_fast(), but this field is used for walking the hash chain
with RCU protection only.

Nothing reads fb->backing_id for anything but a debug print, so simply
leave it in place.  The idr variant in fuse_backing_id_remove() is not
affected, as idr_find() does not compare the field.

Fixes: 2f19d54c055d ("fuse: support 64 bit, server allocated backing ID")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/backing.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index 8c21a8a74efb..db2a093752ee 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -109,7 +109,6 @@ int fuse_backing_close_64(struct fuse_conn *fc, u64 backing_id)
 		err = rhashtable_remove_fast(&fc->backing_64_ht, &fb->hash_node, fuse_backing_prm);
 		WARN_ON(err);
 	}
-	fb->backing_id = 0;
 	fuse_backing_put(fb);
 
 	return 0;
-- 
2.56.1

