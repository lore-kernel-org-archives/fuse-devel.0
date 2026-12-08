Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748083;
	b=TpO3Ec5z0KETJ8C+e6PymL7Cs4ogML8/Mtuez/vuQZYgvk+rIO9NUspSYy51NUsn+sIH
	 R8lmyRjT/glYjJ67I92VspYAe1NeJBpcBRL0ELN1zSYXL5nzmn/vKITQRvbVAjTd1/wdS
	 vZYX3U4tySheKBdReMu76KLYxbNwxJKmMjFC3J7Ovh+JDUkdorDIC6uKRv/FPelDVvNn4
	 P7zXgiO7uhho9hySctjQw565NUGAv64LF+gk+rgP86xBNVJkSlX8+tNuN8RzFgJhY5hAm
	 yAYUYG4WIdpCdS0F2KNAQLSDoaFj1tAbIvmDicZm8DeMaUV31zqGKlMfX4xSIcz4lpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748083;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=jyPnCDx2LF4uGIYcmFo8acp2OGl9Tv8a/aIR9a2JtEk=;
	b=Nd8AynVZzHT2LFBabpUD6Leo1j8nPZJavMDYjPWBnsxZOpRjDm6pdlF8s4bBF+FM86um
	 feQJmHYA0S9P5tlm3qCG7GMxpUNFil44EZCmmQZbS+WrK2tye99/eEbIiFCFIeIwiLvSB
	 8msPZRjDBkAopRGED3r2aRhajRCXBjlj37DI2k8AXgmkYYRqZLLTgbs1TNVcA+Ufhrzkv
	 L0j80mdPb3qoZ/SKAJkG3ZA97/ONuTq4YofTvOAxYeMP2HJZj/hzXt6IbMhq0HTIHCRhD
	 KuL2j1zt6+uyeq1n8FxlmmJZiGki6klUk1LDw8pDo6HKCTDhXNP2fyAU+mERZi8dYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D9YEa4EH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3C6606A688
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 16:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3C6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D9YEa4EH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796748083;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jyPnCDx2LF4uGIYcmFo8acp2OGl9Tv8a/aIR9a2JtEk=;
	b=D9YEa4EHX2paOukA5UwlrauxZYufmufkWoUsaKjLfwhKP8SGuEMvqNg3RLCZFowxb8MuLg
	WGLsVskZmFqNcVtqmrk4DvVG0U3vtXQt4QvyAZUc59sZsTzhCdRmlGuzGKXULTLXNGzxZO
	OCzC+LFMbCfqc1vCCH8tibDxNXlx0Uk=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-70-zq8_TE62M6G-2iZVU2Chxw-1; Tue, 8 Dec 2026 16:41:20 +0000
X-MC-Unique: zq8_TE62M6G-2iZVU2Chxw-1
X-Mimecast-MFC-AGG-ID: zq8_TE62M6G-2iZVU2Chxw_1796748079
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4903fc8537aso36223f8f.0
        for <fuse-devel@lists.linux.dev>; Tue, 08 Dec 2026 08:41:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748079; x=1797352879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jyPnCDx2LF4uGIYcmFo8acp2OGl9Tv8a/aIR9a2JtEk=;
        b=CSpOPj1IycJvnk+B/Ma5bUatMf2rFLa+3/DjsPR67ZTBvG1bslA89iXSjQCEAfmhYh
         zkpXZdBW1Xb/CNGfEzIatU49HUQIE/P8gVI6fyJtypSPWsefUXeCPKLTRhI1zJkmOjcg
         aLPAL5EqYUx8dVHnylOb6YfGHt6J1NIpBJVo/SrDkoCeVIDamGCqo2a+347uY4thyycV
         EnMdwpfBruycwPkDK4/zKUPY8V9paXq2PKEs+HalW+1L9LnxrA40oi/Onv+XcLLfaGbg
         Arws8wfP0aafkST69Oay9Gw5hDWV+2cjiBrxzikA9lt4Tbgubc57mGyqPecCSXbXOG/P
         YfXg==
