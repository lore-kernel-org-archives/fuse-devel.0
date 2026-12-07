Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682231;
	b=QEgt2rQmOmfcGl3GDJe/wxoJEQ2PC5eSSP/8XTzdF9Lykb/8xPiwP+7tg+I6lZOWw13K
	 Cs9SQS3Q9OqTzrSJHQc1RIvOhR+UliNbs666atFyOrDB/K3RHWN5TEvNJCdam+/o7WzI/
	 Ox42GvKLT/T6JZJCWymoKyZu6tyd6VI92pLwEjfqfyZ4DXwLQ3uk/WsrW5gHDizS91gfS
	 XUUWGA5Ptny0mtxt2UQWt0Z264OR9DILabnEqzF+jricJPa1ruRm4K64KfM0g2s246Npq
	 F5L5IcCaMbiBUJC1P3GyR5uGRLQMmT/q1cBMoetaJ/Z3SKJ11tkdNTELSjSrTlmqQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682231;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ujO3NYVQFjxunzoaHHAQeej1S5T/EXWNV++hqiBEeeg=;
	b=2Vx6gw1xnfD3IX63QJQveDz42a/R3V7MD+BRSnp3uOpc3ADfurY5pQqoNjYIMTboUSD8
	 qtuOIgrefXnm+blu3R4ojEJocuE72FayciWLplOYlxcS7gRuoP+B9QbWgKnZd99aC29Kx
	 tvlx2KfwARUFraBu7CRGYpiniUZgsWBvqsZfIKFuZyLZZqcy+I8X6T6SRoo0vSzkZx5gV
	 duH63KygfQ3kYFebX82HAXHKXtGgQ4OOl/nnrrGwiVUEyf9MK7AKRZeUCcv5/64rl5JDV
	 GjngoMMbvf0Vw2K5lb2pYkn7MFaSd4V1gaPEwhZzBuIzxQH1LW+d9HDx//xLqUgj25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=l2J48A5E;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iEh2RH8z;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B43606A692
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B43606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=l2J48A5E;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iEh2RH8z
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 5A5871D00274
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 17:23:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 17:23:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796682228;
	 x=1796768628; bh=ujO3NYVQFjxunzoaHHAQeej1S5T/EXWNV++hqiBEeeg=; b=
	l2J48A5E+2nt8vjLFDN4mES0PnPeEkEaP1xmxqu0bmeOrPODQND7Q76+PY66wW37
	Lq25Jbhn473ZX3WaryV220pPG+Yi1Z54eC3f/0qNduRGWMdRxV9jpjn8U/iIeSju
	Z2bl2PYcMcYgS5TKiOY3bf9AiU+5GtREMjwbdASXuBS485phDyH7K0OYwchHfM2D
	Brbk9KBkXfyQed0dK3oBNHmwkLpe3FB8gEaf2iJ1ukYGGgcaBhnDbvY0GmrLZSN5
	yLJwdGEdnqrWp3Uhj6iiAl0RbMiUQJgX/kKTybNUlL/4YvtLu8VOplkAvOn65YBf
	CzAMf1nBmLhULh91OCny4A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796682228; x=
	1796768628; bh=ujO3NYVQFjxunzoaHHAQeej1S5T/EXWNV++hqiBEeeg=; b=i
	Eh2RH8zAClI3bGPwpzi4KNGpwpc4+mjr4a+XQO/3E9TT2hOSU8gaWhneUhGh0d49
	Gu6NbfCUOhd0EeGspK8np2UEGkuVYPKVvgJLBtwQQ4YdGOIRcnd1xajNHuUvVvNS
	E9xZZINmsOY/hbwFKnfJHVAzoPsl97uxlcmOh/ZuDGG/9+LaeQBr3BxzPIim2RIy
	kClaGlhP+09fxijfVxW1zbjMjA3e1TQ0H7OGvwVqRSNUPGoHS4TCD25nUnxOZpOz
	uGZrAbmSVCPUE5thBTdHqh4V9BnKBsEjL4EcqZLFueRuDh4WpzKEx4FWNWsZS5Dg
	+f5IZ32GE4RHTu4sHJsjA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796682228; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:VPXsLIgsVFZh4eUxc8KpTx+N5U/4VhGJsMVNjD93AQ2wJhN
	w6h+7PDO61hXV0jwOO6v7B+OmfL/hqkuZ6QrV+e8lGQn7LbBX4SCs5Tyfe7C6WbE
	J8oMF6xjfwpBByTBr6/UwPjPejMql1QVkuM/l/UxBQJJSXuyuiXhunHMJlxiNbpI
	/N4waAKqZ0fKzQ6hi6lLkNI4OoGIcuIIRokN2tkCmmxT6YvZxoI7DjEn3A0lonBY
	dYuryr50LMR3P7qhIlFtb3LGZ2cDGIRAJu9MqGzA5glq9ZwJIuhXUMJ+d3XN0ShR
	hFk8OIgCoVTxcW6uB9Cvcdd9laxrjPo3eoIRBdg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:KI8eW+Wta8w/F8bmvRKH23ecUk1g0xynPXKgiiqKYbA=:nIhMCqKgNVqBy6VaL9dWfnGOtUNiTcBiwNiAy83MW24=;
X-ME-Sender: <xms:9DEXa2tb1YR4G5nP_hu75HsDKXQ5kdp4gVPOKxRy-PB1DBiq7lIIug>
    <xme:9DEXayfPzLJge_-FQLsj87HDkxlnhsk-GjHtk7tg91ZnOPWFLvyLw23WWOj_InUQ9
    bm8wpACSnd9npcyJCWs_nSuJxm5L6kb7hpZjoymGtP0cCxUJFrIsw>
