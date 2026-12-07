Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681901;
	b=YK/M3PBovWHIqaNUWzvHvZfYiutt2XVLtxImQSr+XEI5ggaKap1xqQjQzbfa0FnK8mt3
	 mlMPOJNsg++PU18JrUxfAaKkxrqYc3wbB0r9X4FFvC8c8WVjkcoO386rX+GWuCgNR3xxx
	 kAmeSw50M3nzUs1eUSrJwN4egBB7lB75cgheU7e3Qaibuaochc56rhvxJDaCtIw4/C3ic
	 U1MtMRBxwEQoESGMklhtfie2hYN0eBgU3efwWAqaJxcUd1W7aUzptZS38B+CnLeEd+REG
	 jPjGnatuZktGt8YmtQlimp2bNoqF/UaUWKpOQLnjGr64nwQk6fC9gZ9kjhzuiGTetCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=O/c6yi8eph9oIL83++h0F8Q4v0Fle2CFeKC+SyrGk1s=;
	b=DstwiCdmbMX7VHbp12PNPzjE8GRxef5JKwV42A59OFdf94iFiAHSddrDFVJaRuk5sPBX
	 il+4LKac0sEsKB3LWBIwO/8N9kO46vwiZL4EhVMKGAlgyIkusMkC7jDVNpOzzMnFhfg9f
	 nYDw7WGuismRN3MbjlPxBtoBpSrt4S21fuikuQT5ZfuO+L66/cfya2A59ng7rjCXJpCS1
	 lMIVdgAQEWPlAtAkoC9fhwR58gVyME2S9/E+eQrs8XL1SU4lR0rGjlYrMgJ3Fl+VBnTVq
	 9ourUAHYm6+mtq5ZJ2ooOe5SqdLbu+7RRdzoEZeHVZGhRzOmzoY7xO03z3uOoFgdM/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aNPa0MJm;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC7C606A31D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aNPa0MJm
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-18818daa3e7so201596c88.0
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 14:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796681900; x=1797286700; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/c6yi8eph9oIL83++h0F8Q4v0Fle2CFeKC+SyrGk1s=;
        b=aNPa0MJmLrf4NAdKHBI8P4xfZ3tb6/LvK3hHQ1kyLG2SfsqQAfVhUmQr6N+3NCBniT
         jdb6kRlacq+JwEdXwmrN5/+qXV3qMB7xWv2G/AzCyzqMni0yC1LoCpiZfjz+pR0ockcD
         xyVaaKq6SLBEVcy4xVARveXI66bUiciDRHWB+X7Ok8QdtJahN4CZ8Q4xNcFi9vfyiVTP
         SJtkzSGtT+qcy11qJvusheOWAMY/J0hynZEEXfsWFiLTtSSzdWx40ShFicz/Db1cdjtB
         /Okxv+gX6Xsp7NDDYr+OsN4PfC2m2Ou+Vvb6x3T7dzAclMXxZPs5amQEnP2VZeDEidKl
         0ThQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681900; x=1797286700;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/c6yi8eph9oIL83++h0F8Q4v0Fle2CFeKC+SyrGk1s=;
        b=GlGMMR37CUIuorMt8bEJSkJd9XF4Tl6b7uiErjWAqmRMp4U+P99O1DSA+tDsIbRlXp
         /z0ZsBES/gam9R9TdZc7Px62sq1pzCtWM7iWF1USUkaQd1QIBrxFJ2NHl+DBzkA/fgT5
         RctSqNOImoaY0heZl11IFheZEzuEaBCMYatYfrVXsuSrvRH7vbJ+VCrXRPrXrVT16c9q
         adC5+fq3h7IwTyS+G98Eh697bKTP9IihOLHgMpF/Abzl6YDpwyN1hBu4btZrGtKg4gmb
         1AHJPake7T7wNc2n6md3+ipszVnh7N4kdNmGh4dtqrNZ7fxf5YOk+NuWQ4yMX2dGx98y
         ns7w==
X-Gm-Message-State: APuU4Z8VyD3Xp03sp3EyPMiKRtoJ3LgykiAoOGa+aa2IPdYf3sv1NlXc
	SjV0klIoiFs2GEcXtLqMjGYfx4oIHZlR0EuWvzmG5QO/A0xX/f8WiBI8YfWYgJXmrFOkYfMG45N
	GeFopefk=
