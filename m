Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612998;
	b=Oi8RQZ4rIVLLOSYaJxJMW/JDAp7zPSKYhJ99suZuiOSl+Ecr+JoEauGSE3oD3l+9Nnub
	 wC9++HMI5O/MHSUj008kMvx7pVvlvxU9NuPGNeoG1AYYogvJtHOTUTrqPA8yJqaPZ1Hq1
	 e4j6gvJHAZeIyvqLcpAcpiuA9B/k8EDnxU6vVdSieVdXQO3/Gw8uR8oE7yeDvVASRGHJe
	 cZYsEac/tD0JmOAgTn+yBdTMh3JRcmvoHGXUrxOAbmlsm4xo/YQb/BtSB7y9+6J5RqPZL
	 qer1T6HCD9qH7RM6XXLauEsyLk4KeIDDI2Zjr3DJEA8PQyvRzYs3lOddOTa4vmySw3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=QTpHVdyRqDDlj+UxmU+OIpQzMEK6k3twSHLkyPjqJ8I=;
	b=CGudxtI07zhTTDv/Tww0vwfmW/iMBReI0Gsd8m5QKCaBaX7X2BMQ/xl++FXkQQ6FYQwK
	 66s/nO3Clld+tyqr+abG/tcFSBn6Mkk7JNRDWASnPb5NsmnQfZfQuaeNczqVaT79ZR2nj
	 rrTtUwD4Qf7mhorp1Z0LVV/wxBmEpgnTGNC3C9YbjAeVggx4bywW3qfMsy5wtOqJxB9Iv
	 Ga5P0p4sxsweKBSvNdFEmx8qF5In+9Lnr8Ptc/S/jAO34iBM3fkQnLyn16DficYb+uAf2
	 6F6qGNDqikm3koSRY5STsgrmfOZzE/Fevhn5YpZk/g5XD9ed8xH3AzOewuNaggTAraA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=gkfix1jj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3B7606A32D
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 16:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3B7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=gkfix1jj
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949dcf80821so214039785a.0
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 08:56:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612997; cv=none;
        d=google.com; s=arc-20260327;
        b=NP+4U4NBiIjNFVrmwSncJOaBvbDcowhCZdcg8y9Fb4Ntqx1FfJK5f6Cyzl1lmDNKqi
         LHgznWBY0xYm7hMWdfWQyShz3aB7hXvjPEr0T7a0UgaCJX9ppe31qonXe8KBWVgDNmXx
         YrcQ4hdVfUMaCEXF56BkUTRIn8VmnvqhgoA4Vgh7MbACKWoDI9BrhaBFyEZCvo5dgcIq
         0k/0Yun9r28tLLaUsmjF/tEYisxpmrj4WMgmVi0mOQsBEvUywuppTvCtzJ1+aUlBI4XS
         rm0T3FTdltXCyQBqRiZr0rPWW/P3qjpnDtiCKLeCGB4ZC/sBiG0gBqtYH/o1IiEWPpxw
         cDSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QTpHVdyRqDDlj+UxmU+OIpQzMEK6k3twSHLkyPjqJ8I=;
        fh=qEXaCcHbm7rQSclTjgZND43crpPJ9obOJty2J5U/1UU=;
        b=VAnRjeshLGq+d71eCgLTTg2pqBp8OYXqst5SIrHrtWAixfGuY1LRS0ZAUhYW3QynJv
         qwAPExPoGeQSFG5uLKcDghvaIMeje535dzjCUqV8ate388g9N1Eetig1grqbYyh8dfhg
         yuThmTft9sG3d0Qoi7CIr0YesCt+05e0NZXXVIokXfDkeoiuKjjHH/OA55RXhVJg1mhs
         m5BtzZ8NiD8wjEgC/TfA9aqQ4LAU8gNQlTwrx+IGoz8RcRyAmLSjGWsDk2aFnQf7NKzz
         z98CtteM0SiolWVOuxecih9UiDu+j3MVj7+tUkbiedGl/KkK3uteqn9LYswyP/bNxCMW
         /gFg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797612997; x=1798217797; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QTpHVdyRqDDlj+UxmU+OIpQzMEK6k3twSHLkyPjqJ8I=;
        b=gkfix1jjMow9ywz0JNfYH3OY/mK4RcRomg9T480Ufu6VdgPox/WwnZv7i8xKSeHdiI
         alMlpn0dd3Bcipd4hKMEyRIvpnUOhg/yH41n0bdVORxjXnrJVcIA5fElv7fuo1M+5jGQ
         IATJa4sRSaKRGcoZuSgXtwwo2rgTWo7lej/WQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612997; x=1798217797;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QTpHVdyRqDDlj+UxmU+OIpQzMEK6k3twSHLkyPjqJ8I=;
        b=gbQNNbroN8J4iCukrEx1BFraWC7VVw2qsmZMuQN4h5NxwG+AvFtKDuahumTcajFupq
         NTFcOQwovrmF5Im2+TbQ6YLlz3fB7amn+75v7lRPBaY/LoUqkPez5spcJrOm4T8VNx6J
         Vqs6C39RA0UMHZl1m7ET0Ei4xXFWGrXrJtyOP55GWuSJe81QovC6LKb1T0cnW74wxJF1
         yWJhsuCx3IEcSDrdDgI5E09V8Gq/IWD87jM08LVabbYV+MUgpgWQOQKbE8U7hW5lViYl
         Ikz/LvnyYrQlIZ1kHkWu/0kvf+bKDzG1o9HclKzzh5WMXBVvDaA4PDb1EVAQ9kHPdkTt
         IcXA==
