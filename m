Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698196;
	b=oV5jAeDZJKbILMVMCSBHIXhz4cQX1czBwPBeENEMHcPk/LfC0elERbo+Pu2yDzwU7MRn
	 IwQWZ/LodJSz0YEbZvColmc0won9EvTmC0C/J+oBl6xNtCJus1zS7FCUY103mZl7hoY8b
	 c3GIrStD2CprFJnnx8J5uTUTXw+h7hw5vCUTjO+qAzSBSng3sqDCZQxt7ygrFwXPYZ2HN
	 NlB0xrAZHvGqbfzuh2kPC2bmV9nJx8z6aktml9Vkka6WCFlt4ZxtjNGqjbd7F9pppNkBa
	 UIahB+RYz20dTfwrytsJsY7dbnoKeUKdwNImHc6wHaCNQRhhmSj3jxpa7xGPUMuux4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698196;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d4p50fHwB1tkuMuxyG4PIfP4DkxOHv1Ae4Hc8G5t4HE=;
	b=STNTVjo7QP/m5rYLhBjY3hPm2S4NgMgekKl+sT9TTc+CIqLO7+F8JOBvSVj8hxn00Kxl
	 2CzGZET1eyyh+Ia1j+ldqXpXYcvKGuzebtFaY0GMqEPxlNYlZpBhdvf68Ygd8AAYHqy9L
	 ydrTS9rZwHvruBdTkNyZNZjhiAZm8NmCyvKCb++R0zlEpr/JNsAT53c5V7Xtdm08kFWiY
	 8tEKm79yVup/uWS3A9K8S0lFfjYWsPJJSQgUUgwMWTJi1NonQRpFxRrDGc9gUy5al/dja
	 YzlFPhGsUTS8cg2qGRJ2eibCnbyErTHbtr0hTmUQh5HVnpjp6T/XiK6kuiabJXkBwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=fCi+JceK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=W29Jj4rX;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4695A606A32F
	for <fuse-devel@lists.linux.dev>; Sat, 19 Dec 2026 16:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4695A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=fCi+JceK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=W29Jj4rX
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 34EEE14001C2
	for <fuse-devel@lists.linux.dev>; Sat, 19 Dec 2026 11:36:34 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Sat, 19 Dec 2026 11:36:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797698194;
	 x=1797784594; bh=d4p50fHwB1tkuMuxyG4PIfP4DkxOHv1Ae4Hc8G5t4HE=; b=
	fCi+JceKmimt5+n3BB9P6lNjDd0Pl/9siINvkWMqgOqcubmHG6W+GIToPlN3JGk+
	e+7fXFcqmOLAtk9irf+UwUzNYeRMirrqTqVQMzBWGPp0WEatZj1bDuMZnIhAQ89V
	cP+7CTxgivGABRl3N7lIVSUmuO3C0/SON1IDG70FA84IdwX2nD2HbFJTuWORCEhF
	MLWr8IP8ijZ4lYLQdBVNiiROoYfywaIAqpX3/CSGZGnw/vJ8kHM/HGTILvmM/nAL
	PgZ5UV+TIQlCXVO2B0yzOpTGKLyAEcWP6mFAuEsh35DgRk2hJ0WZN+tnW71T4chG
	G3Dk7bGr3dxN5/VikZwLBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797698194; x=
	1797784594; bh=d4p50fHwB1tkuMuxyG4PIfP4DkxOHv1Ae4Hc8G5t4HE=; b=W
	29Jj4rXb1ez8srGgY5WfaC5abXum0TG05Djpzs+i/xttBEqAE1QJU08kHzCgxGWI
	8/l0Tmz3tONF4WP13Xmgh0wd6ZKzEX+S3da0Dw6ucQhk/GP9eG8SMhnmE6plvO3d
	1rf1DuZ/H3fWp8uzZNj9rUXupucetQT0Wf5z5bZUt/7Z1utXjUjC71Pz8cOgwpQy
	YZRD9D5qT/4gNobEacGajB27A0NLvfn0zgLms4lgyOf6h9hDTRs8xbRlKOO0RT9r
	kNsLEknW0XQkr+DzOve5khor+iEluAc/tUflOChblZnA6LnuEo8JrmThcHc1ozfN
	DXa8vhI/DKEKYsWPN/uug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797698194; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:zX3rihaXzSTX2Gbf+DcBOLxMryfj2Y0UzszB4I0PVHXUrzo
	RBOqLh+vMluMFSia4UL2Ps/ogaw6ltBRz3FHhTAQHXyInxMncCuveXB3xnxue4gW
	oioMGBPrsC1YwMnkpksVhk0jiFGEvanpoT4FRbv1Jin/50BtkOB603yY8F0p82g7
	t+BzHb6YW2MHqq3CCogrFNqBtC36ZbHu/oxtZwoVULydWPbeMdFSSgihnC3N5yor
	5wlJfW/qwidJ0RVja+FetglWn3RfaV+yQfIaja6MRP0LW5QfuWb8fAq5qCkP8IA4
	MNWz4YrB6XBlUsDO1Ks+hT1v3GTCKwyIIF2EJww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:7uiOnX/OubwKX5z35WJv8vPyQfXrNyt53Wjmz7qYqWI=:/half9we2KaadC+8m5Cv0EUI6AsVpQ59OSWQs25qVxQ=;