X-Gm-Gg: AZFdTZeUUiViOA6Owa3pB/04vNNNuQHsBr/UjwZZ+nfNkcTNMBFyoSl3GIPWS4PvPzk
	qztSVg+7mYmzvGfpDL0Vc2ymCgQPNrJHVJRhEZWuT81sVYGoLqOmuA+QFXhW4fxmjc5/8wDHR03
	d45xUV0nGWMOmtIgPc7cDu/T5LuTtVxSaSXH4Cd+Dfstpnqv3J+2SGzK9OorkTAvQS/2ZUuOaJd
	FCt184NHdAcVsN8eHOFfeNtGlmvaj9qMj3Gsf5pxnKj/WDx6o7DL5slimURmYFvenlxZvpX7Vqi
	lPTqIo21Fguh2UaN+vgxsPuTrkKZ93xxLbsiKnSw+3BI1PUWRL5SA8FDWSeTfjCNckBv4q9gSLB
	OP9DpDJxFKVQaHs6/vU6dnBlTro2nL4EdJInVxnMO+LuZdSmYDZSdNGiBg0NYJH53jPmptZ2uZH
	Az1wKgnJW+KXoUaoL13Zbh4S9hgyOLIBfFteelbNH98YjOzRPQBHdPjpXNNekhBwlriUQGai9/E
	6EoWiRgMh67p/9/N7UVrjPvgpR6+05kal8QgVhwWyq5M85P0Fz5B2iCC3SDapqtfc4tyPD+afji
	1TbPJIiqbPXvveKhO8nwvbWc/fS22eMBsj9VUiNlZrOfCA5TkXIeer86YL2V2/oUD+gv0OEg1QX
	cJZ0aETPiy9Gyu4z4Bg5vR+YjLYFCx1ZNdrUnfaWL2B4mu7w=
X-Received: by 2002:a05:7022:b1c9:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5f373be64mr800197c88.1.1796681900209;
        Mon, 07 Dec 2026 14:18:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm37803464c88.7.2026.12.07.14.18.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:18:19 -0800 (PST)
Message-ID: <52d79427-5848-4d67-9d01-827d3b55d0c3@kernel.dk>
Date: Mon, 7 Dec 2026 15:18:18 -0700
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
 <91028593-3f77-4e09-8124-1b64a859cf02@kernel.dk>
 <e9d73266-ecba-4004-ab13-f48e82897e66@bsbernd.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <e9d73266-ecba-4004-ab13-f48e82897e66@bsbernd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 3:17 PM, Bernd Schubert wrote:
> 
> 
> On 12/7/26 23:06, Jens Axboe wrote:
>> On 12/7/26 3:03 PM, Bernd Schubert wrote:
>>> Hi Jens,
>>>
>>> On 12/7/26 22:33, Jens Axboe wrote:
>>>> Treat IOCB_NOWAIT like O_NONBLOCK when waiting for requests, and set
>>>> FMODE_NOWAIT on /dev/fuse and CUSE channel files, so io_uring can read
>>>> requests inline.
>>>>
>>>> A nonblocking read of a sync init device that the mount hasn't attached
>>>> yet now fails with -EAGAIN rather than waiting for the mount.
>>>> fuse_dev_poll() had that same wait, which blocks poll(2) and anything
>>>> arming poll on the device. Wait on fuse_dev_waitq instead, which gets
>>>> woken when the device is attached.
>>>>
>>>> Writes can still sleep on locks, as they do with O_NONBLOCK.
>>>
>>> there is similar patch series already
>>>
>>> https://lore.kernel.org/r/20261122152514.467423-3-7z0423arsenova@proton.me
>>
>> Doesn't really seem related? Mine is for honoring IOCB_NOWAIT and
>> flagging it appropriately with FMODE_NOWAIT, so that non-blocking
>> reads can be done.
>>
> 
> Sorry my fault, what I meant is that your patch could be slightly
> smaller if based on Yun's patches. Both are definitely merge conflicting
> in fuse_dev_poll.

Happy to resend, is that series in the pending fuse tree? If not,
depends on what the ordering should be, but happy to rebase on
whatever you guys want.

-- 
Jens Axboe

