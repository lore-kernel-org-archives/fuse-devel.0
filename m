Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654338;
	b=PMAIEhqsT5fYxm08wPfrJKLp3tuv4bQHqKYCgKPuJsKlYo+rTfQA9tknVIr1QggrLMr4
	 Wp6cYzJA9LWx6E18zzuqbeJaZpK+KtcshqP/83TDk0yG2P8G7XjFCUX//yFS1em4iF9zE
	 VCaJSRoeKHmcrstvKb0ZFlXSrgQpjQwryr6/RbPm/FaMUJit5aWUXED9WbRPOHAl6Ps9L
	 rC63eG9Ww6MzOca4MOw+3nqbz4ir692M7ZJaYQom8GSV3TR8kprWIkdr4Ldkgtw+XeESO
	 p/i8VaG59TKnhIWIPED3hfvBJ36qbkaFqp9dfeNpBdcCskdOZGIGR3v0WVH4dasvgCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654338;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=5QtlcWPwmcGDtbUoJcWuI+L2STgGVToxLOXYyl/J4To=;
	b=OWvxSFas9StsaJIsoE5h/mI8be/zb7TQ5QtLUCc+mZtIrMjsHBisA/Ba8DpktByRw1iN
	 ThilcVexbHKI4lLzZNSKlIc7eZAYvg+cLMSnr//hgVKkmh/BlkyM5Gfo+pt7pq524nWJR
	 69WBYaQyv4NDGRDREIr8rt7xV3Ugme+kTN/kdgnmTKO8Xbc+GXzf4bFFK8u0BaQqP4KOy
	 pp/Y2C3OqHQokGMaXcNifbmFDq7JzZ6nAVAkMBTN7Pq6rtAUoawpAbw0hnm7o/6/lKmVk
	 jx6jVq+KxVmYemWksrp2KGwwFzRlEYgcB65oUKTOU8W87yIOVvMcqyp6cuNRsTKsguQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PcQ4flfj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C579A606A31D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C579A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PcQ4flfj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796654337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5QtlcWPwmcGDtbUoJcWuI+L2STgGVToxLOXYyl/J4To=;
	b=PcQ4flfj0wM+lXX92vS7hNWY0Gh7GMMLSSwGo3mv5thZov4pS7/U2my7Sr74qq1V8nQWw8
	LuUvt2WzOuMgd21iDWcQjIRwCNLvPw+FF0pjrNm98O++bQEDDcHaz1HkrxUI8Z0ZcGuKw3
	UjVAzxb1ClkmGZJaBjokbpzxcrcr9Xg=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-266-rCgJ5ORANje9PNrJF4XILw-1; Mon, 7 Dec 2026 14:38:53 +0000
X-MC-Unique: rCgJ5ORANje9PNrJF4XILw-1
X-Mimecast-MFC-AGG-ID: rCgJ5ORANje9PNrJF4XILw_1796654332
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a35db2d6b3so25394295e9.3
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:38:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654332; x=1797259132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5QtlcWPwmcGDtbUoJcWuI+L2STgGVToxLOXYyl/J4To=;
        b=CWo8wNZmtyLSkEYA/7fYkrdL3j10WDbjasdnXWY4b1AsS//Mtt/35m81GiNQpDlaN6
         3orQxXo0/DdSX3jQ2Uf6qZC4Hkclj47uitvqer3c8qSh8nkIGVcvEkTn6rhEjibl2P1z
         9b5QeC/MSFNc0cygSQw6sp866Bo1fb75jj33MqcMI5dpj7DI+lMr3EzuIqX8EFcGLgpM
         4Sreg4Y1F9UaitkEAnuJML6bFt4rlorXBoo+CAtojs/Vv4O3/DiijJH39RNfdbEZ6GhN
         msKbxw8XO2o9B8J+y7c9EZp+2s7DGcY//4fbMXXzZXvM4ncDlgo8+haC608R7G4YKoC/
         toBg==
