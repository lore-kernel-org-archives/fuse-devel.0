Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109025;
	b=qpy3115zKqTKxXJCDaLcd9oEjSeh0NmdCNke3KPAx35PQhgZyklVgK2xU/21rM2ZLYBN
	 HQQTOMTgfzCDhW8bUwtmm/HrztF97ALxmtHPqj8cw3LPTxSUNuJ48+Mub/xk3hdPojhHo
	 Xlllaim+SnPXe+Lw7QzyuvFvA/Jz7Ogskn+XsUoNlb1bwCBVC8YcBjp6ZkE0Xhv5+/aXr
	 n4Y8qHCFqw2bXWjbsf6UWi5YxU0MEkr46BSor6RzWkawUvaHIL6WCKHkArTXPYA4A9+jv
	 OCPo6S4MnP/b+jC8uM0J+BGkqR9WuAvvKmKb0n00fiIdZDnkD4KPZ8M8JQ2ev4ePByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109025;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Content-Language:From:Subject:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=jt3FuJ+ohljnsoQDGkxY9VaV3yGZgTwgL61G2HZjn3o=;
	b=a0DRForFryDo8BrtpVKTM/IJyUPWtOQhXSJ1DL4n6O5WmYtbrEh07+3RTL/hTxCG3lK8
	 7wGhOJ3p0foZlg8Ggq2xlRBpT4qI7cTdV+flRzgeDq20OjHyn6UjjpPQ3orzqaEzim0bL
	 +YVUWTtNzpY5tRM0Yh6kKYYFAmalskKmEBj5DwC8zo/vz1Hyc9rk/CBNTr5Ibp3yhu22Z
	 eZezZJAhp/xiOUE8Mv9/kIWC/8rFFUFXMmUSSPuJvsYJ004ngrehVhW1kI/96XqlMdnoc
	 TYnM3Yr8o4doJCyQpIwK1SPaZ/cUUUi2OMmQRfVExgGAQL1KTQz2dziYpitVSiHuZAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=ZUk1fMvK;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E484C606A31A
	for <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 20:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E484C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=ZUk1fMvK
DKIM2-Signature:  i=1; m=1; t=1797109021;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
 d=gmx.com;
 s=s31663417:rsa-sha256:Xrd8Kgx7kWTKIS0EEp5UNNN9XXi4
   9Y8FZXylPg5egY+bh6hDXdpjG3kQaWN5fx5ZYe62FnUU3pc4DYv+FtPWpwkmjBGF7F9howr6V9k
   cdSKIkM4N0/ZBXyIr9IgRzXmZow1T9hgOfeUJiSS2ib/3ad92d3yEz03kpfs+wno7U4w+KqbOqo
   65KjdxIvqKPummysMI6nxkKqrwrPtnFB7SWTbUcJp1c4nL4gXJKpz7nfYsyoViDp63KZ1UDVE48
   Y44gsLuZtgVPwjoJh6oLZPVzy55k1+Z0tWhB59AG5EL7njTDDsVNVny2jr81fA6bwCdUWo/r7mF
   DpGnQ7uhskEANw==;
Message-Instance:  m=1;
 h=sha256:
   XxPi82NTjltbIv12cyLAklETjJhOm7bYgvrLTbHh2zk=:
   jt3FuJ+ohljnsoQDGkxY9VaV3yGZgTwgL61G2HZjn3o=,
  sha512:
   BPbUOFXwZOzUj8SCHkhGQ1oKgIrgWN66RGY8NCXSCZPRHPErfT4Pr892/0rd9efOqLSYLNHxZjzCbCa28sdXQA==:
   nqJ2c55/KDRFCUNiLgoOuLPzysvIZ4fcEDra5vcnORGIaIKqxbrC3bV59KTipeSxv0cC/7KO5UAXP/KFdJ8Bdg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797109021; x=1797713821; i=quwenruo.btrfs@gmx.com;
	bh=jt3FuJ+ohljnsoQDGkxY9VaV3yGZgTwgL61G2HZjn3o=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ZUk1fMvKOZW52JLc909w6n0qltTeUyDh24ADXP9DTkMx+Aesy6LEKKxB0szloDtj
	 dmgib74pLxkBVBGuWpwR7eBE99Bmib4uKlmSnftVehZMTqms5U3CuU6hKr0s8A2oG
	 oqVdBhu5PUFmCWGM6pZnk+GdVLAtaOVnQWtyY6Tnp/R8XoX7dSqM7MybgwtVNvM+m
	 L9k4oBqMqMkYN6vH+hhIKUwT9GCKEURYCZR5ebSmeznyKt5XewyebJ2cyRFYQf6dI
	 fqe5pCnQemo0/xNyX/6KbwK6+H5xCbzqoQ0x3uYloYn7Ve7z0MFtAcOh+E8OJnABA
	 JJdN2Pmw/FLig6fpXg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1N5mKP-1yVeAo07SN-017H4b for
 <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 21:57:01 +0100
Message-ID: <0d2a3647-9686-4c04-bb88-bd2ce047d810@gmx.com>
Date: Sun, 13 Dec 2026 07:26:59 +1030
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
To: fuse-devel@lists.linux.dev
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Subject: Is it possible to support multiple trees in FUSE server?
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:SQpWLKuHzdm0Q91v8nSmPC2v/f8Ik0fSsKoOMehfVZ3Tzk6mUhH
 IeDV9jOKwI7Y6vidLwdwrSiQarMiH9J7MElMJx2jDwvt1F4SXsgAEdQi3n6InJAfdd7Vnjt
 B0FXNZvpjF4TdEmCTvQ0fP6oBPWf//r7iQdDo4HWnpYtmBL7BSOzmU3Mv1YtVxgXuTvmzip
 cI4trbBa+jcxg53ApZRdw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:iie7VmOaHBw=;DcVp9wt0EScWJRh9DtmzAjIXozI
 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
 KyS+fX+2OMK2AKYHYT9wh0iuF6BXaY=

Hi,

I had an old project, where a read-only btrfs FUSE server is implemented:

https://github.com/adam900710/btrfs-fuse

One of the limitation here is, the FUSE server has no way to change the=20
st_dev reported from the FUSE fs.

This means for a multi-tree fs like btrfs/bcachefs, we can not directly=20
report the inode number to user space, or different inodes with the same=
=20
inode number inside different subvolumes will conflict, and user space=20
will treat them as the same inode, since their (st_dev, st_ino) are the=20
same.

I'm wondering if there is any plan to support /dev/fuse mounts with=20
multiple trees?

If not then I guess I have to implement an internal mapping to=20
distinguish those inodes with the same inode number but in different=20
subvolumes.

Thanks,
Qu
