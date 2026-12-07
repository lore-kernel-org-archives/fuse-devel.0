Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681182;
	b=egse2INhNL0nk2Zw42hteU5A/BDTIKQ3JwKauLE6HX3mxo6dy+SBMRnflYe9kOnM5OH5
	 RG5se3/3J6ld1wpZmRqm2Pxwqdh52GkdlNo+ezup7FqFA+2aMbFQMm50ICFzDP9tvsTuk
	 hn9Odeq9AwgYFqNjAoXV0NvGAA0VU4HMCuQN7JOL72SzwpblVvGXOBCVCaico88Ap2t6d
	 eCIY/wosS5dxBUZpmD5rvDyp2pGj/31c1L4NeiLMT5Uuron/IFGws3OdnFnUPy3dkXE9O
	 KF6+AHqwyvjEjZxTdEcbZ1nuU+ipR8MZbd73klQwVuPnMLBYUJz16yAhiSRfPx2Ub9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FmrsvtpHSgm9U9f5a/2VdjstwQvUHXiWc78T+dWb5nY=;
	b=bou56CjB9AV1vbelBdGHoni3MFvXupsB2Rwr8m9CiB3j6AW3f25lzjpY0yJJfpm/grOC
	 0Zb4mjXkPQ+IiEv8WWzHu7nDKaddiPiazfpUufC4eXjJv9r2OgIlGu0WS6GWn1ergwCoX
	 eKuOJwmV5/bxL0tpG8z0uDgT+dmJ77XrSTfbZYYYvg48VAqnJ/Ai/MgjC7RXpFfM3MKpY
	 tvJVpW13zLssUaHTs05Z4nE4gT388OHGoLMBbZJa5pC9uH8ARpZGFSXCT31g1R9p3+JQF
	 fWUbaMSnRqx4+tuYtNR7kqYM0R9Uibewp6ZiwyI0D5uo2quuFh/Ic9Cun12/9FKNt9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=X2H1OL1I;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648A5606A31D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=X2H1OL1I
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so258532c88.0
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 14:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796681180; x=1797285980; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmrsvtpHSgm9U9f5a/2VdjstwQvUHXiWc78T+dWb5nY=;
        b=X2H1OL1Ir+OPtZfBAWUMP7r/j2yBnv30kBcrMxJocKieDuLm5MxVEONpUugsT4uie0
         8UJGeQxd0ImhJuCS9Q1pkGkMqCOmqIfAx3Q+ilI3Fr77ODoSR5O6Ud/+IuUqQeAtBBRK
         8uQ+ZMKVTJwpEM7MQ9AA+jaonjLwvuJHDeSBtTXLTRfjXWNs20dZbe6rlWD/cdowzfEC
         Eoyh9ARzfjCz+GsyBDpI3571IKDyqYMyHIsU7JoLHIdQHfsP0gu6PHfkalUZ8rOSCx2V
         Qw4Wg888kKyD52UUV9ekQ7mozKjafR49enhgxy5hAvLS3htmWymKvf2Do0F3rytSnwBZ
         c1rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681180; x=1797285980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmrsvtpHSgm9U9f5a/2VdjstwQvUHXiWc78T+dWb5nY=;
        b=lMGKOt7pp/wL4sA19PMkfj00/31uW1Iu/IwMfr9ljuNZt8elWlTSLMg8AvHeEHHGRo
         quzc8CwyMN43JNsWV8xgvEQbEAw03mzzWy0zxHUJlYoon550Pd4L3dICxAZcjruMtEL9
         udJD9Ulnn684amkRv/UzJwIOGhapNxiTPgGTcukTvRsvYNa2P2K7b4035lJARI1aU8DY
         zyoWLGvUcNEw/H0YxascYx2KRpaV/W/rUU5GDx8ChRKXKHI8K41aAi2ugfzD+38J5ytb
         aGmCTl0GUMd8oVLkiEHKkkSmnsn4LOiQhPxDVw5FuNIMLi92aR0Qq3MXxd8Mi0qeYH4k
         TeBA==
