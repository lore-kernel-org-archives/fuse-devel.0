Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138351;
	b=zCZoqC4qAS7bHc8KVz/vboLyCQ+JK1lIIhUsnkplZZBC8UF7unlOf8tkjwK7t+BSHafW
	 g33/BizLQBxOJ2Mi5mZrQnirZVY5pGEa11StzR73URel9/ccwQhU24jccSmaPm58K7ixv
	 vpj2tULAcqfpsipmTmhPVKRP8px5smo20ApJKbu53cZoo98z9bYNnSn5EjQh+nOgB6Ks2
	 5wNXaqvkQ693bClZ0NDDkOujdI5cOBBedZRue7zZKKxvRx8eP4k1Ciz65YSavyD8QFa1N
	 aAiYQRwRUU/tS/cHU1dYeyEUDsE9eoPaDlmAySYl790piiLNB1RdNSOhNH9Pjg0/7iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138351;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 MIME-Version:Subject:From:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=RMc5atv0RXxkJzgw2Xnr0H4py1JhzgCR7+a1dgmCf3w=;
	b=xKqw5pzQBJ5teJp0iAeRAfI4tbINt/AHsAPJaORol/4LA4BUkxxtsQXf2Vyq0HR+TBbx
	 ISXOktHQ0HYJSxRbty33qTymulULqAj/QE58uwqCh8j0lBVMrWEQXlhEZ1P8bnU9m6ns1
	 T1BF+BjyBwPYMtk26onDhqfUixiJ1XVv56ZwtTkUx5F438/LZlBlQJMTEtsY6wT0AK/Yd
	 FmBuVKMZYkYt4KGcPNK9WFNoVfQjadzzr+U8D5rFmeq27h92y4PHEJlKva3fbSn3lkvcL
	 fz/loF1/UZ6BhrzMTXq7GznwlyONo9V7A9kSA5umvgsynFOYjKi2Us31xnryM8Fq/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDXRN+vb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4CA606A31A
	for <fuse-devel@lists.linux.dev>; Tue,  1 Dec 2026 15:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDXRN+vb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138349;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RMc5atv0RXxkJzgw2Xnr0H4py1JhzgCR7+a1dgmCf3w=;
	b=CDXRN+vbhuIEm60rPeuanx1jRoIfDwsOfEkmA+zLW+ltWi1Sx11R/tV8Kr8D5TCt3QOrEj
	RaJ+4mDa0KKKittUhsigQb7rlwN6pat1kBdaZXrjulSE2OoKvJYLElXVu4qAn2+aApq+Y/
	padnK0ZDlXAitOIpJF/xHzkypgom1HI=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-176-pcdT-UekN-Wf3K5DOLb_jw-1; Tue, 1 Dec 2026 15:19:07 +0000
X-MC-Unique: pcdT-UekN-Wf3K5DOLb_jw-1
X-Mimecast-MFC-AGG-ID: pcdT-UekN-Wf3K5DOLb_jw_1796138346
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so7360176f8f.1
        for <fuse-devel@lists.linux.dev>; Tue, 01 Dec 2026 07:19:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138346; x=1796743146;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMc5atv0RXxkJzgw2Xnr0H4py1JhzgCR7+a1dgmCf3w=;
        b=VPPvtN7b0ZCzAv1TVh4St/SIWW24nCifwVPyfGac3KmREI7SpAqz8zVZxOCB7L3/X3
         FjKCIIYn35YRRxgyDS2DFaOKjAgGup3T3YBlS+qwzBuuLTB3ylV+hiV0w8zuMg3MlKD0
         p7dyZBUL407hrAND/Zit2wt6en4fkV+v3KxEWLrQ01LWo6sUeuNueb9yaESeT3PAgNzR
         PZFjkFEy+nFScBU7fc+KAWoVY33kh5CRADYspiLvfa7msYaagSr+3lJFFYxySpDqTREw
         vy1b04npxI3VCViNlxz40DqSvorklD1mE4d8qpZ1WxKQthOMeuDGnMCltppmFNrw9Gmu
         gIdw==
X-Gm-Message-State: APuU4Z/X2fSMK4aZrlmlmUN0mmjQzk7YWe/IJGU0+XKXyoHsm3Yzghmn
	i5e6wEjw6r0mp5MXipWnxTRGWk5Gz7750NujBHx+2g8LuFnTCF/4IP5+HVHvst3WnkSPN2qZKvU
	cq8K+mMeKOUiMKILp3z4TIWzrKkEzEhYOeq5CL1LlU4WcKAe1q0WvmaNbBTYKvjsQuoH5UY4FWw
	==
X-Gm-Gg: AZFdTZfVZbbAp6dItvbo2/Bx14EklcYhusIEAEBaIB+Vv4lIfWH7CaJ0qP/81LqX7Ox
	RdZEcw8Axq9c8Bhbe5AcdB5NG+ipWdEALslqB71Tz8qiL9QBFx366+Cz43PrPQmjwU6LvKKe380
	e2M8S2dXMALnQRBST6bLpvl36/z1mqfDkk6A5WP5wzsfWMaWebQErxkPS5kYa/9k4zB6zU4eP4K
	6HQZHh9SB3WyVszDQeLJD34PQP/x2rDqmoDen+2jnnk7XaxdWFZZcEjxNs61IqjaF5K1D1XTUUn
	kCcVbVvxHpY2qLR81UbCnGaizjrcnvRMeTDKo0j524q7E71zCEQJgYGpzWO1Nc6XE3XDsWQ4Rnr
	vrGNhsGIUAmW8jnVWmOfXJDfXkL5E8fRYPG0botqoh/pQa1egJZ800YH2OOO4mnV+wF1Rj02E7/
	nJoUnhm4L8aFPq/eUil3jZZ4O2Ji4VpNdh
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id 5b1f17b1804b1-4bb8880ef40mr939444945e9.15.1796138346183;
        Tue, 01 Dec 2026 07:19:06 -0800 (PST)
X-Received: by 2002:a05:600c:4f0f:b0:4bb:87f4:3674 with SMTP id 5b1f17b1804b1-4bb8880ef40mr939444285e9.15.1796138345794;
        Tue, 01 Dec 2026 07:19:05 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:05 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 5/5] virtiofs: fix forget leak on submount unmount
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-5-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-5-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833795.1067704.6112154974039567553.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hSa43OI_iKg7VHSooSpDVMQEe-w5cOvUXIaVVofQPcA_1796138346
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:53 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
> so fuse_evict_inode() skipped both the FUSE_FORGET for fi->nlookup and
> fuse_cleanup_submount_lookup() for every remaining inode.
> 
> For a full unmount that is mostly fine: FUSE_DESTROY has already told the
> server to drop everything.  But a submount unmount takes the same path
> with the connection still alive: fuse_mount_remove() returns false, so
> fuse_conn_destroy() is not called and no FUSE_DESTROY is sent.  The
> server then keeps the lookup count of every inode of the submount for the
> lifetime of the connection, which can be arbitrarily long if the parent
> mount stays around and submounts come and go.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
