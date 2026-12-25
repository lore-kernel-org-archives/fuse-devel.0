Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798241154;
	b=B5ZnCSkvIt1tsem2FzGePwveDfSbj9Sh8t27buzwQSNZJjmEY2EG1n8FNbgvFM51LVpn
	 c2X+SRF1oFTEvuXjv1LUPBZqHUsmIP4YbrJpZzYkyYWDLbMJtmvMsWTzH6o4EiEv8oruE
	 tCtFbKQOcFyeQ3WMX9g4b4Z/vw1+OoEBac6d1X4bH/UVatRekIdsdnGXCu0fljreYLTfk
	 eLWFL86Tqv9H1dYkY30ySo4xreHMeFTvCyJP9kTyeMPRYiXizA3icXy/7VMwD144CQmcs
	 O5Q8Ccj/AJElHEK9VGHwQBwTB6GNhdXNfVkrX176Hmgc0nDkywLnG6pfzjXSb+khpBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
	b=fiUYMuTWp7O6MKy003MqlQVPvzPe+huN6bBCJGJxBVwvz5UNXQqVOV7xMA9ZD0lwFLAs
	 kCdDcp3yMkHP53EcttCoIbiIt5n0DMzP6m4XHT3q8b6Wo4qGxLkEeO/e8l/CV7IAufPiY
	 ZSaFVwl5MQKUaVEsWMNA2eqmW31fmOD/BCgjPUTbwUQaoJsHy1JVsTAOH4NQuQYHIhl4R
	 i8PQ/Tmks+PRWEwJ28mUWcRQ5xBZ8Kh4sleK6wonPluXEpnz2qEhb6JU+eqj23ceEqsOo
	 7c00jzPwqviEZrwx1HtS7l7DIDY1RnDn6zHjXgBBfgwyRjWRhh6my6ik8m7GxCFk2Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b="axBJ/c1S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF38606A320
	for <fuse-devel@lists.linux.dev>; Fri, 25 Dec 2026 23:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF38606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=axBJ/c1S
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b9217a01f6so27742777b3.0
        for <fuse-devel@lists.linux.dev>; Fri, 25 Dec 2026 15:25:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798241153; cv=none;
        d=google.com; s=arc-20260327;
        b=qNtW5yJ3bwwz1RSQv0IHlV8a6boNltd4l92ZkpF5IYjKl4UaY8lD9KXIVwGLGAZjRA
         hir0KpP0sFb3od1gOfwZtr2g5WlmNTIctfAvnj+FFfMCIqf8+Bc31XBWH0QLzllBehK9
         p5CAjnJ/iDX6KK3jbxVWxpJPisiCJOLsPHdIePS3KKT0be7go0R9a3c6vVo+ParhngID
         dAx61KyYQK2R8TWAzeNQGn6hMqGBNsqZR+BJTi1i1X5m5H7PzNUCLJLqUWJsK2YBNwKL
         HbsEPxYG5PJBfNSTJ2q6vbOmgNkfdiLGx2gTCz1GubBGl5TMOOV3/4uLUWm6zk2ylVoI
         kJUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        fh=lEkT+mtNk2QJLtC5zSZT1X92Tel2+6xrtt2AUWYNAvs=;
        b=eFVfBiOfgrGMxcpM7LJtKDaHuo0O9fJSx/r5qYbfQ+W+E4dWweSNJvhuL0/UlsLXee
         KzMhxH/bBZmqfFLdGN7DZZOvZL72Xq3oNY2OxQxRtLQ8JaVw+T2zTBTs5VgBd0jpv+Vv
         QOwphixON1uf12Gs8E+B5j6S+wNsZu5YmRsNIpx4lVsa7MwILKnYWjxM3H15BkzR1jhv
         wBfpBROQM3CkZisRk65l6s+hkNBiKuDwMLe1wGodWj64cXWAneiK/u1zT0TbzocIQ4nm
         +ws7zbRWDzaHznkYvZLPbeD5ezEXVC9DqKjWi9jTwvDQDULl0l1GOdjzc1M+pG7jivp6
         WJLA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798241153; x=1798845953; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        b=axBJ/c1S0IOtFYRzTZ9nVE7oB/afbVvIfsgkdWDKUoXaRqFB9X1delJM6ouILN30O9
         KuQRmuFbWO2iLtuPlwZqhRiv3EwDKcy8QpmDaHzema3zr6+s8mHFJnEQBD83U3WUFfLB
         np9pBXiQq/Vl0x75xQTCf/ld0eJxJYSijueXVpwVeS6a78OtI9YLH+sgIJ7BAks9v49i
         4TuJbuupZahGareVcDPZlgdLtM7VFhH2ehgfau1fwbiCJxRc4BfHpAwqTy6sAgY/IM1V
         GzL0veSYIOUaDn2ui42H47i6k/AkYFzDzrNx2L+g+w84OZsAmYlbwf3YH4pGyt5WCjey
         ZMxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241153; x=1798845953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        b=Tb44rzkdXuB0TLwOT5FEI2lkWhoI7q2VZ+NiPYq7N9U/ZpwGnIWAvceQo9Ovh1Sqjn
         JvfKTLywjyVnnAnmYiuyt7VoxJdnFM8+7KzntiALg6h/H0M8uJBskn4JHwmJ9hxkg6Ic
         Kc5TMGb3DSoI7wHzSmYn6qFtAEnGzAuIr1rpvCJOPSOs8AV06mQWBapl1ZUmOTcNOJGp
         mWuLp0dPrtcNs6jl1ChYkI0AYPe+t+AdRjgAd/IMFt5xwVJMeJSr4H59XqHpyCSjhs7U
         YJ0KF/aT6qwufxA4coAVSUdaTieYJMfKvDNY1CyTRoXdRtbIrXi79uffwMF++kAge/I6
         vi4g==