X-Gm-Message-State: APuU4Z9V0csB/rxwZSnrKQKmtS1MxuBCXlpq4zIs+75dXF8Rk71SPayR
	egmbyk7kVOo3G0GSa2coCLGxfqjXhof50Jz8PGb+0xk1g9Op3HZw3u+xQXbV00No5Dc=
X-Gm-Gg: AZFdTZcRmdAKPH2j9iGv2zWvmsw2enIcPSmrz+hQlTrnD+UG0i22aaxaOuKceKSiSlw
	8X2UaAk8I7Mqc/qPffzdIPjSX76uZ8aR8bIG0C0nuNYdVo5vP0tkzk+dayAAV9LG4VTo3c8uO/F
	c1gHdU2CO4Wv/xXhpr0Y2X9N9hCjXjq9qOevVm8MlzM37vcAMdfbM0BtwqY4Q8vK0Vsl1XngHNt
	mpG46t/niUTdtqP9bIdj8CXNz1OQEDvGG+a7g23G13qaPaHnEoCpYow46VEicB/BbwNCOCJAzwK
	SDSRsIoySyXciudZ30cw5WzooMq05nVEOEGayCCS5kTD2dLPqsD1ELr6WAYGjgdXYtO3In3X2Pb
	BSTBPkLTSmLpOf05jBi0qI4zjPx97sKmquYy1lwPkngZnsY9poixSD8nilUUGfcIUWKZj4Uk0dJ
	mSpBp6WPQ+rwo3xsxh2DhvcFQrAITEmHa3ZykSOeuY/gEyQOBqmLgGKJF/EBEegfrwV8NFwBsnN
	pRRa1knplff95tDPofYseP4EEVLhaSdVooXsOA9dMApyYtD0I9U3aHOpKzmUikQEg+/lK8SDkoY
	rMWysgZlO/TS+zXF2dUCQVPPryhtGvDULaPnVIVlV0EJLGf65Ph5xLDAg3SCw9J06fX6RgUgVfx
	sPwt5lznYET1/yZzMU09uAtAPn7KRuW46jhwPoBio7h6My47b
X-Received: by 2002:a05:701a:ccce:20b0:1b5:a8b5:34f with SMTP id a92af1059eb24-1b5d710abf9mr11020096c88.15.1796681180422;
        Mon, 07 Dec 2026 14:06:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm42309412c88.8.2026.12.07.14.06.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:06:19 -0800 (PST)
Message-ID: <91028593-3f77-4e09-8124-1b64a859cf02@kernel.dk>
Date: Mon, 7 Dec 2026 15:06:18 -0700
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fuse: honor IOCB_NOWAIT when reading requests
To: Bernd Schubert <bernd@bsbernd.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, Yun Wang <arsenova@a7snv.com>
References: <20261207-nowait-fuse-v1-1-93cac973f9d0@kernel.dk>
 <8c72ffb4-5cf5-43c8-b81a-86f3687026e6@bsbernd.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <8c72ffb4-5cf5-43c8-b81a-86f3687026e6@bsbernd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 3:03 PM, Bernd Schubert wrote:
> Hi Jens,
> 
> On 12/7/26 22:33, Jens Axboe wrote:
>> Treat IOCB_NOWAIT like O_NONBLOCK when waiting for requests, and set
>> FMODE_NOWAIT on /dev/fuse and CUSE channel files, so io_uring can read
>> requests inline.
>>
>> A nonblocking read of a sync init device that the mount hasn't attached
>> yet now fails with -EAGAIN rather than waiting for the mount.
>> fuse_dev_poll() had that same wait, which blocks poll(2) and anything
>> arming poll on the device. Wait on fuse_dev_waitq instead, which gets
>> woken when the device is attached.
>>
>> Writes can still sleep on locks, as they do with O_NONBLOCK.
> 
> there is similar patch series already
> 
> https://lore.kernel.org/r/20261122152514.467423-3-7z0423arsenova@proton.me

Doesn't really seem related? Mine is for honoring IOCB_NOWAIT and
flagging it appropriately with FMODE_NOWAIT, so that non-blocking
reads can be done.

-- 
Jens Axboe

