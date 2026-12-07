Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681830;
	b=4larweng6b5xNdmA3qdjNBQIEXZ30AcPk3UxEAtrIrKbs2QD7EjLVy1LQUUwRwRKo7Lg
	 IQEFIJP1Wqn8SeciFOJfwgRsiFw0/xsLIw8Btg4oMO3Hto/pnQoq5aa+A4iOT/3Vd2QXH
	 ee626/CqsmH/LO/tWrxtXhyzSMf5XKypr+4mlq+pjxiLubd+6hr5LeNVbP8iczUdXZyA1
	 vh/m2frh3v+NOWnHpOdvsXUZtBNCAtbj49i4AsMMCAMpWYcb2lfYWhywz9gbgQ+9dbtyE
	 82Ou70EcnthdZsVJmrkL42jCKbrwKciBmwTstMunlk7xdYV6o4ueVyCGQRR1v2XiZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681830;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/LeW54Z1/09nJrbuEsgjXQC9qgNo1cEdRd+ZAm821/s=;
	b=1UWLn+sfxXgLxU8VsngGP26t9TmB1t4BV1ia4BOmu2jC10IooWRlvqvOBY7Yuz91pQ7U
	 t8tdTcMZrbfZgEPEoDvlZu64xS+HrqDxY6SYza6rt9zeCnY+FNd+VFSkNcKwppMhLM2lA
	 oBb/fUc0jW0H09hX6O250pR9NzE6WPDuGfXgU9iIE4al3lwxa/5rkX3zp0QOTWnZBYWqC
	 93bYubAKDO34kuwN/pY2xjLjuZmMORccGHZ0T08PG8Z97guLerfhLkBzUHKl2OfpdJRip
	 CV+77CxWtdImjb00s/EGH7C0EZcu2EhdtDnWn0ObbtWiMy2Y2NVdlB/hZ8Pmu0lhKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=POzW5paO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3YpM8jhV;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB4C606A31D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=POzW5paO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3YpM8jhV
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B1A047A02B9
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 17:17:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 07 Dec 2026 17:17:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796681829;
	 x=1796768229; bh=/LeW54Z1/09nJrbuEsgjXQC9qgNo1cEdRd+ZAm821/s=; b=
	POzW5paO/WvqVLieqoxfFhX/oxqgqdRuDEWA1egr9TIo1DUE/vqc55m+P9muUuJg
	jWPWQWAkVbIiPsurOXqPjHxzeLr+fHKIAc4L0TiVotRYt+BJ28S2ylI9piGixFa3
	IlS97ImqTJNFv2vXZ3EeXuDnprE3rd/Wh6OwOqu/6vAtPr7ZmRoh/dQ38xnsa5c2
	sOvwUFIOy7r+QJWlu2uvyoRgYUOY1HdS/B9gnVzzL9U7n1ibYqtiUJdQSElqUosD
	hzW9iZJb94jQ44sc1DYD6SmQa8klkKBLMJBFUYBU0ankGf5ym0og17fUOSuxk36O
	z1aUKxd2t94RjYhp6bweIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796681829; x=
	1796768229; bh=/LeW54Z1/09nJrbuEsgjXQC9qgNo1cEdRd+ZAm821/s=; b=3
	YpM8jhVAbh1KNptXwDkwjHzdJ4WWbgNc44l20IWwEbdhq7oKrgJfE4+UgA4SKC6q
	uYJneFXZtxWbvCzJXSK+ZbMLprb/FkpEuzyZM2fiQzftPn1sT3dg136kywI1D7mP
	FOo0N81FumSxtIuPej/eoq1lNH+vbtcm+JElr0xkUCJ4R8IFpGsVyAaFnq8xDaj/
	FP+lkRlhaKoHm+aVtnAbTanddTaEpFXXdn9rgtdlTgXhGjEJ2D6dR2MT4IeS8ghV
	IwxwNYtmeEBgo7w9dzUZAQSuGd6411zZrpc+uXVCuymM4xG+uA2hSyNUiuQSXJnw
	Tvt07m5kuPnJTs8qehrsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796681829; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:M5sMmL77jGHcPZ4pOSQtzfOTzdZvAuoXjV5rcxDa2JJm4qs
	0xXwmxNfRyVTC2Gj9o1NxvXlSWJ+MP2psVkgLhwxnVPDwboNAPYtDlEOcGzpiZbR
	NgzjrQbO67i30cZXVpXezNl9bsDt/bI0RlwrD0czTPHAG+U2lBgsuY+Z6uJOrm1T
	L4fL51m+p+EIBhnysleBw1fkzMlus9BJ5u6dUsjGSxCmCEZlzpeLMTluBHx61W8E
	fBprLZiQjyiZohTvQUXgVLDCS5u63TQVo5ACmgYQ6K/RS01vaNHuDxPf9vmALVA/
	+TpcNCoh5xn4ctpEaPJBy3kSYd1DMnCDmeq9+bg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Gx4CEZZPbtcBeeA05An0tKp6BCxHFcDcb5+oAax4O+0=:jMzF37TaavPUX4ZV7KxB+Q0PeB2CBfR/pjSmWNRkRIs=;
