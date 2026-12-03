Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339389;
	b=XFCFIG94k7R7KWNA4kdz+XKiCZLNfVBwC+5I/nBiWQw00hSK7vjKuNZO1eH7nWtQs6D1
	 zp2Yzlx3keXS+ZQIcilQLocx+edhkZB3VYl8aaYElidBcUb909JtvxOx8bDRoApuuYNKN
	 +7f+NcH5H2Jk35YRgcH5xaJBtJFsUoWWMhh9bX5L/7mXemX7/l1bwPHiygz0vcA9a3J7A
	 QYTMHSbdqzv8d4GuK2MHdjOqniHU0SjdR2A/J2kHZBIzw8+hl5Gy+IYxxLezbHuK3rbuz
	 iNf3p36PZPeHUIUk2x7Cf195UXbVDUj/owFOcWfi6IdfRUMnc+bTPKCvECPnFQ41MQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339389;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=poilFvjpvTYnvreiiotcAAMEDlocETCN4+5/FpmF/TA=;
	b=X3F3r7BK4qps6gXTMem41hjGJSQs9wjduvD5utwKwM0NC6hmHxH1u9MRBKMFiW1H0D7S
	 thguQRjVnvexAC9zLZR7w5Nycs1A+6pOPBQK9rF8ZtHX/uJpxWBCY2qDUb0ZymJYAFTVN
	 2dEwb6sUQipxHSmMEy92SrL16DJqScW4cJ8qRad4P860V2NNXUI/gNkOxjvRjr79dbLPu
	 7r/zfZ2CboqdZSq9+d46yht3EgFz2agFuh4+qTS5dSoJ1SDod7S00WiBz7pd3whYcnoSO
	 4IzhDAf+s5MYo4d0fwnMjo+D3g9EMLPNe1T9uDf302Wv6/z1vVLPq8iyOAChvF3ccVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=TNhWUna5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=R6FMnE3K;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385BB606A32C
	for <fuse-devel@lists.linux.dev>; Thu,  3 Dec 2026 23:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385BB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=TNhWUna5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=R6FMnE3K
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 50E5014000EA
	for <fuse-devel@lists.linux.dev>; Thu,  3 Dec 2026 18:09:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 18:09:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796339387;
	 x=1796425787; bh=poilFvjpvTYnvreiiotcAAMEDlocETCN4+5/FpmF/TA=; b=
	TNhWUna5b4XUbR6QzZtQhslgknaYpyojBvc1WcGwjCvGeehIgcTjwT06u+5SG+gh
	vrVOty97zfk5JlzYxmuu3/uhAFc3/2kCjTaFHsjwXCe7IoPMbV29oBEP5sTKCNB8
	WV0Y4nxDfozbX+0KPpbJqMbgfmEEqwnw1pQesA0rVNvTmlQ4V+vNjQDp/DGiu4sE
	EbtrWN+e/NIeo3i2WYDqTi7EzEaVFj5uV4B3h5K6Vsxl/5yyzjUrq7kaY/gIkQZI
	ZA1o0WPCQDhs3evijikk9Tecw7kY5ckP4Bh4SyzLNFz5RxVqkjaYs05DPC71xHIm
	VNaxsK9dQZuVP7lUMJnJ8g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796339387; x=
	1796425787; bh=poilFvjpvTYnvreiiotcAAMEDlocETCN4+5/FpmF/TA=; b=R
	6FMnE3KKiv0oEmVjrhxEpnyTIH1SqgVjw8lkB67wwtY8o57AOzfK1uRV0DMRu6FB
	Fed2CyVDOn/zdOzsEZeua2pigQDHu7Ba0aCf8Xgnl3gOYHAMVOcn9ZyapdUNdXja
	3rMhJr6dEEz14CoDOfdwpfoq2enPZIJ0NQcSQ0DKfhkwhu4nHzjLhG1XlJxIdZwn
	VO/vn1DCOfuZbRrxJIXrUKbD1ra1np1Bofc2T+zyv6VeExeg0lyCPujvwdK6gKam
	Y4G3noNv9cDkp1ZDGxTIO7aPNyWmXiDH9Ul7h4RCQ7IlFSSZcrgKKPSbwt62MlBs
	VM0uJ0ks2ST+FqsKfMnug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796339387; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:bbcWN2NmfD4gjXBKgt1Cb8PFGfUZVHei1P8SCtu28Cg9u/2
	qXJrCU0ijSo07iDZ/+v3MUIitBZvlBjMqNOytB/TldXtuzo92kb6l5shVnzik2x5
	TAn0Yv1blRcNok+vE63ZNNX5VOHRNYHvE2AhVTHqmRhidIJAGX18nMo0zVZCCqyq
	iU9+CNHHNmTfvZQxjgFGUNnCGQkG3Eh9vBB7EhkqvGt8VcvZR9nztFVziw4zx3kE
	xd6LmnVvgSHQrhEW1EAuJfw0BDmLFgdtkSAfBiYJ6nAoB4lerh6YyESvwIT47jiq
	ifElH+RkDZ/CLjzXWK20kFSbr/DM7z4aZwDcSew==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:IWCQtLmk78/LcboM+CO/Ona/8kvtsKb9+nzAERuLqGc=:EsGfVznitwMgZikUChx4fC+OQlFRatChd7eHTHkmXW8=;
