Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540032;
	b=BfnShhspMMvTtDwMHEYvDk4Id1hckKHLqGAMqdyfNVCgrsOTjz+vTn0yp5oWM6vHs2rw
	 EEYScrMOKM9Emftirig7D/eAUsuim/CjSkDUxulG9MZEP3+RqHb/1dh3XBtIwhWJDOfAo
	 MNuNfcslJYQbt78N59P8umMPR5XF7yo4gBqsG4LrU1YTwCaEixRaGVjwmEJqTxpftQ/7/
	 ULs6w9KwnEZDgPAgVMgZsJa5wv+CORbyOK11tfqvETbSTwIzYV3yJSb+t5sgHkCm6s2M/
	 2NeO3h+LaoBvErpEF9E4wQjB15ilnGY38j7dR0BpITaBTDSIALSM/dGfMxrey61o4dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540032;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XA5ITrRmmRIyi+Bn27++b0+xXHosiOyljKg6iPM7tSQ=;
	b=ADOhxtzhAEBzUvjtggC+pWaU8v1Y9t1Yp5ZePPw3hKhqPuLY9HqgWC9vS88jZKPbiAfi
	 DTB1t2//w8GGi2igbTC/Mgrw9YvlKsQEgukw21qqjBTlWpoUfaf3iXb4W93c+/ualj9OP
	 kEFinQcKDrDRVqGXwZodVnCVst6PjfmNATQBCXiwWxUecK/DF//G2btuqXqTGlgCfYi7e
	 wviwdVzWXD53cbL053h057DyEzR+jethtosCu6nZLCokcricJRaqg5bX4Sp+iewQTiOUQ
	 ljnozl+cU+Ifsf8FaLvZ6jV/EC3gkIsDs8/mScjQpXWofNO6f4GaUozySPHMTD7Q4IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=HkFJq89O;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0nFG7kQR;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E72606A31D
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 20:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=HkFJq89O;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0nFG7kQR
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 730221D00161
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 15:40:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 15:40:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797540030;
	 x=1797626430; bh=XA5ITrRmmRIyi+Bn27++b0+xXHosiOyljKg6iPM7tSQ=; b=
	HkFJq89OGvYZegCCgm53Xg8GrzWIbDib+u7s13QK12G1PHiMkbLhNRRP1HJNLGH7
	poVs+kM/MO6hnnJ5RDigqgG/ffttzqGV34FJtY8Lr/2K6PalxkQZiInsI/YT1jfC
	tK0kd8ff1XnQ6ZuxNO40dfOUh0o3ti1yllAG+IXpkkk1dMwVkmAd9fqvzGrZZsjl
	QCADfs5Xb5Dr9GPhPPzd0I50qNbZjh6VUCYBFx+dey37ATStB5vSKiCLZo3LaaX1
	hLo+dCFCzeHIoHKcuRKlGyjRrKzP8C9kdZSE0zJ2PwEJyDlEFiWwA5Qe3nwoeGJ7
	FZxiXz2MjMgoQwt6QXRopg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797540030; x=
	1797626430; bh=XA5ITrRmmRIyi+Bn27++b0+xXHosiOyljKg6iPM7tSQ=; b=0
	nFG7kQR07qHaO+v3K3NrUg3BjSEeAoySAUSz0MM/M2O3DKFkROicdUpbZ6ymiYEr
	mqGMvSkSN9Ol65fCofWlpHbrHqXalWb3IGZJSCFLL1hPGPmFpubbBXdsgbV0Z7R9
	XGduPAwEo+uI3jOHX4Rru4kFll85g5W7wnZpk8RfIOpuJUGxJNTa9GbClNP4xA50
	m5V/zlKUo1dRHXsiqv4doP1nNXtmy6OmdBDOaiLnqscI/cdHT6vivJTrnKIF2BDb
	aygjufWTTjITMBYIYHywoQQz50ewUaKTOnuQdMBmVfW1psTqAVl7cc2YWd5TqIqX
	bdjHVcFAyjkEzS04U9RwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797540030; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:XtbJoP8bpnC6BD2NcWLa6cTYtX5M37ZCn4Q2CrNE+RD6Dw6
	ntTJN3i0oE8Pydex1hUq7P6UzJH70rnPRisAemU945bpp2L5LSdhHHmmnYloEmif
	Zl2c219UPpJsGRlWkKG//Se012xBSN85Tmij6BSyDO0Dl3ThElCq6T7Iu1gg3dQX
	c8VeQE9VUViHUyNcuKhvdp4tisjZk7PouM2lhQ+g1yvjtN4aQWYy9/JnzqRAtPCI
	lmOA4IA827zu/tHdg/DwbE0UOQqopizZIRStk3YH314dcdwr/ZnhhFH6D4pXPQHn
	A0QLVhQjmmCEXoEGOH8v0TSc1sfGnEZvgObEhgA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:wy5eKtVof6P6jh0z7yK+OJay8eWElZAETr+cQkxVZQ4=:quo5DsXILr7dgj20XPYF+8kg3bRNVyvMJh9phbt7EYM=;