X-Gm-Message-State: APuU4Z/0lOBk9bTnjmXWP03OlYYXxutXZRq63mZUIO4UEGdpzl/MyE+H
	GsXbKyOfrRxGLIysKVD7cra206Bzu8ZiEQ42LzjtVLNrnY4vMVDRsetsU6uOlWJ9+xICL+7J2gA
	sT2GcmaYcTVzDCQ6N06kkVE4t2r4i4/Uq+9FfcbpDEjOAMcTRgY8wUlNWwIUpJjNcruQsEN7YtM
	tKQvAqZG8yB8R1ByaN8pIywzXlx7rpiupmR6s+eQk0fTvFsHo=
X-Gm-Gg: AZFdTZcNNxra0oYuc/tLnmhK4bePrY4vwnxtC+NCAH5bnq4WPmuzhIPKDPo7SuzQ7Ep
	8dw+5ml+Vw1Y3sf3c+jDaOA0daNL1j7Hw3E5efH9ceoI5v0gCtKELgEHsqPTrYsjj16yeJh/zCS
	6PRrA3hrGMrBk6ApteCqsj4NZ9cOjmOimr1ocodnwZC9UbuVJe8+EvMM8t8Ptwi0S6OnEZHr6Fz
	KlUTNBllZMfIe1PG3jSQiX+IsLzf8fJJak4GgiEyzCLG8V8rRvk+1ILU5j5vpJyv7zPo52T0ht7
	6K01GAQ5eAgBoRynGtbEKH4m+C8dy0wc8Zfq56PphxeK10wlm77HZj7wKhbmEXSc0zFC78zTwlX
	Pqhe7YLRCXM4uVojWWBme8P1/SrJHN2tGSTPN5nKRA7NZjvbJWudRg+Dd9nup2nFYIyY9lkxilw
	EVDp7EdWweNQ4BzgJa7dRXkIWyclTUS4TIfBBneQ==
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bbeb8cb08emr218055195e9.14.1796654331872;
        Mon, 07 Dec 2026 06:38:51 -0800 (PST)
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bbeb8cb08emr218054405e9.14.1796654331345;
        Mon, 07 Dec 2026 06:38:51 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (91-82-183-160.pool.digikabel.hu. [91.82.183.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm423636635e9.3.2026.12.07.06.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:38:50 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH 3/4] fuse: reject zero backing ID in FUSE_NOTIFY_BACKING_MAP
Date: Mon,  7 Dec 2026 15:38:44 +0100
Message-ID: <20261207143846.1151497-4-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: qSKo-goP5eRR8du5XHoRxMcRIp4pU__rBO7KDqlbfsc_1796654332
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Zero is not a valid 64 bit backing ID: fuse_backing_create_in.backing_id
documents it as reserved and fuse_backing_open_64() rejects it.

fuse_ext_map_populate() does not, and copies the server supplied value
straight into the key of the new extent map backing before inserting it
into fc->backing_64_ht.

Enforce the reserved value on this path too, so that no object in
fc->backing_64_ht ever carries a zero key.

Fixes: bf7573344582 ("fuse: add extent map data structure")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/ext_map.c         | 3 +++
 include/uapi/linux/fuse.h | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/ext_map.c b/fs/fuse/ext_map.c
index 9b605ecdab5e..0c55440a6708 100644
--- a/fs/fuse/ext_map.c
+++ b/fs/fuse/ext_map.c
@@ -334,6 +334,9 @@ int fuse_ext_map_populate(struct fuse_conn *fc, struct fuse_notify_backing_map_o
 	unsigned int i;
 	int err;
 
+	if (!arg->backing_id)
+		return fuse_EIO("invalid backing ID");
+
 	if (!arg->num_extents)
 		return fuse_EIO("no extents");
 
diff --git a/include/uapi/linux/fuse.h b/include/uapi/linux/fuse.h
index cb9e9554f0ef..afa6721c5f26 100644
--- a/include/uapi/linux/fuse.h
+++ b/include/uapi/linux/fuse.h
@@ -1232,7 +1232,7 @@ struct fuse_notify_backing_remove_out {
 #define FUSE_BACKING_MAP_CYCLIC	(1 << 1)
 
 struct fuse_notify_backing_map_out {
-	uint64_t	backing_id;
+	uint64_t	backing_id;	/* Zero value is reserved */
 	uint32_t	num_extents;
 	uint32_t	flags;
 	uint64_t	reserved[2];
-- 
2.56.1