X-ME-Sender: <xms:uvYRa3SHua1G-2h7POGKRdLCw9zppeSRefv9yb-yFv3FOnY-LTaKEA>
    <xme:uvYRa2K8vnpvsoO1R4GH8koknTQijS-_toj-uU70MkaoV_JHntydo9M5lBx6XOwh1
    EiDIXnOejws2K51ZNk92EKynFfx9I_YV0DI4-UKll5hKpav9QTL>
X-ME-Received: <xmr:uvYRa0K50B_5kSzg-d9wXAZFxEWOlTGYPWd2gJuwn_lVWiEId6MUcX-a4iCVOQHREOfMOYxNBra3yOKxxotP-Rut4bLQ4sbw3kbrzZcTDd0nNU9X7A>
X-ME-Proxy-Cause: dmFkZTFyFSG6es1L2wi5C/zMhfs052F+ZpDTf4hjhjL8+YC7cbPp51F9dRBphuuPobMCHA
    7Iv/WHBrz3ljrjtUtMoxT1j+dSTA0AYs7aaUpgVoufyHNMy7LwRVKWDci1tW7EXq57ATrX
    a6WkUw4jg+5nocc+sU6wmAEyyf2wxbDFmWjsIdG7obg+v4q0Omh+zGdIxyYmVEz/8qr1Oc
    bGaTsbLGCkSreRiWuCTqNCzqRWOSMKWvNJ4TgE8zigOU6V7uo0aCY2IukszRMuYcjCNZDa
    4H75w8N6T6A7pNIsImmapvUyuLBfJVYLH1wEeBUYDwb2hR5DLgUGhQ8SnAD8lLwa0Pv0K9
    kO68q3/N70CsEnmtThQG5/NR6km75f8Kh+NeCWe4bSME03LAbB1qc0LUuQWiYax62KDOqm
    HJLLpY0Y0mFhT22GVXHHln6GuLmZMYmBr8pqCVBMiyygfGhULMKrUt5ueMLhNNklSqwNSJ
    v99Z/zF5k84x1UhPI+ijF3efaNA5In+r+klwvBMK62BTzE1aEtxkyVzk1Md81j9uwGEPZp
    wxY07WxhbIFnPT3apKIx8+nMUQy/oTDlGPBCuYI17zbPS5e/HbtTLghTUBBbiMcWMQzyqO
    zLEX2GTrY8NmWm+oqKiTpt0RmX1roEVm/FFr61mxtvqXsy/w7Pv4HM6MTeCQ
X-ME-Proxy: <xmx:uvYRaxiW6KpqOYP4Ya63Ea9nWnEPCETD5XWNBQzhsACjihoAPp3yAA>
    <xmx:uvYRa-OIc6wZTVEkgX6MUPreJ8CgshBYkyk-aYma8n-5eC-PpgLsJA>
    <xmx:uvYRa8r8685tcJrNC8aa2ApfCT3RSHE68UnU7pYhb5nvlOoB9nx0oQ>
    <xmx:uvYRaw6kSLhh5TX7tdguKr0A6QsFYuH2uSgEldffczQATs6AjJRevw>
    <xmx:u_YRa-rhBxVsnzxVdAPE5t9aY9FuPmJxoaZe47dqnJaiSmD_L12u1vwT>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 18:09:45 -0500 (EST)
Message-ID: <d7dbacbf-47f1-4e87-b922-d502c16c8e5d@bsbernd.com>
Date: Fri, 4 Dec 2026 00:09:44 +0100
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
Subject: Re: [PATCH v9 0/3] fuse: atomic open
To: Jimmy Zuber <jamz@amazon.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-kselftest@vger.kernel.org, Shuah Khan <shuah@kernel.org>,
 Jim Harris <jiharris@nvidia.com>, Horst Birthelmer <horst@birthelmer.de>,
 Luis Henriques <luis@igalia.com>, NeilBrown <neil@brown.name>,
 Joanne Koong <joannelkoong@gmail.com>
References: <ac4c08e9-f348-47d5-966a-af84a381391c@bsbernd.com>
 <20261203200353.2399142-1-jamz@amazon.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261203200353.2399142-1-jamz@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/3/26 21:03, Jimmy Zuber wrote:
> On Thu, 3 Dec 2026, Bernd Schubert wrote:
>> Review comes today, sorry for the delay. Do you happen to have a libfuse
>> patch?
> 
> Thanks Bernd!
> 
> I've authored a PR for libfuse here:
> https://github.com/libfuse/libfuse/pull/1689

Great, thank you! I will try to find some time before Monday to use
FUSE_OPEN_ATOMIC and to create a new version for OPEN+GETATTR with that.


Thanks,
Bernd