X-ME-Sender: <xms:ZTAXa8wP5TKnpB28Gr986zOLWgsRCCkNsCajwDhIJj-8DyL_h2Te5Q>
    <xme:ZTAXa3TC91Jw8VTrXcFhnuWb9QsgXLZPkdhiYR3lGN1ha7uPmY__MlQZsLHWNAivW
    i-4qgyirAUL3ssZJ5l3kQtAvoeH7x4lpZ7LQC00O3j2vdcKCRBAnA>
X-ME-Received: <xmr:ZTAXazURDDVtfhj62a-NXxbLz-tAMXP4IjJJbj7G5qgqmFjyFHIK80lsJKpu-3s5mrGZHXkBR2z0V7QVbv3htggOd7FGZ__4SOLfq_we_GEFjzqm3Q>
X-ME-Proxy-Cause: dmFkZTFTYT4G7nmVi30R3Eb9ST3jrlrWZPjpH0pBm38EO66A6kQ2Mww4kpbXQdYOGB3TXV
    ayszX4M18bJ1R9KUWaOAc8hTCtS6ApCUPV0YYHc/p9KQYupj4qPexfbeqBFeWFDyBWlPAu
    wcqJHwkEALa3Av4RFUEWgFdNycFnRlq4DdFaj4K5pBT6gxrVSei9k8PRx7uxqAa4bjzVUU
    4+BVS7Wvu7/MWl2fb94y4HWlsdWkIsYSD6OmczpKuIvFxctZOMZa+OaFlpxKRShtZWpN8v
    3imom211WMkLWj3HmERdJ48nnqWX7v6/x0D8K4g89QZadazG9amsKr9t95LlV0JB2Xfrgo
    1EpfVVf6tngCnuL5/0oL8G5a9NkfTAumf/LmqMr4p8NK3oEdhbm+ulASByPM5ub4YtFoCM
    mtqBZdPvLGrtI1O5DTXW217qHy410vsG3PzLfhIRgJQ4s8OQdM+RimzuVj2szZc/CmqNHR
    3w73cC3WoBY1VaetgcIygjVHLVSb3xhxEhVRDyFPTq9iZ2UKKT68wjAp0nalbREcJkLWiw
    cpK+XjeSt/wVzAbMYwzbpEVqqLaUaNTrzzyBDt06T77HTnSzuSYPJb0nYa4KkuhZpT4LSX
    ryzC0HJq/BmqRyP/xC9PGSSEfuwCgsLYuSKPTDPuf3gaFnO5rawn1UkFp3SA
X-ME-Proxy: <xmx:ZTAXa5b_lBlZaTqCWXOee7VwxV0ywLSkgTtsIxTyYLTOdBqqdYg9zA>
    <xmx:ZTAXa53MmiHgRfmrWwl-tP0PCwzKN6krOPb5jmO_BlZBRveBZ61Krg>
    <xmx:ZTAXa7h6EHiie3w4OMSGI-634MDio1Mz458SiAxMIKJJJZ9bUhzWLw>
    <xmx:ZTAXa9aj0CamQrXvW_qP9q2WK-EKMxlmVyERpmP1ATjA92GAvH5Wzg>
    <xmx:ZTAXa02TmgwHv3hflLx8t4VG0_Bpiy2Mud4xyQVJFqZA8iD1f_cdPG4E>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 17:17:08 -0500 (EST)
Message-ID: <e9d73266-ecba-4004-ab13-f48e82897e66@bsbernd.com>
Date: Mon, 7 Dec 2026 23:17:07 +0100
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
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <91028593-3f77-4e09-8124-1b64a859cf02@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 23:06, Jens Axboe wrote:
> On 12/7/26 3:03 PM, Bernd Schubert wrote:
>> Hi Jens,
>>
>> On 12/7/26 22:33, Jens Axboe wrote:
>>> Treat IOCB_NOWAIT like O_NONBLOCK when waiting for requests, and set
>>> FMODE_NOWAIT on /dev/fuse and CUSE channel files, so io_uring can read
>>> requests inline.
>>>
>>> A nonblocking read of a sync init device that the mount hasn't attached
>>> yet now fails with -EAGAIN rather than waiting for the mount.
>>> fuse_dev_poll() had that same wait, which blocks poll(2) and anything
>>> arming poll on the device. Wait on fuse_dev_waitq instead, which gets
>>> woken when the device is attached.
>>>
>>> Writes can still sleep on locks, as they do with O_NONBLOCK.
>>
>> there is similar patch series already
>>
>> https://lore.kernel.org/r/20261122152514.467423-3-7z0423arsenova@proton.me
> 
> Doesn't really seem related? Mine is for honoring IOCB_NOWAIT and
> flagging it appropriately with FMODE_NOWAIT, so that non-blocking
> reads can be done.
> 

Sorry my fault, what I meant is that your patch could be slightly
smaller if based on Yun's patches. Both are definitely merge conflicting
in fuse_dev_poll.


Thanks,
Bernd


