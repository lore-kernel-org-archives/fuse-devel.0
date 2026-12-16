Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438776;
	b=Yt7MWOrB+I2/88Rj1VusfRR4+YzVBE8vxZLp4Z4+4WEzopbQ8JnA0ckuqvkrnG+pdQER
	 GHXnkWCJW8BBaje4azd6vrscsaD58m1aJiqI+3TXJYpuYjZahAOv/LTmdIo4S7axt6mYQ
	 lffqqWzgplh+YO59u1IZPmsHpQnytLkCx4pbXjNSOSVzIL+1Koxo3PL23N9zp1KUNuenL
	 Y7PvdiI5JX1+GwTWslw//5yaFeQAQ4UZYPv8BmtC8GPf+7lf2mksMbEvu3Br8u9Q/am2h
	 ARO5AYiwz5AhlHPO/xVqLbQp3cjzaEyylV3spfuBH8VshjB1X3UsNSJOwAj1P9wrKgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438776;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=YF8G19JZhQNjde+Zevzk6uRkyI0OFCTbSJtE5SSt3f4=;
	b=gzVgjmAe+bNHOP0Mbrq4oKIe7NxMlD82q+iiGYpwMmUi+b90es+42il3qQ/IZMz6x/42
	 Rd1q5eWSeBsgP7XheiKKH99n7gN4Xqlug0zYzFGqdbkwK5YMekfxsXJO56RutdlhX4zFn
	 YyFGXonBrnG/E6v2aKVE+80H7wmVyN19lM6ncrdbEC8WbNpP3X0fKkmtOChXcGkSo4ATO
	 FBjL6WS3cW+alKusG/CwO6OY06Mo7g2SlygwXpxPPO1k2EMZBY8AG/HzFlY+W6mgrRKaK
	 +SbJ6ZOK48PDOxrdQhILY3v6YX+yNhpdnwGIVw3s8uxfwMzCA22+MaDYgeI5KUQuzrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=fKZNRFFX;
	arc=none smtp.remote-ip=57.103.88.183
