Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682611;
	b=Z7RIIUlLqlZ0pS4UjKKGCzDngZrp9FB74cDjTLVLLadDJ75TJQ8y8+m/BT/bGn5jszCu
	 hVcoM2FOWt20oAeY3OTiRfHVjlfHCJ9F4jgA/XQEJ+gkaLGU1jSsBPKLOcEoMnNLFkrxk
	 zLG0o2jyyPAFK6ylLiVoKjTzGTy9zdY76cmjZuzE5kjrP5H4LgFcTvPvM58EUiXPMG76D
	 1xd3twk7FdJ7SpX07YctzG5Zw761ekmtXJPDmQhnDR/krdahw3ZNuXZyyQK9Eej4P/AXf
	 gyU9E+CKQXz24odtyBbs747GHLc4qCGCNni3rYEOA9dXaBJZJuffsPAEFCjz2vvCCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zTqI+LF5i1pTIhl4Ysioea9SMynM3CmUniOfylW9gFE=;
	b=oS3CQqlQWQ9OYSiqIoWxblZU7R3F4HtfTxHcgR5I0+HZ81/kttE02HIqYvvZQj2peNkp
	 1x0oITVydYkmU1T8bxcfHXERMNzvbVvrhseea/kZIbPb4+PZnnnta6/kTEv2cC66p1XlN
	 MAd4MCfbAjD7LjCa0gLPw2g21HnFpm5i4qaZEXQIjEpSb3egQgAJT6JfaoZLDYuBH/5oC
	 GtPakUelbQAVFdSqqPaJkuzidhq0+8mETlwfstfl6ladyOPsRYK+XBfSnxLEQRNg96Q0+
	 6sYwa3AdY6nvh0TPIhlOKKwxWtgagv4ci4gANeSZJITvrZJC/+ufX32knY8AJi2+3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="O/57Vc7M";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAF6606A31D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBAF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O/57Vc7M
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so5122621c88.0
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 14:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796682610; x=1797287410; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zTqI+LF5i1pTIhl4Ysioea9SMynM3CmUniOfylW9gFE=;
        b=O/57Vc7M6PZdaLSKBCe1/vHMXyXg3B84MvXjWDj4w3vPjYszvi91AeyuGb5NSgKvJo
         pejCJsSBdnIbHUtmQpxPQSzw/HKtSEcR/92/CCJB/VyXMaPrqXUbrlQFgrGUrKnKFLfH
         w25QfvZOb0EXV9OmmsLWeLzr2yqd1jZFdskjLSPVX9xQVGdywkBvHqc2G5fobylD4UbV
         vyfGCqFBTlw/ssFukeN10jp2OS/4t4PyJFqrTPMzM15Nh3qV4E9zo5cj9opdODiSa9EZ
         eilpGL/YNWL6D654GfQ1geyn94CNn6+9CzO+4pBrHEtUsiGYKT2Gpxix6qM3l4jzOvwy
         G2DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682610; x=1797287410;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zTqI+LF5i1pTIhl4Ysioea9SMynM3CmUniOfylW9gFE=;
        b=V3ig3Kz/J/fe1BTZkcGhbldzpYceHafcYzoO9MhvaMY0QL+2mxMYBojMJ4Cjn01NkF
         jlZMLOBw+WNTh2tQKxbp0XWS8Ms1wUVXqmu3oTb48bduCUcxa444P8lm8yhA9pLtH1hT
         +WLul6bon8wI7SdxIIdVMqf0twTVEY9oR/pM6AqKE9il44o7EewJeB2cayW91ud98hPj
         p3c0zYAWkRFF8V34ue4WKAey1Ak+zuHRJZti3kSiVT846AgdcmPqc9M2TkNvaKnmGAhY
         OnqYT0w57YO/7uX+TyvbMmMYpdsrmxNwZr1SIppYIbm84Fj3pNV2HSqkXG5OvUdFllqA
         VorA==
X-Gm-Message-State: APuU4Z8RC9gPmgM902uC3022T4sXobRWXf0nI4kFVfjA+hR2Qj/YBClE
	KL1WRQf8l4e1kD2dWTa1OGndaJcSfSUTsw+3UtAhUeMI0DyAcEDiRnCMUOUrNJPeLcA=
