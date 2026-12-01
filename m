Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138347;
	b=A4f5EbZHRxNd+rLMF3jnWNQM62+3hVn8TsgMGAz2GW2BYUZhPgyBfTFNqbpsSUFiBdMD
	 5McmcMzFTgw9zt79vJ8bCz2uvOcQvRzmNnl2eaR/Weqgc68OnHWWUEn22xB8i7IFaC12k
	 rv9OH67pBrCTcUIbe2M0D/KfP7ey41/Hx1xhWWvP7fjXxiGKMSPIf+jhwsZob72sb1Ick
	 +A0hAltOf71J1M361doh0f+0YV9TnfiOJWFR12/HVI7U3Zvhj9kfrTDHU1tELhudvbGzW
	 DsXTLl1Xp4yHEi5vWDobYzikdi2YEQTlloS4qB+b+10rrfNSxrg1YuT2PWnhL1beL1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138347;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 MIME-Version:Subject:From:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=Lvq+E1x/Kss1QUljI5QdcKPhfiXltaUq/A4mmI6AYWU=;
	b=3LJQqjDlQZovpyRx/rhk4tOlF3mz7UI0jC8lb0Yhmwi/ZOQYbLAD3vG72rB7qik10kbe
	 xt2GI4X4OSuedHa3M3ZSdjUTwneJMubcQh4cnJFvrVCVAiO7QxQEl76SfEm5Iq2QSXhoY
	 nl0ZjsuIo1KGwBE4mfUzj+YWwI65eJUa8NkZPucTLy6M+O6+Q73tmIsVQVsRSVeFCQt3y
	 3SqRhtVpRjCSII4fyN1p4FbyNPYrlrMBMt16OgrF9gSZDRiQqpo3uYNs1WscbLTctSulT
	 EZOtYb6qJj0Z+TQtoKW9Eq2ztmnSKWDb4Lt2xIrBVNQEZvpBFEvcv2oHpsX7mKUTprQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b5MWBoLn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBE3606A31A
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 15:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b5MWBoLn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lvq+E1x/Kss1QUljI5QdcKPhfiXltaUq/A4mmI6AYWU=;
	b=b5MWBoLnS2PiBNl2S5TamEQ/qD/iFwVruyiLpQamGRt08yaTdfJe59+vsaxzkQ2ZVEbpUQ
	mPu1MV7CaXqYoLGR+CxlJQl367L2vasJqrVuhgpaQN2+6yck1Zg4MRK1HNwhbbZNq8NJLL
	uzY5dNQl9d3BFlLbjcNv0W6osqpz/ug=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-577-r71p5Vj3MBefLTkSXNeArQ-1; Tue, 1 Dec 2026 15:19:03 +0000
X-MC-Unique: r71p5Vj3MBefLTkSXNeArQ-1
X-Mimecast-MFC-AGG-ID: r71p5Vj3MBefLTkSXNeArQ_1796138342
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso99246235e9.2
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 07:19:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138342; x=1796743142;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lvq+E1x/Kss1QUljI5QdcKPhfiXltaUq/A4mmI6AYWU=;
        b=PQI8eyGI3SyiORbakctXuSgXg1hUdWHhHZEMNGsej/TOGA3Ysk0/tVpQxvOpDDRsPM
         53nhO1vgCXCK/ba1/gSucytQQxZTcyEyus2E4Uh1WmEmFr5BRyxmhmPdUrZT/YBR0Ea8
         H904W1ojvuyFQIBYMnFkUA60dwXnK0G+5oWNsNey9gFS60WvMbX3hXujov7YxNl4yegG
         IguH+X5feLVvGEnWeCy62kLuuXJTJQB3HOXNEHnGNdybhhTNAofphHLAz2ihLkLsiHVY
         /CLg5tlvKqdh85fkQnBiyMQDyIyGWn+JbZddKhJADwjclRx2MGiWWcwo+zzso03rTLho
         KRmA==
X-Gm-Message-State: APuU4Z9dUnWzKPh473tUDp14IEBHebjw22kcNGdySQNNVqtSEeV6h3vK
	dx4mu2vWMi09fQve9hDE1FnPph6Y3NiAprLSUZqtb35Xr/0qUelzpvDwTTaBN7TVyfMTUNGlNNi
	jTeSGQ3G/9yEEuukDHz/v2jMqCmdec9bX9MiWMAYvF7cMic/dPaOHMtH6JCKc/bQ=
X-Gm-Gg: AZFdTZeA1He2bWwiYtxWjc8+376qchkuw7mKxHmpNlQsJLQEvxvogbOljcOEhnYIp0G
	5F7z385kgi+UVVe8ee30PbgaQwdKjCUFq6GGy02jq0xlPEI9pz6LyE8pUavroEJ/88D5Jv0tNjJ
	BvF/D7O5BT+xVGDJZU5s6Tsj4YV6x7FIqH3xpptRjAYL+eN7OITn0Gc5mCdGzUYJluTaTOnfWdT
	wO0oF204x9ZwNQHRZNxfYO/+JxZWhKfPgCXhVFIKgkWDWaHs4oDWchO0q3Z+Nj7ZMh+zPJK5wHC
	psz8re7Emlx0eV+eldIq1QNg8zhAn2dZZW3flAPSThLcFuqw2pumW1n2JTWE9VNdJfbhmgHYRBI
	/mAOnfX2W7GxV1F8UcoLqtKk7BzPtpOs09a0zYUXLdsoza9WWnCkbZtyPjF1CSR378y8UAV9zBk
	e54aWd0a9N0yoUkZ7lvanlHma/wEabJ6cf
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr927617295e9.11.1796138341830;
        Tue, 01 Dec 2026 07:19:01 -0800 (PST)
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr927616545e9.11.1796138341358;
        Tue, 01 Dec 2026 07:19:01 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:01 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 1/5] virtiofs: fix DAX range leak on unmount
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-1-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833794.1067704.3727736282105295395.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _r_Kmlu6qTbsaPw-gkvF-AzfvjpZM3fzneKHMJbBYik_1796138342
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:49 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
> so at unmount time fuse_evict_inode() skipped fuse_vdax_inode_cleanup()
> for every remaining inode.  The DAX ranges owned by those inodes stay on
> fc->vdax->busy_ranges instead of being returned to the free pool, and
> fuse_vdax_conn_free() only frees free_ranges before kfree()ing the
> connection, so the busy fuse_dax_mapping objects are leaked.  Nothing
> warns about it: fuse_free_inode() kfree()s fi->vdax without checking
> that the interval tree is empty.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