Received: from outbound.ci.icloud.com (ci-2002f-snip4-2.eps.apple.com [57.103.88.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FABB606A31D
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 16:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FABB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=fKZNRFFX
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-10 (Postfix) with ESMTPS id 6203D18001AC;
	Wed, 16 Dec 2026 16:32:52 +0000 (UTC)
X-ICL-RepId: 01a27fb3-1450-7d62-b9d7-fc6198cd5adf
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797438774; x=1828974774; bh=YF8G19JZhQNjde+Zevzk6uRkyI0OFCTbSJtE5SSt3f4=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=fKZNRFFXQ8vRdwiao/o0O5NbdZ3QevoKtRBPkBmxvbq6gHt0cNjcO1xpX2VtA5XQdT/FQpuC0brLeUW5LPRXs1qTb/PbwayZw0cstiwbHl2Z3kzVLYi1PJSGP+SJZUwzKvKfB2yaMGgnJDc0WRmp98rR4L3AUSUoEeiYtHqNFawRz3yblyi03PDWsnNvKj3X/EuNxnfmVa798Yn5wAgpMXT5YpxZJQBckknTmIoImZL1YwQrcTc3Zcm0I46JKWn7Ioqq2NTdbQv4OYmNJr5nI7yciklTM0dwver3dQMOIyGgS3ZYdM6eu1P26qeHGj10xHkp2H2LttF1WHbTiumGgQ==
Received: from fedora (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-10 (Postfix) with ESMTPSA id BEF77180011F;
	Wed, 16 Dec 2026 16:32:48 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Joanne Koong <joannelkoong@gmail.com>,
	miklos@szeredi.hu,
	fuse-devel@lists.linux.dev,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and close in setattr
Date: Thu, 17 Dec 2026 00:32:36 +0800
Message-ID: <20261216163236.1102750-1-kurath0307@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1a792b5bea799a1cc5a1fbe6678ae3592d6213ed.camel@kernel.org>
References: <20261201100323.2958149-1-kurath0307@icloud.com> <20261201101031.2981145-1-kurath0307@icloud.com> <CAJnrk1YRibb0Rkyej=-2v4Cop+pp+C+mrKJZd+WTvUdzztKEAQ@mail.gmail.com> <8329522c899cb668d073be38e43b6af6bcff26b4.camel@kernel.org> <20261216124051.507342-1-kurath0307@icloud.com> <1a792b5bea799a1cc5a1fbe6678ae3592d6213ed.camel@kernel.org>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX2DVuPhYt1BHS
 o6shQHi2tO40ct3/sMmHyt7QDbi8XrIs+0ULCkwCrIU+ufULiBT2Yz6/W2j6CI0j0aggGAfe1Nb
 pLHyuoxwrGPiq6qUmDzkfb3YDSSfB/Y03R4oLDoi38wsFDUgPhUtmS7HddKQcxxL83cGc5gEeRs
 TaljSp1zClEyNNMuiAh4Gk38vzI6z1FtxgdcABJS14ebrGHGvMjK2sBMyFZ5rmE4yO13GTJCFMk
 U+i/B6zGfbGEsLvt3TAXyCAKx+sZPywsJP8I3Ym+deiY2bnJNc/0SzGKZYw/euk6fopRttsQlBu
 QIdFPa+TW2v3WkT72q+ArEIVnkKcnYuXd+rdooId21xBaHfRtNdkYKXsCSsFPA=
X-Authority-Info-Out: v=2.4 cv=cNt1IVeN c=1 sm=1 tr=0 ts=6b22bd35
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=KCK4-79IMmdzQhB2:21 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=EYaFdmsEC1CjpenOt5ir:22 a=0doQT5ECK9Mog167zfvZ:22 a=XoG4Upmuxn2EuZwh5hoA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX+YbzHMpQGLGt
 9/e5dPxQMH+2puppVR9p7w982ha0ja0pwRsJykuA838GTohApPTgl/A2sgY8Wylmc0DdrqLnSyq
 7LPTpDIGuI/gjQAxwDDGn0+Qkq9HWAQ=
X-Proofpoint-GUID: rfRuqe2u0r4KRwwiukw_Et1_jMbPOu45
X-Proofpoint-ORIG-GUID: rfRuqe2u0r4KRwwiukw_Et1_jMbPOu45
X-JNJ: AAAAAAABl9eSeq4oZ1zrEKLb+eeb3t8tz7QuhNnLugzTWZmKG778vMCyY3ELjEp1LVPgZz
 jrzNZSG+6GfnHskdN7HepDvLuRlD5Pq5SsYXcGrOwucYUzyt1OE1m4yMvm/IbgYSKzNPKp
 Pk+ZN89FPc3cIUq4SpqzLsy6CoGcgQIUU1h6Hh9K7K3T+oziHqKIx17deHmPWIFFV3Adng
 eux/gjIqxHGWprqhu3eAraHpBcWsGwaxDt/XLhcqASmbH9dbCjVljZ0sVX0GkT8cEnoILQ
 IIUcG7Z7WUJTqTrAx93eK/0/7BS1kE4scuizmvPG73FsInSizcvNPEw6kepLoeQ2fDgE2E
 nOtItCZIsXpxqTaSBmkTLqvWM9DRfeP7eZxWyUFuDVXQrNISuC/AwI00Vb9sbRdVjjRBbK
 ntIDtsFdATGjlz7cktAsnZNnI8P5HdeVzwOXSL01QF1v2pPsq7artY5/nrOWgVoXssNIB+
 2h4y0/15NL9zpp6bV2bRFF7LxsxB4Rd3lgNDK73YwVUHcGw10P/vFRqj/QTgaEH9Xi/jf/
 bCZqTNwHhmGHyBbFXl60vaPYZst/XvsIPanhVQbstPuUgq17jhcn34t83V9Uk3vNWwsHAU
 KQyRTwTKQwZN6HqbGO1bxAlOB49w6Rm0fEi9oaZmqP7Jf3wlTKxJTMCejjqDAFqqRHOzkS
 Vm8QDEKQ2qdzPwTxQoDt5lT1++SfjFHX0CVEcVEAzVnQlLMg7AiWyPpiFFBNc2lmzMdiVQ
 KMjNgUAH5sWOMEqa2NQcwFjVrWfZ1C8M5haE93uinnkQm8Hr1lsEKYTShM4qKSl5PGw/eF
 B392E9Xbp03/t71PjO6e+yJX+CgMthfFcbyXtvmKel+emKFJBJuAwIAYGRrF6mZLVLQo41
 KigTYYxB4sZM8emVW3Q09NtRtuGTGmMEAUIH6qbvpfxAwFKeonKHgxRPsIbT7H89MzCAMi
 r4Q9lAKFyYFC1+wcGUp1p9hUH39wNpUdAkQumtFVXjLXFFNKDr210h/oSa18K6mI9pXno1
 /ZJbiXFrd5CT2Kp5l1YnbxjYGyNfXnSRXEnZUqlLnBM/ZHQIdXfqdWUhqoDgbvT1udZrMy
 1IzeD4Iruck7cIAtyqHnMfHkJrbEtbHFM7aHNrG8Qb3kYbB7XxUHoyiYJIHPzRfbuXEExr
 QaxqQXxhdrw+bdXksxkaICR5dh60/zXG1XE4I8LV5ygEs4/ynmSybtls7ao2qpqI4ucnqq
 HkTtesdRQ/aZBBPAOE8qeTjaORKixDElXggwwqxfI3R3snKDEHsJewylxxByBh53BUC7ZE
 i00rUpw6IdhKNXjB/q

On Wed, 2026-12-16 at 09:13 -0500, Jeff Layton wrote:
> I'd probably consider this a bug in mv. It should do an fsync() and
> stop the silly practice of trying to catch errors at close().

That makes sense, I'll bring the fsync() point to coreutils.

Yuxiang