X-Gm-Message-State: AB4q+uGgWcDhuhjr6yfoAFndT04Vnv7u60j4+Uoc4S1Qbzyn0HPApOBs
	19sbtBIXFMoUsbyKFbsCxagK2MOVwjGrfGwnKWT47/g91rcsWus5pKTgZBkcODTIbWO0mAyYap8
	CsTPA46JVThrVeEpN0XrimD801j+65VmNzXxznrRoag4jRhtYnnse1Ao=
X-Gm-Gg: AZFdTZdOGjX/on0i4k4EM+G2XHdoeobamtrs/7bkk78sCwobONyk4BRda7iiz3g2Z83
	WVn/EgLY60S6dHWEQu+92e0p4PUQn9KKsdLhNsiWAgdmvD8BKbz29l7PUE3c/TW5cTyqMA816fh
	eSc+uVg0rD2Ii9aPCikEam94gbl1JXRZg/rU0TtJhT0le7v44reBtNsQ3AC9nw3FJg9/dJKWY3O
	WSFz/zDpzE4IwG0A2aMABzr94cshxV/HZjytWQXCfy5oqPpBvqw+lnIKF2bghGXf317q9jC4qdT
	VYv9CzsvwwhlZGn6JyNacEKuO2VaC3C0/owIZ9eQoncNWlJopW1pO1hOK4IE/ayhokrBgosXZys
	LkH5+2FDTR6N5nF4lhc8VmwX9pDhDpR4KbImqW6P5QFFZMpYDc2yD/P2AymoLH/xJBYcRafa3xx
	lY/m1DWbPEPxUS
X-Received: by 2002:a05:620a:f04:b0:949:7759:7fb2 with SMTP id
 af79cd13be357-94f12aa8dbemr1043557085a.47.1797612997413; Fri, 18 Dec 2026
 08:56:37 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
In-Reply-To: <CAJfpegvTnTVFqpPFaQpOQncZy0xcSEK=z9kz-NTWz-cR-f+hPg@mail.gmail.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 17:56:26 +0100
X-Gm-Features: Aa3M54pk8eLV3TeIzX5E6e_Ab2JSN04lxY2vYjR_M_jDMWSPOIrIrMnQoge2bJA
Message-ID: <CAJfpegvEG_uG+sxm=FNcyOpXS2d+m6rQFzs2ghCqzOCXdq0FFw@mail.gmail.com>
Subject: Re: [GIT PULL] fuse fixes for 7.4-final
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 17:51, Miklos Szeredi <miklos@szeredi.hu> wrote:
>
> Hi Linus,
>
> Please pull from:
>
> git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git
> tags/fuse-fixes-7.4-final
>
> - Fix bugs introduced in this cycle, all simple few-liners.
>
> Thanks,
> Miklos

And missing gitstat:
---
Miklos Szeredi (3):
      fuse: prevent UAF write to fb->backing_id in fuse_backing_id_alloc()
      fuse: check connected state in fuse_get_conn_for_passthrough()
      fuse: don't invalidate the data of a DAX inode

---
 fs/fuse/backing.c | 6 ++----
 fs/fuse/dev.c     | 2 +-
 fs/fuse/inode.c   | 4 ++--
 3 files changed, 5 insertions(+), 7 deletions(-)