X-Forwarded-Encrypted: i=1; AL+hErG8ENm77LHjnYdY+k+o8zAUOsT3FupHDNH77G8BEa3mFEUBvTGEqQ3NRXFU1KG2uRoe98AieObogdun@lists.linux.dev
X-Gm-Message-State: AB4q+uFOagG8AzhicJa3F0Edz2sDdCwDtR6fWFSqa7ZWyZxET64kny/t
	Gnj0yUl/k8wgiiHzNfsQaW3Xw7aTCNKgYFNXCf6wL5MpSrAaiAEslIQWqKIcp6VgTn1EJmcEt9l
	2D77RXTb6RM/ZhqcF+Pny+zn+ceS2k9rCztX06Ge9fw==
X-Gm-Gg: AZFdTZcwQSRYZbECOERtTZ294YM5+v5OlvXHj+CQ8AX8iSvjfFt89Br4GcGWZSbAI3l
	nAdAg/NAgVGR3iWSYiL99qnBKxqASyt3buIbaIpfNscQf28EH7TC47K2U0DSRd22XqRQy1bFsTn
	4J9AcEujg6E6WIuCNyvw8QHkTHoTQRRGUnmRiU9yjz7aG+oZb82g2YfcB82kEclZIs7YscRyVbN
	bHseo1/RVVMkSTGxENhNNT2hcDnmWT/3ahX1zGIGixv5mWEutrMKNf+9Jlwi9nJuYB5ncoQKSNN
	c1b1TQhmADwCkxN6LWnp8qu7qeiBHY1HSEvwdzmUUHEF44gl4mVaHjdKm6zt8YqNC+aKfi9yCXQ
	k1SC3ksLsvMeW6XV3dqBONr5LMH3Km00S3uzA6l0c3smm2EAFDanwpBDM5I74FDxU2O/AaTVkGu
	jd7wV0k+TBhmoz0pI=
X-Received: by 2002:a05:690c:9988:b0:8b9:318f:b095 with SMTP id
 00721157ae682-8b9318fb4e0mr29125827b3.57.1798241153366; Fri, 25 Dec 2026
 15:25:53 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-samridh-virtiofs-submount-release-v2-1-9066c8b75b0f@modal.com>
 <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
In-Reply-To: <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
From: Fnu Samridh <samridh@modal.com>
Date: Fri, 25 Dec 2026 18:25:42 -0500
X-Gm-Features: Aa3M54p40hM6w2OyTGUdkRtdUWkIHrILDon8ru8BcZFvLQ7NKxPH87hgwvDoHJc
Message-ID: <CAKyepcTKRAOWxtzyyo22DqTXFEdGCZ_AzT5-0U79caSVxMcegg@mail.gmail.com>
Subject: Re: [PATCH v2] virtiofs: wait for pending release requests on
 submount unmount
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>, German Maglione <gmaglione@redhat.com>, 
	Vivek Goyal <vgoyal@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Greg Kurz <gkurz@redhat.com>, Zhihao Cheng <chengzhihao1@huawei.com>, fuse-devel@lists.linux.dev, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> A normal close with ff->count == 1 sends RELEASE here should not
> be counted.

Ah right, I missed that. Will change it in v3.

> For virtiofs, asynchronous completion paths such as readahead and writeback
> should also be modified to call fuse_file_put synchronously.

I tried this but got a deadlock. The RELEASE is sent from
virtio_fs_requests_done_work() and then waits for a reply that needs the
same work to run. Setting may_block for those requests fixes it for me.
Is that what you mean? If so I'll add it to v3 as a second patch.

Thanks for the review
Samridh