X-ME-Sender: <xms:vkgka74JGUZ8Zaqlyv0tfRC6fWV_6CLhWQGv9a_dBpmXbcoRllIF0g>
    <xme:vkgka0LiD0sDkMXESXYswv5kuBT3aFiGq9ETY8dSRB-kYPHT1mLCRWnD1HoMgJH2b
    UpBSc11EOV8lsRgbaxflW7PC3p9ZBrqHKkJVg38eLnFnHbeYbxkeg>
X-ME-Received: <xmr:vkgka74lrfRkS6HMxnb30pqyEY0LgFeBuAQjpXF-vFJNF8DDar8nti-RDFfnt_fKgFJPiCUOYG14-ty48bWXdmjWsjfQrsevwvAxIKK3tpI8OK39ag>
X-ME-Proxy-Cause: dmFkZTFKpdKOTKmE6+wTJlrm0YwU3Y34oAc2mfBC/DSbcAdSfmFbzTQhkBgIf9E/GO70FS
    MPMUmw9j60aPxawxguTSKGJgszTyKnzOgyzpPTZDXVVgOmx8vFJ7srHYvZEYk4hf0hIyVi
    nBYh+JX4O/C9OUO3bXd4Q6awvjTrK6nEpbZs25syLfDI/3InIIvJMnJ11cpCNfPVPBeeUh
    tWIkw/aI5wfkAfA8w5gavoPWmY+xmwdg6Zi0OoJuttlHU+WysTpMW7PA6W3UqFUBvDnfxK
    j47Fz2O5ZmRZ2m/8t8ffslV3lHmuhmyqI+jHjwV6SWCNEp+pUx7vmx3h984zIOdzjartYA
    ENnK7F+/dwICLpCO/oWrl3UhIEutY2HJdb+ytLuQN0SVIMONBVneWbQU7EqcSyda67rlcn
    OFEmZpxBueAnWcYHZ8mluhap/KKj0YcRh8QAD9F69Jsx7wRAfPIzfSIZswUCrUKNXhgVue
    Q/9ksQnOW2bVifv0alCE8Gy/N+gDKH4+ekTlsrEwD1Jh0PeQ32gTrVT+w7WX9F/ExJ9tiv
    j5CopQxr7wSAu6jLJAOQn2dIcMdYWWxPhLANUqJRPTWH7EQlvSP9eKNWQieAMsXuxHJ1lA
    yasE/EmR/NOLYFmvH8pW/8MfFaKe7deUYeEn8+NW5r8N4eYInpID+CDqSkww
