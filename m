Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692418;
	b=fpZ4a4aRi62Wdg/em3MGf4ChfiaThrAMj5N1z+hGeaCY2Y0UKk+stCmbnT6ca3d+bfD2
	 wG7AsO4+R4Qp/I/Wumf2KecW83gnKrgtqFJcC7eS0kSJbGRWFHiQBfD5z8Rn3U2RsEKsE
	 D7pAZSooDBcIvP9U3tnlS+g2zX3cf4Op9i1nfkSvyFKNDwLPG1By1B33IlgGLsvW+Ha2A
	 IxIWVTHMw8w7c5o/Y0w3yAfYWBhJ+AkmzxZXL0CJkRCwyvBp4a3aygIJPCJQRZickZHd2
	 SkwLfWFutgz6ovVYWXf9MKcncwj56nTPIuzBoeDFdaoCAXllCsunbnc6aEXU9FCiyUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692418;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=J2UKyW52CDSmCTBR8DUkKS6JkhTcEtjj6Bxyw4IDHkw=;
	b=PAQP1y00gnudKaVIjQdCX3ng4+/S9Z/Jbc296BfQLzV/7LU8EihHzfnZoxyol8z+S8JE
	 04ROkbRQJPC/izlZfGQUrqeUm0pSbnlhOvMCGUi6tj3Rclej8uZsmyDO6aWP6ku/27t6V
	 KeiUZmEIZCe9PeHEyuCOr1EGrJV0XtsCj79bX/lMPV0cHyMM4lwtX8k160eM+AQ9OvPV4
	 vK/XYZ/hJfmUyNXgb+5cZdiX+zUE9K0wWzwphrl4I03X/fRCBW3VuwWEN6XSuY1JA5gTx
	 IPnMLJjxM1DN8Y8NgivWOkDNLL1PbBrcixVO/Q+an94ttpCruJuFWJmc8zqxB3KmyFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=qzvZ8h4C;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC32606A32F
	for <fuse-devel@lists.linux.dev>; Sat, 19 Dec 2026 15:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC32606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=qzvZ8h4C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797692414; x=1797951614;
	bh=J2UKyW52CDSmCTBR8DUkKS6JkhTcEtjj6Bxyw4IDHkw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qzvZ8h4CjTcMF/r6jv5+ahISW1KpB8h1BxfJ9X3cptBDnTHGv09FZ0YoMhLj+ewRS
	 fEfsa1eJ24NrlOqR1IBMUFE4DPr55f+hawk6r6oMniw/XghPIeTD3z9hBoV5fmgk7l
	 BRKDkoj+eDUg140UZZV1e9eWOKDkygWNItsHXvJHGUEY8lLVfnFKjQEEfw7fjQz3wh
	 YlV2Wt/LsK4pri3HrC0E5vRT2b0qV9yZakJs6EQ9XGql8e1ri9XpVxwG8OKGORHeE1
	 K4172WLgMU5qK8W0jVj/rXFOixNwIbK1Rk8NTk0flzp+Tu3kEswDLJEdpLodcXRd1g
	 ZkZqaIRr+0KGA==
Date: Sat, 19 Dec 2026 15:00:10 +0000
To: Joanne Koong <joannelkoong@gmail.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Bernd Schubert <bernd@bsbernd.com>, "fuse-devel@lists.linux.dev" <fuse-devel@lists.linux.dev>
Subject: Re: [libfuse] zero_copy_v7 branch: wrong data on zero-copy reads and writes
Message-ID: <IESSRGXT8-nL37l9IZnE7liGHBixvndB7vWHBh4VsPUedXrMQGa_LQOAHdlEi7MhQfrBaq0wPWWh6aNnZqynfZBg1BCZwiBcQJ0IebU5AI0=@a7snv.com>
In-Reply-To: <CAJnrk1a-mPHroyvdtC1+cFNSHYzQMX=HA8fdRc-GVE1QJCf2eg@mail.gmail.com>
References: <ebfRTFG2HXFFO_he0mUbbrm3UfXxz9MzgsRk8SgCrfwtBwaZ391vkLsUTCsUdqHmJU8f84f7PGL0BqBqzsrosvJJYD6vdoPvv_cTxgreGfs=@a7snv.com> <CAJnrk1a-mPHroyvdtC1+cFNSHYzQMX=HA8fdRc-GVE1QJCf2eg@mail.gmail.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 949a4f8cd6202c7f9c4a6ac0e56e8d4e22c60927
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, December 18th, 2026 at 6:25 AM, Joanne Koong <joannelkoong@gmail=
.com> wrote:

> Thanks for your interest in zero copy and for running your tests and
> looking at the code. I haven't prioritized the zero copy libfuse
> changes and I think that branch might be incompatible / have other
> bugs after the restructuring landed in the bufpool PR, but if you need
> the zero copy libfuse changes by a certain timeline, I can prioritize
> cleaning up the branch and submitting that.

Hi Joanne,

Thanks for the reply. There is no timeline on my side, so please don't
reprioritize anything for me.

This is just a personal experiment: I am trying out fuse io-uring zero-copy
for loading AI model weights on demand. I used passthrough_hp from your
zero_copy_v7 branch to see what zero-copy could gain, and ran into this
while checking the data. I am not blocked on the libfuse part, so there is
no rush.

Bernd, thanks for the pointer to PR 1532. From a first look, this seems to
be a reactor model, with the fuse requests and the file I/O handled on the
same ring. That is close to what I need for this experiment, so I am
interested in it. I will go through the PR properly and comment there if I
have anything useful.

Thanks,
Yun
