Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447947;
	b=dRRt1MKIR3Dnl3wyIyhBYPERZ+CFwEorVYDymYQF2LynRwSVlLj8n28bAFQLB45Wx4w9
	 LrLZM3ZuAKLBxvaczJSFrb7a+alF1r8LMgiPOm4rO2f086NyTCL+yQgC8y9FmENzcbU4v
	 0rI0JqMBELfOxOCWD4XU4JShdhiKLJxGsjig/TZaU4Z2kjvBJU6wevNAUKijDv45S087d
	 8VlpSxJciO1bOJmvim9s9Fellt1U4pzwXaXQs2g8xjak4ueGlg01PzxyuXxTomeNXtIHO
	 NyCotFBJ9w9F+MLUBDOFMDfsaW6EShyYEbtiqPXVdK1JLxGSJApqU05Ek5zR3hl4MLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
	b=d8mTs/7LgpuJ8OAnRQG/w23duytKLZ0spg6adznOUdbRMfIni3fp2SrOCTRQuTfKyxIB
	 sqtUm75kurnzM0tdV75dAzryLefo7IcxLI3pzaAH3ZxZTkZnNR7fDolaV0LKBCjerrKCN
	 LZXStwweiWKwgyv7jhnyzKm++QBAqdbrnkAdrpvATnOsIOK1LDq0mNiO8PJm6vDouIRZ3
	 fqMiNR+Q5gHofBls0beiXWToyYfintTkYjeQsO8AgmbOzQuj6AlQ8btLfcVmzj1z9TAMQ
	 aGu+z2Y70jsMKRkP1ofJVLhogSqwHcuB31TTQTGw3WjZjD8LUCaDlQHu7RILmoy8zHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AsHrHlmm;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140EE606A322
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 19:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AsHrHlmm
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1769053f8f.2
        for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 11:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797447945; x=1798052745; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
        b=AsHrHlmmx0nyfKikOOWuOqZt3TQjebV26rKi2ySuvQY5Ko7wFVqUVVBhbiZbQeOgXR
         6Gtv/Fcy4D2HaLfCE2h2yX9BKFuM6Emq607JeVwf5IAS0JS2oaaoByBRP6HRuQGPX/UU
         3U4KW3m66OUztUa4pyiH+pt91KkunTPHlzo1Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447945; x=1798052745;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1ES1PgrRWFIxCR+X24vlCPhkrQj0m4KOeuPNBe1INc=;
        b=jZDIcFQt3kozwy81XCMYlpPHwNIBaSDU98saGmQOBu9rc3619XM5s/R1H2RX76TPk6
         A66WS2TLaXlfUXYJyUiXH8v02d+dqpo8f1/NCc9068wWN/SpigFw5pavwg2ektUK2F4N
         CivYMVhTmRfsD/69uqwBFwtQgCBXKYZC2whZCOtFLGoI5OmZYRgoNqlpUfB6eqxxTCjk
         bEMMBaOgibBwDy/tU76YtXnoi5SfDOZJmU4bX+aBb+aJK7234DAMj78XMCa+wX9gJeg3
         ARq68+eA1tLmwLfQUwQXlScVO+p89cT15ZEcPQhJ8zrVReNShYwIEodMwNTfX1BNU0sp
         uZNg==
X-Forwarded-Encrypted: i=1; AL+hErFZ7yLs+1LNqErSm8C+8E3VrQX7bhFxy4K86Amxzc9bNfqxE/hGSQD8c2ZwPiQCVXojeCHCLW7PGnlM@lists.linux.dev
X-Gm-Message-State: AB4q+uFAstAMJlhY/3ZQoG+Am8pMhQahDYDJtcLxLeqBezZDvxd4pO9i
	rvMqzWb8DLLsp9ZxC7/kWRmw/Y4YDyqbyO/iQnosYYQ6UXAHsyesI9qEpFjQ8n8B85M=
