Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202676;
	b=wcyhb8Pq2tCgCGjB/kIEieyiCcU6YV+k6FeBLHD5auec2ccZ0TiU0nel6Q2tRaMMbtW8
	 QM/Av6Y8Jef6bCQQTevHJHKTQAuCFW4pH364s2wDa0x5EHu7OWyZ9IxcTtxc4qD8jEkUQ
	 9TDYLxpCkhv9Q29tRzH6iTMq84AcPnVhnGALq01SsiKAlNqDbyBSm9o+V2DggGNt0TrHU
	 4/YrGXhmE9TZmWPqg6R2qoS+WBtRRBtU2TBagpNzLiWNzQ3KUBdhqLyDxtbGxeUc5ndV5
	 3/xt0WPk+pLudvLzrMu1TbhzYmpOBQrfhSx0DEUw5ntzh7l5BvrZF3/HezpjgogLlVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
	b=g7CZihQX68NLBbSekqJC7sUuTuqC4P9NowGmjs+ZcXmYyx1FZ5FeozAn5FNGlVvPJ8J8
	 t7PCcrTtrnlZ8+ssT1uO/pvD3oDzT2xB0p0Sip1l+Hs5jbEmXE47j85FXdyzAzePeeC41
	 6AuFYwNdC+3LKNNLwKWWTp62/DMNhRPyCA4HasOVNtPv5qq1j+vCvWIku7CCYrjaFcZlf
	 bDbwu6TGeT8w7m4bqmRoKOJqsMFCQ+wN2vn0uzLN8tVoKZvIz0kshuSooCm5073skj/He
	 WFT2UNzoSRN9hvoAYDVgegRV3zTF0O8pd433OeK3D11fIL0McWeAxNnc3+Dmb5CsGIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BsJlB0g1;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93859606A327
	for <fuse-devel@lists.linux.dev>; Sun, 13 Dec 2026 22:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93859606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BsJlB0g1
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so32736205e9.1
        for <fuse-devel@lists.linux.dev>; Sun, 13 Dec 2026 14:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797202674; x=1797807474; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
        b=BsJlB0g1WBKbc0wpmHlBm9vHgX5Yx4Rn6V+IbBYuejJWVvW6CxHOyN2UEBVC3I5xnU
         DtLekQNZjOGDqfpMRyCMzDdFnth049Vtb9WNRGGYsOvKxNPblOi+jx5QeP7wb2emXEkN
         Z/tLMeEpkd65nz1sWBeZ3DpQ3cP6fOV31BcCEsg3PrM+u4+Jajz4MRO4Fo+Gv/dKqcKZ
         32YQUqNvFxWAlhODJcf7z1L5LnFdaszf/2TAlWopbCLgQNqbkkBjhIk3ytUaWksllg77
         MDS94COfaQUU5PaeLLpJfALoaymsISSXVQn1yz1KhrxOYN7J0hvWdbNFkPXd3rE9JLYB
         f33Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797202674; x=1797807474;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgzfVTpAr8qCGfhmY/fvZvAHXYJFg8g3RdzORTb18uc=;
        b=VeDfLcBC+S0a2MuSSX2OkEgKIzcZGLYh5rD7H1l3TNzGBANFB9Tx52MBQ4cjJ5YSYF
         nTX5r2cAk/XvxSfPIgJk3Hza99KxPTBVTFfo7K+tN2ePaPRIgY/RmisSkYhrKK8Jvo0u
         8X8xiN96uLPqLxtS+NoGIDOHduZ/eC46FFRpOcVAH1w5pJRwh1x16eqm/rU7dyR+McIM
         JoPCnS3RLLI9mtE/2v5mJw4232KUhNNxr1JlhuyJsKaH5ahhUVp6gxeB+ve+jj5Sc+hL
         hta+bZI/pP6fMqmxLUcppNFfcARCluce0zlO22ZFdkO53+otxxaW0MSuTDolH9NNRfAb
         vrxg==
X-Gm-Message-State: APuU4Z9RbGgA4VcnlmKZMJDoCUB2xWeJMJgSv+5uNwbzXHdt8HXJfu+7
	sK/FeF59C9oZjCbXK7T2Hbtwt566WfFJi+4hbPYzvHm7YLmDFQhMFpAkwIw2miC0RnMus/rG5Zc
	UqFaH3s4Ntw==