X-Gm-Message-State: AB4q+uE8fCVzh4T3HAD8hZevEUwYq0W0g6bKYG3OexPsi5NNGAkgbH4V
	CQZspAWqgPM2MUyqxaw/9xZajrDuSuRpwqmkgAO2L35bLVA2LDFJXO1ViZwoBtj/Qmoij/dAOS8
	HxjOdzx8uR11f6egz4871+ENUB4TxucQvJRp5cEhTEctyT8R4SRfS7UzpKge5TjA/hQefyFLS4f
	GZfsjx/LHsMnKHS9xn1TpFuRbrAUDqGmtf4j6jzyK2BI2n5Hk=
X-Gm-Gg: AZFdTZfk66Ku2x3ptmssNPjd9jAZ/6kvbZg6M4Lrrh9AcCKqV7U88Szh2NMP3H6YmCp
	nfMH65G9VBxVhMa+kPFc82sEibgO2GzHw8zjOW8dChTuTf6Bzu7A6Zm/MjedjthLtYDV2OjsCC+
	835/pg5ko5TLsApPU16rXJ9rQfv1N5lJwHmCtYvg3RsQgJE3PWLGo3LKKEtmbCz0qGaaKhcRNRn
	RCJVRWpSpYpQ9slPt5pUggKOgRgcZ8kxc3nmxnIkgkqgDAcxH0Fgcmz9BdpKV94E7IrPTNh2o4l
	IHMZiVYFCzvRurJDfjBVpszns3z7sD2n5tgKs+F5AVEZ4ZWfhrDHe/wWlpdlp8PSK4hagBdk4X+
	vvKLuOXDSJ/mw3G3+sx/W5kVDhxpGQatzX0zf+0q/KV7iH2KKEGPyBdvRzEChVBasx8WGrhQoni
	3HXkfIvVg95oCL573LsBP/Z02+03gpozuTe8OPll59Nac=
X-Received: by 2002:a05:6000:2411:b0:4a9:b6e8:7c6 with SMTP id ffacd0b85a97d-4d1e291c3bdmr29693726f8f.8.1796748079140;
        Tue, 08 Dec 2026 08:41:19 -0800 (PST)
X-Received: by 2002:a05:6000:2411:b0:4a9:b6e8:7c6 with SMTP id ffacd0b85a97d-4d1e291c3bdmr29693662f8f.8.1796748078421;
        Tue, 08 Dec 2026 08:41:18 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (188-142-154-113.pool.digikabel.hu. [188.142.154.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm113329f8f.19.2026.12.08.08.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:41:17 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev
Cc: John Groves <john@groves.net>
Subject: [PATCH v2 3/4] fuse: don't allow FOPEN_DIRECT_IO on a DAX inode
Date: Tue,  8 Dec 2026 17:41:10 +0100
Message-ID: <20261208164113.1308905-4-mszeredi@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 7HcPXcYeQe9wu9zFxDw-FAizSOZJqfa1N0gK8HzaPqI_1796748079
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Disallow FOPEN_PASSTHROUGH combined with FOPEN_DIRECT_IO in the DAX case,
to be consistent with the other patches refusing size changes.

Fixes: e8bc74b6ed1b ("fuse: add extent map I/O support")
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/iomode.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index d9456735905b..a571d54cf587 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -242,6 +242,17 @@ int fuse_file_io_open(struct file *file, struct inode *inode)
 			return fuse_EIO("DAX inode without FOPEN_PASSTHROUGH");
 	}
 
+	/*
+	 * FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH in the read and write
+	 * paths, but not in the mmap path.  Combining the two on an inode with
+	 * an extent map would therefore send read(2) and write(2) to the
+	 * server, while a memory map keeps referring to the dax device.  Apart
+	 * from the incoherency, a write could extend the inode past the end of
+	 * its extent map, which the rest of the dax code does not expect.
+	 */
+	if ((ff->open_flags & FOPEN_DIRECT_IO) && FUSE_IS_EXTMAP_DAX(inode))
+		return fuse_EIO("FOPEN_DIRECT_IO on DAX inode");
+
 	/*
 	 * FOPEN_PARALLEL_DIRECT_WRITES requires FOPEN_DIRECT_IO.
 	 */
-- 
2.56.1