X-Gm-Gg: AZFdTZeH9tjI6Gpl8wAhAoe4QQN7gv4Uf0SCanqJ1LQnlrP9sdmIybZn/+zweZowgQg
	HxkwacyBpSEv8IpoZUYOvDOgq0gZxoks7Atnoxjk9MJXGLHCSL48xQupCBBmQYK7Eqos3yJU1tt
	rDMjWMxKH/ealgid9ykzGlLY8V8jwTZkchG6kNxMmA5vio90lUppRzr063/K6N7Kww7KHwdva2+
	R07A8MIyVylqwhu8IqF6fwKu5vFEmOtazZvTav5R6LZkUJyMhZ3U8dy1Y7oZR4z3xjsfMWL3cy0
	ET5xn8C5QUx2BcCVxTu4xIAyZs4PL2RSgyKkYpYEv9tbw0anBRn6RzQZtVRwEprXCFyvBz2K6tg
	Ma++ZAPJJ63kn3ho/ulmSdEMxingss32sVsG7FnzOSaARNACwu+DzGxyfB3CTZyfXITemgRIs6K
	AbvTflIqjmzt2KKXsde7oTL5L5Q0IiY6YkiXOfukeNbc5ZMXAFXR0DPbgKkfECSnMMaFq+ZVG//
	Ol5SacnEZsZ/TGRAPClBiyphIkxImVsT52tHS+T4BoSTxFvn+vRk4r0kABv/8lgxQ6JV74F9s/2
	nEsTNenyLvb+fll0w7njIIMYiAxgImBZRErfekB4AmBnLWhDPD53vV1Fo6+F7largZcDUvWZkcR
	cF5OD6jddtEZ6ycYzvBLB94i3B5MR6fP3Gk0kRLIDFibKDh4=
X-Received: by 2002:a05:7022:b1d0:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5d70c4758mr10748323c88.9.1796682609550;
        Mon, 07 Dec 2026 14:30:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm37877683c88.7.2026.12.07.14.30.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:30:09 -0800 (PST)
Message-ID: <54c904b8-5bb8-4dd4-9057-5a6c295d806b@kernel.dk>
Date: Mon, 7 Dec 2026 15:30:08 -0700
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
 <52d79427-5848-4d67-9d01-827d3b55d0c3@kernel.dk>
 <96bc4bf9-2b05-4d85-93c2-a81afc58f9e6@bsbernd.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <96bc4bf9-2b05-4d85-93c2-a81afc58f9e6@bsbernd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 3:23 PM, Bernd Schubert wrote:
> 
> 
> On 12/7/26 23:18, Jens Axboe wrote:
>> On 12/7/26 3:17 PM, Bernd Schubert wrote:
>>>
>>>
>>> On 12/7/26 23:06, Jens Axboe wrote:
>>>> On 12/7/26 3:03 PM, Bernd Schubert wrote:
>>>>> Hi Jens,
>>>>>
>>>>> On 12/7/26 22:33, Jens Axboe wrote:
>>>>>> Treat IOCB_NOWAIT like O_NONBLOCK when waiting for requests, and set
>>>>>> FMODE_NOWAIT on /dev/fuse and CUSE channel files, so io_uring can read
>>>>>> requests inline.
>>>>>>
>>>>>> A nonblocking read of a sync init device that the mount hasn't attached
>>>>>> yet now fails with -EAGAIN rather than waiting for the mount.
>>>>>> fuse_dev_poll() had that same wait, which blocks poll(2) and anything
>>>>>> arming poll on the device. Wait on fuse_dev_waitq instead, which gets
>>>>>> woken when the device is attached.
>>>>>>
>>>>>> Writes can still sleep on locks, as they do with O_NONBLOCK.
>>>>>
>>>>> there is similar patch series already
>>>>>
>>>>> https://lore.kernel.org/r/20261122152514.467423-3-7z0423arsenova@proton.me
>>>>
>>>> Doesn't really seem related? Mine is for honoring IOCB_NOWAIT and
>>>> flagging it appropriately with FMODE_NOWAIT, so that non-blocking
>>>> reads can be done.
>>>>
>>>
>>> Sorry my fault, what I meant is that your patch could be slightly
>>> smaller if based on Yun's patches. Both are definitely merge conflicting
>>> in fuse_dev_poll.
>>
>> Happy to resend, is that series in the pending fuse tree? If not,
>> depends on what the ordering should be, but happy to rebase on
>> whatever you guys want.
>>
> 
> I don't think Miklos has picked it up yet and I'm also still hesitating
> with the part in io-uring, because it basically reverts what Joanne had
> added. Maybe we should do the other way around and first take your
> patch, which is smaller and then rebase Yun's.

I think that makes the most sense honestly. I sent out 11 series
trying to sort these annoying lack of IOCB_NOWAIT support issues.

-- 
Jens Axboe