X-ME-Sender: <xms:krIma1ySYZZGJdA97AWuM_Go1kSWAcyUdEwMupvsh6Om8gNOwayryw>
    <xme:krIma4gBWJpPp8rGGJQyVBS41E3wz0seKq2iRllkcFT1mLJ32unsP9dkhagcAwiuU
    7twJm2Z1ibh9-zc7rgC0rXNDfoFExK5vCEjHkhh0Tbuh_C3_IsXBko>
X-ME-Received: <xmr:krIma4xaAwtIs84RdHPipq0CQly4BgAU7FhyN_gOk5V3LATMYdnI5yRVObv5AUG8EQT_w5wAvCi8AqcZez1XJL6fQ-nFigNlIQuOKErL-XSB_trNFA>
X-ME-Proxy-Cause: dmFkZTFbWIzdIMk0znnZ4k3h5Y68W9UHAsPTiTJDRlObS0iH8Q6YwXid0Ev8uSfcuLmX7x
    3kF2+mc1TpmPpHJ7MWxTpi+8XvlTQ/A6Z6Gv515iA+4oJE6futHzAomAnyjceaC8fCpneJ
    ia4gxZLz5VMvqoTxnw8ClhBwmH9WJBubOT7sGwNLuhChlKbFvi8NPkj4NnC5gITLWA7/Oe
    Ucw+pjmQheviAerNf9cSQtc8gpxlOus8JYlFJxLGZGBt+4XCUZTqQxffWWmgFihXXilc6N
    11NkYMJOuAsaYaU5av+9nvFO0Dkt3fY8zMRbiKn2Waap5wH8vU9/RDJ2LWJnQu1izNg/l0
    Vk3b4XX9XxTco0DTXKxtWsDcjgY1ieKCnRpc/xfcIHSTr/EtQaQUZzIkprSXutu106bPa9
    Mlz3tHMau8bZxGwHFca2Pz7WcxHrSK04ZhQO2Nv5n4nRyRJfuAnXYcJVeaVX0/yAjOguza
    W62v4rmjUJTtN04/69+o9XseAIvqIPq7fAGFU1oqY4qC+978nt/7WEjLzhDS6SViYLpAz4
    SgaQZeKtRRqscW/lvBNfsC+m3Ng2aYff2OD4KebdXuonrzRmEAfpEKrwT2ngDGL7T0sg60
    4nO0Z1FZ5Moyw1YkVLFimuwH2+y5EokKlWfe9Xp9r8Hhf9oBCXgBARBt61rg