X-ME-Proxy: <xmx:vkgka3xBK7dwW-t9CsetO4Ltt5zuQR4_Q-NJBE6vglpe3QC6QSZfDA>
    <xmx:vkgka_bKIctbmyILYDXlAYpxle_b644u8CIn5yrvtVZC5ulioR3sSA>
    <xmx:vkgka5R4V7a57UKb8AECSVsfgYWCfOor2nwrx-COU8c9mbBTKrkW_Q>
    <xmx:vkgka5wPMh2nbzuyJjJw3MczaRQ3x3yDgglsTxMA_n_5rumdaW86Uw>
    <xmx:vkgka0z9GkrsH2XxW7ncWiaJmDHG-IL9K7qKWBCL-QaqvAEQDf4cPUaO>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 15:40:27 -0500 (EST)
Message-ID: <a10ce9e6-5750-4fec-9daa-b3033012e0c2@bsbernd.com>
Date: Thu, 17 Dec 2026 21:40:25 +0100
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
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <ebfRTFG2HXFFO_he0mUbbrm3UfXxz9MzgsRk8SgCrfwtBwaZ391vkLsUTCsUdqHmJU8f84f7PGL0BqBqzsrosvJJYD6vdoPvv_cTxgreGfs=@a7snv.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 15:32, Yun Wang wrote:
> Hi Joanne,
> 
> I have been testing fuse io-uring zero-copy with your libfuse zero_copy_v7
> branch (42950a8) on v7.4-rc7. With passthrough_hp and io_uring_zero_copy,
> reads return the full length but never fill the caller's pages, and writes
> to an existing file put wrong data in the underlying file. No error is
> reported in either case. This appears to be a libfuse issue. No kernel
> changes are needed to fix it.
> 
> I know the branch is a draft, and upstream libfuse does not have this code.
> I am reporting it in case it helps before you submit the libfuse part.
> 
> The cause is that fi->zerocopy does not survive past open. sfs_open() sets
> it, but _do_read(), _do_write() and _do_write_buf() build a new, zeroed
> fuse_file_info for every request. do_read() and do_write_buf() in
> passthrough_hp therefore never take the zero-copy path. They use the
> bufpool payload instead, which a zero-copy request does not have.
> 
> The kernel already indicates which requests are zero-copied through
> FUSE_URING_ENT_ZERO_COPY in ent_in_out->flags, but the library does not
> check it. The attached diff saves that flag for each request and sets
> fi.zerocopy accordingly. No changes to passthrough_hp are needed.
> 
> The attached script compares 1 MiB reads and writes against the files on
> the underlying tmpfs:
> 
>                               42950a8        with the diff
>   read, O_DIRECT              all wrong      ok
>   read, buffered              all wrong      ok
>   write existing, O_DIRECT    all wrong      ok
>   write existing, buffered    all wrong      ok
>   write created, O_DIRECT     ok             ok
>   write created, buffered     ok             ok
> 
> Newly created files are fine because sfs_create() does not request
> zero-copy. Run with:
> 
>   sudo ./zc-repro.py build/example/passthrough_hp
> 
> passthrough_hp may also abort with "Received invalid commit_id=0" at
> unmount. That is a separate issue in this branch, and current libfuse
> master no longer handles failed CQEs that way.
> 
> There is also a smaller issue with option parsing in this branch.
> io_uring_bufpool, io_uring_registered_buffers and io_uring_zero_copy are
> bool fields, but fuse_opt stores an int, overwriting the adjacent q_depth
> field when setting io_uring_zero_copy. Passing "-o io_uring_zero_copy"
> alone or after io_uring_q_depth=8 results in:
> 
>   io-uring queue depth must be > 0
> 
> It only works if io_uring_q_depth comes last. The attached diff does not
> address this issue.
> 
> The cover letter of the v7 kernel series [1] uses the same passthrough_hp
> options. If those zero-copy numbers came from this version of the branch,
> they may be worth running again.
> 
> Feel free to use the diff in any way you like.
> 
> Thanks,
> Yun
> 
> [1] https://lore.kernel.org/fuse-devel/20260814185946.3679478-1-joannelkoong@gmail.com/

I won't be able to look at this before sometime next week, but this
libfuse PR also adds an example for zero-copy.

https://github.com/libfuse/libfuse/pull/1532

See example/passthrough_reactor_ll.c


Thanks,
Bernd