X-Gm-Gg: AZFdTZcmEXuCkkcsYb6S2OSpH3/KwbOzJu2nZU5+2Ld5MvaIx23mmPhA7gFjF9Nq9Pu
	1GbJSXasPvyCVC+5odFaakka5dMGmZfO+Awjbxk3Iq3KMTndhv1qI4BEDm55GyILH6SjYKs+nOP
	fmjXwJGDwVuLRyrkjLj+JIpE7w17e4SzYPNBJsWgzZMEd8ZWRh4z+LuSverQJi8RHr+MPAvg8cv
	iBpSptzmmt9mNae/cJ1DNeKkq4eQe47qfuxlYAQsFS2IYMrIsksBM5Tq3OdYlRNQepwhtoHLRfT
	qkpSCQQ70WTFbCcX90w6qkU/VA0s0SPc+Omu9sR71x3i/fq3gveMqm3dDVDtok6vGRIQVt5hpPx
	ZoPvweKRO+d2d+cClICMpuPhKZItKOZ0bYtrdjEzepdR53zsKaoGqjBochyvN2Libs62WHAgUON
	T9+F6Mes8pOikLThE7Z+2mWE9YpdAxyTv+/AoBEaa/BRs2jPXqjv9eo21rAtPLOcejcnx9HrcWe
	G1zK2GlwZKXvQ2lnl57woOFZZvcjUYcyzLc9bJ3YgLsl+LUTD35kLPCoqRmyaMPalUdW3fEWfX5
	EVwXPnArokSXKaZ/TA+JBg==
X-Received: by 2002:a05:600c:6387:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd84eef79fmr2098225e9.29.1797202673883;
        Sun, 13 Dec 2026 14:57:53 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm24017415eec.26.2026.12.13.14.57.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:57:52 -0800 (PST)
Message-ID: <3c0baf19-ad11-475e-9883-df09dd9da3ad@suse.com>
Date: Mon, 14 Dec 2026 09:27:41 +1030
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
Subject: Re: [GIT PULL] fuse fixes for 7.4-rc7
To: davispuh@gmail.com, miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, linux-btrfs@vger.kernel.org
References: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
 <20261213212553.43715-1-davispuh@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261213212553.43715-1-davispuh@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/14 07:55, davispuh@gmail.com 写道:
> Hi,
> 
> On Fri, 11 Dec 2026 09:31, Linus Torvalds <torvalds@linux-foundation.org> wrote:
>>
>> Now, there's one subtle reason why we might accept more than 255
>> characters: Windows.
>>
>> Apparently windows also has a 255 character limit, but when they did
>> their (completely broken garbage) UCS-2 thing, they made it be 255
>> UCS-2 characters.
>>
>> That's not the same thing as 255 full unicode characters, but if you
>> translate it to a sane format (ie UTF-8), it can become 765 bytes.
>>
>> Put another way: I think we at the VFS layer should limit path
>> components to that. And because 765 bytes is such an odd limit, let's
>> just make it be 1kB with the terminating zero byte.
> 
> Yes, please don't enforce filename limit smaller than 765 bytes.
> My use case is that I have a lot of Unicode filenames/paths on NTFS
> filesystem and I haven't been able to copy them to BTRFS filesystem due
> to `BTRFS_NAME_LEN`. This is why I have been planning on submitting a
> patch to increase it but never got to actually doing it...
> I don't remember if there also were issues with path length limit.

I don't think btrfs has extra problems accepting 1K filename length, but 
simply increase that BTRFS_NAME_LEN to 1K will easily cause 
compatibility problems.

As tree-checker will reject any filename larger than BTRFS_NAME_LEN.
So if newer kernels generate a filename larger than 255 bytes, older 
kernel will refuse to read such tree blocks in the first place.

So even if you want to enlarge that, you have to introduce a new 
compatibility flag.

I know this strict checks can be problematic, but that tree-checker also 
helped us finding a lot of hardware memory bitflip.
So that tree-checker will definitely stay.

Thanks,
Qu
> 
> PS. This is only reason why I still have this NTFS filesystem and I
> would rather copy files and delete it.
> 
> Best regards,
> Dāvis Mosāns