X-ME-Proxy: <xmx:krImazLROP-RR_zjaTYyPim3xLcM7hCpr7YKaRJ-d39mK2N1i9Pn9g>
    <xmx:krIma3R_zfdz4vMWhBoZHGpNILddVbA9AB2wTdhrfGO2Hg8JNnGKNg>
    <xmx:krImazqGxKdQzQW_GZ_UIt-uazdGhZ8lRlD7v_34Ip-li3J2_FpxWg>
    <xmx:krIma0oD7GucK5qsGsDyQI3osZB5LT6tynoS3V1k_pQybGXfQpeJaQ>
    <xmx:krImaxKwAgI_OXehI7vIe0Ywt6MAvbBHVl1XNoodQgmjX9CgyjO48rrN>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 11:36:33 -0500 (EST)
Message-ID: <ed3f59c8-eb71-4c50-821f-32d59f086a14@bsbernd.com>
Date: Sat, 19 Dec 2026 17:36:31 +0100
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
Subject: Re: [libfuse] zero_copy_v7 branch: wrong data on zero-copy reads and
 writes
To: Yun Wang <arsenova@a7snv.com>, Joanne Koong <joannelkoong@gmail.com>
Cc: "fuse-devel@lists.linux.dev" <fuse-devel@lists.linux.dev>
References: <ebfRTFG2HXFFO_he0mUbbrm3UfXxz9MzgsRk8SgCrfwtBwaZ391vkLsUTCsUdqHmJU8f84f7PGL0BqBqzsrosvJJYD6vdoPvv_cTxgreGfs=@a7snv.com>
 <CAJnrk1a-mPHroyvdtC1+cFNSHYzQMX=HA8fdRc-GVE1QJCf2eg@mail.gmail.com>
 <IESSRGXT8-nL37l9IZnE7liGHBixvndB7vWHBh4VsPUedXrMQGa_LQOAHdlEi7MhQfrBaq0wPWWh6aNnZqynfZBg1BCZwiBcQJ0IebU5AI0=@a7snv.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <IESSRGXT8-nL37l9IZnE7liGHBixvndB7vWHBh4VsPUedXrMQGa_LQOAHdlEi7MhQfrBaq0wPWWh6aNnZqynfZBg1BCZwiBcQJ0IebU5AI0=@a7snv.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/19/26 16:00, Yun Wang wrote:
> On Friday, December 18th, 2026 at 6:25 AM, Joanne Koong <joannelkoong@gmail.com> wrote:
> 
>> Thanks for your interest in zero copy and for running your tests and
>> looking at the code. I haven't prioritized the zero copy libfuse
>> changes and I think that branch might be incompatible / have other
>> bugs after the restructuring landed in the bufpool PR, but if you need
>> the zero copy libfuse changes by a certain timeline, I can prioritize
>> cleaning up the branch and submitting that.
> 
> Hi Joanne,
> 
> Thanks for the reply. There is no timeline on my side, so please don't
> reprioritize anything for me.
> 
> This is just a personal experiment: I am trying out fuse io-uring zero-copy
> for loading AI model weights on demand. I used passthrough_hp from your
> zero_copy_v7 branch to see what zero-copy could gain, and ran into this
> while checking the data. I am not blocked on the libfuse part, so there is
> no rush.
> 
> Bernd, thanks for the pointer to PR 1532. From a first look, this seems to
> be a reactor model, with the fuse requests and the file I/O handled on the
> same ring. That is close to what I need for this experiment, so I am
> interested in it. I will go through the PR properly and comment there if I
> have anything useful.


The PR itself is to support a reactor model, but I think/hope the API is
generic - it let's the application decide how to handle io-uring
requests. There will be still some updates to the PR, but any review,
especially for the API is highly appreciated.

Btw, any pointers what you mean with "loading AI model weights on demand"


Thanks,
Bernd