X-Gm-Gg: AZFdTZfu7WS5IaLVbis1y4grtbmRVoXi78ZNQKs/FSUUszXmAQZG3LDggcPTL6zOGOb
	b7PqfWGA43OKdcUP10y+88l/646Hsr9RalfjvITixTke/hQihTIaeAdaeAyey2zFBHjQw4/XIgP
	olXaRJggiXcJJS4oN5mARNuV5mPF5sx5o2V1XI0RrRB6hXY/uI7LPCvRReLm/oAimbKiSdtuEYo
	lV9e7H5n2ggGWuBaKD23hG5KJWZ1W6A3hZ1K3U18TI/NpepXMrtW3bK03PCHi000HokHnh4u0+p
	ue4TkyB9WqcjaYhZxraZakwo2OjLeZcCWwizS+/CnL61TDxnpzBTQEIxgaa2HEf6VyKlwsYtaJQ
	sPKo/PnoH0ahmeLagTS7fCPIx9SbhQUs7D8GAsh/TtsYbgnHLyjFc3f35/YNLM83xs7myigV9fn
	KZ09jKen58b2G+rUC9BzWowT7Tus02x2wVt6z9pDyusyKtk9D6V+EXK4OKuZ9MzVbj1zwD5Oao9
	g+VRDdudNp2bLS9Tf1S9jP64hrTnkt/b3O781z1HBInrqx8CDudq1O5tmoyeS7dQqZiJif4BpW2
	K6C52JW2yxGHjSz+TdmFqdzyylzEQf/35iSvBCPpIrR07bcwjEbr3GKXtUSdJdxnIYoZFjME+nH
	X7YUxDNrCyPIKmiMaJbetLr4rgn0YIZMS2jm1v70fRhjeGjkCMRKKj68/ecYLBmRLpwXDp2ZE/h
	yCpGpO4qbQ2pUCq1GBtVspJXRdQEHZmBkUlqrvwESZfrs7k5ivC6VmnJ2G1wJbf1agZvV6SRxMZ
	kfQVL1kKDyqHoaQ8+XMJbs7nFzE7ADPrkHsvkVy1q+nAiij
X-Received: by 2002:a05:6000:2289:b0:4a3:8b21:51c1 with SMTP id ffacd0b85a97d-4ea807b34a5mr7031979f8f.53.1797447945379;
        Wed, 16 Dec 2026 11:05:45 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm8612604f8f.19.2026.12.16.11.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:05:44 -0800 (PST)
Date: Wed, 16 Dec 2026 19:05:43 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: miklos@szeredi.hu, gmaglione@redhat.com, vgoyal@redhat.com,
 stefanha@redhat.com, eperezma@redhat.com, fuse-devel@lists.linux.dev,
 virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, liwang@kylinos.cn, kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
In-Reply-To: <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Message-ID: <ayLhBzc-b5uZvNlj@chrisdown.name>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Jiaming,

Thanks for the review!

Jiaming Fan writes:
>> Let's allocate the request without __GFP_NOFAIL, and if that fails, hand
>> the link to the hiprio dispatch worker.
>So if there is a worker, why not defer all FORGET requests to the worker instead of maintaining two paths?

Fair enough, I did this in this patch to make it easier for stable. I also
wanted it to leave the case that works today alone rather than poking the
bear, but yes, that may be reasonable :-)

The allocation only fails once memory has really run out, so in practice
FORGETs still go out straight from the caller as they do now. The worker
only sees the ones where the old code would have looped in the allocator.

This also is what virtio_fs_send_req() has done on -ENOMEM since
bf1dd4fbe5b9 ("virtiofs: retry request submission from the worker on
-ENOMEM").

That said, sending every FORGET from the worker would keep the allocation
out of eviction altogether, and there would be no fallback that only runs
once memory is gone (which is hard to test). So if you'd still prefer that,
I'll switch to it for v2, just let me know.

Thanks!

Chris