X-ME-Received: <xmr:9DEXa2xLL1uXbd7QEAi9auSMyVxEeeuRkGikaEGCU040LVEl04K_XfUnitQKTs3NXBQv4jWNEp3kUY65ZksrYVfQ9QRaN8gV-aggmQFZDB3lApR24w>
X-ME-Proxy-Cause: dmFkZTGgZHXwghEpCDN5Pg0bLAjp8Qr+jateAgCWI8dGGwOceNcCR8CxMoo2B9mhyC4gSz
    Bm1pfGJOde1S8tkyLWWkgJR5fZtMe/4VBsEj2bxLp8L0D6M6nDLVBHBMzeliJITSCSi5s5
    d7+ikxhL71mx6vgwpIjOmSDnQp02pJuuRRckBW5kYBMDKWMnOy8T/RN5f3h+fvg5KisMPo
    bAZNpEoxTTvfnfAqwOPVn4/SjbZxQ2hXyOdbwt9nxADQrDqIYejD+MxVsyDzNbYIRbQaEO
    gT6VYoM5dzAD3wovHSc3UjzXVw688H7SJvSmlWQCBFUEHItcLGi4CeR3wAHuEIeu0th2Ks
    WWFRG8WB5S6vgilc/JJdK/4JCH2nb+7QhK3E/dODwhpoBbV0kQzU0k4K0KO54Vwd0qgMiE
    O7LFLxszOvAT/3d/hpWj3EPaHiipym4qas7ZJU1SmEivIj+IqGh5jBeett45sji47nFCCG
    b8vWsmFX+NJ5aznYvZK8gG/euKvUtmsaqsceNOA0eNDcYGTwCFOWMeNPHskICn0LhBWd0c
    vX5bZsygOzay+zLPl9+E8Bn394tvUOCqydIKdYzq9es6vc6GJ+Luk7l1FskwhNDT/Hrs1/
    ReMKd7oourEUESynRmKyi0RsMzQif4K+TTmwLCMScJVsTnUKF4NUqAyDj5YQ
X-ME-Proxy: <xmx:9DEXawEzllniWEXUR3SMw6wuJjuRBJMeqGn2CtI4CQ1hHqiG3vJL1g>
    <xmx:9DEXayzT86b_6OXv5SjZ4aHh-Z7KXn0hcSAbY9YagYF64YkzEQoFAw>
    <xmx:9DEXa5u_sEirbcRnUFmyxatxYreeMj1a-vrLBb8oGV9P06B8exE-VA>
    <xmx:9DEXa33qNVRJqctoRqURzquTHm8jNWoyruPxXAoRhWEEijDyP31E6A>
    <xmx:9DEXayiCIPSEJfF0TZmFsG1A0wWXNYbrmHfK8s3l9SOyPuhmc-c5dNmw>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 17:23:47 -0500 (EST)
Message-ID: <96bc4bf9-2b05-4d85-93c2-a81afc58f9e6@bsbernd.com>
Date: Mon, 7 Dec 2026 23:23:47 +0100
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
To: Jens Axboe <axboe@kernel.dk>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, Yun Wang <arsenova@a7snv.com>
References: <20261207-nowait-fuse-v1-1-93cac973f9d0@kernel.dk>
 <8c72ffb4-5cf5-43c8-b81a-86f3687026e6@bsbernd.com>
 <91028593-3f77-4e09-8124-1b64a859cf02@kernel.dk>
 <e9d73266-ecba-4004-ab13-f48e82897e66@bsbernd.com>
 <52d79427-5848-4d67-9d01-827d3b55d0c3@kernel.dk>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <52d79427-5848-4d67-9d01-827d3b55d0c3@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 23:18, Jens Axboe wrote:
> On 12/7/26 3:17 PM, Bernd Schubert wrote:
>>
>>
>> On 12/7/26 23:06, Jens Axboe wrote:
>>> On 12/7/26 3:03 PM, Bernd Schubert wrote:
>>>> Hi Jens,
>>>>
>>>> On 12/7/26 22:33, Jens Axboe wrote:
>>>>> Treat IOCB_NOWAIT like O_NONBLOCK when waiting for requests, and set
>>>>> FMODE_NOWAIT on /dev/fuse and CUSE channel files, so io_uring can read
>>>>> requests inline.
>>>>>
>>>>> A nonblocking read of a sync init device that the mount hasn't attached
>>>>> yet now fails with -EAGAIN rather than waiting for the mount.
>>>>> fuse_dev_poll() had that same wait, which blocks poll(2) and anything
>>>>> arming poll on the device. Wait on fuse_dev_waitq instead, which gets
>>>>> woken when the device is attached.
>>>>>
>>>>> Writes can still sleep on locks, as they do with O_NONBLOCK.
>>>>
>>>> there is similar patch series already
>>>>
>>>> https://lore.kernel.org/r/20261122152514.467423-3-7z0423arsenova@proton.me
>>>
>>> Doesn't really seem related? Mine is for honoring IOCB_NOWAIT and
>>> flagging it appropriately with FMODE_NOWAIT, so that non-blocking
>>> reads can be done.
>>>
>>
>> Sorry my fault, what I meant is that your patch could be slightly
>> smaller if based on Yun's patches. Both are definitely merge conflicting
>> in fuse_dev_poll.
> 
> Happy to resend, is that series in the pending fuse tree? If not,
> depends on what the ordering should be, but happy to rebase on
> whatever you guys want.
> 

I don't think Miklos has picked it up yet and I'm also still hesitating
with the part in io-uring, because it basically reverts what Joanne had
added. Maybe we should do the other way around and first take your
patch, which is smaller and then rebase Yun's.


Thanks,
Bernd
