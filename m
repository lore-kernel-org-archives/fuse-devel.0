Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.69.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536601;
	b=wfTTfwyv2RNW21i/K9Wz1QI9HPcIxLCYdC4EIa3M6g2MBVFaZbI98TciISL7b3PBu+Hc
	 ja3n25hWw27WFRqwZ0QmC2dcfZjXQPpPc4nBD7JaW8KUNcJhBfry483rA659vR6r8BQ/Y
	 SwCbXMQhpug+lO9PVtr+hfY/OzdtOWGl1wMV9fMrxN7tjCZlMmRelWa0s5y0p8SBQTzpZ
	 OxY2T/dafWelDm1UekdyBWRPh+Q7CeDsJmOiW4QAicFF4Gx2whDJrAHg2e3stYbluAOcF
	 R+U9Kl3OY3UOXo1rhRR0LdI8WVVdHc9E+oYOiQpxk/tshkj9k+hOG+1EUkUjTDONtog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536601;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=xmzPNBafx1HExMfej04NYVOWiF77SkRreDlpLlxUcJ0=;
	b=NlXLjeHSmvgzhgo0Q6Q+arlaCLEK2C5CxGiQOSEUmDiCiFK7mM2uIAcNVJeNfveuGQtz
	 dTSJZci6kO4pES8Y2aNLEImz2XRRu4DMcxNE9LEYUpdaMcr8CLNznI7bahmQRNmsuZQ1P
	 sklitdHxcnvgltk8tbB2FCvnLsmFrH08MJ6JKUgNyuk8aKgwdgtA1kqzRXQjuz2niFvCg
	 iijbqPDa/p+WN4nYig0UVJ7MxNCkdXFRMSEMTxczYzAz/74zA+uYJidDRPRgAVzqShp21
	 6A8+4IrHxojS/57xG1M4PhPjJNhT64Acm/tXAntrMRifvXNrk/8Dppvfloz01E2Czfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=pmhZn+po;
	arc=none smtp.remote-ip=57.103.69.46
Received: from outbound.mr.icloud.com (mr-2003g-snip4-3.eps.apple.com [57.103.69.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10AB6606A31F
	for <fuse-devel@lists.linux.dev>; Tue, 29 Dec 2026 09:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10AB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=pmhZn+po
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-11 (Postfix) with ESMTPS id 2060718001A1;
	Tue, 29 Dec 2026 09:29:59 +0000 (UTC)
X-ICL-RepId: 01a2c122-962c-70eb-8da9-75cdeeff47fc
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798536600; x=1830072600; bh=xmzPNBafx1HExMfej04NYVOWiF77SkRreDlpLlxUcJ0=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=pmhZn+poUO7M6iaPW0Y77mOR/JMforrWjX96dB9rh4Qjlgi5gbX+BZgdZ6kma/OyJ9ddyi2ub7cJuyJQ3+0UPngPqpeL87gXQhMnF9yxnz1czVZU03S25Bxi6KxAaYps+wacwse/O2uyPS7Ren/pKcjT1B/q5e2NYlCrckSgys1EHZGv4fHe1o/ssapYmmpE3ZUXOisk459z2HKR253fsPRSg5ymroOqC5gRHrI+Q6uQ/Frbi43Clc+pa3OI3UrPCy/j69xMrswD67QoIMj5Jwh/7flnCSrCK+RxO/l+XWudBvbRV1Zb4dy2XlRWYJX1Z7hxSHFv428c8jvGHJecvw==
Received: from fedora (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-11 (Postfix) with ESMTPSA id 4F8D2180019F;
	Tue, 29 Dec 2026 09:29:54 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: David Fisk <lord.xidious@gmail.com>
Cc: miklos@szeredi.hu,
	joannelkoong@gmail.com,
	jlayton@kernel.org,
	fuse-devel@lists.linux.dev,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ericyunlinchiang@gmail.com
Subject: Re: [PATCH v2] fuse: check the file's errseq cursor in fuse_flush()
Date: Tue, 29 Dec 2026 17:29:45 +0800
Message-ID: <20261229092945.838373-1-kurath0307@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAJiLh+2fK3XZn+Q+YPfnDLK+f5MhGFU_PkQFRUZMzHgL1xnR+A@mail.gmail.com>
References: <20261216124658.524628-1-kurath0307@icloud.com> <CAJiLh+2fK3XZn+Q+YPfnDLK+f5MhGFU_PkQFRUZMzHgL1xnR+A@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzNyBTYWx0ZWRfX4g16W/xTygxN
 PE+3FWPfQQQ1xmwGa5C7yVdM/16P/Ezal1HrVyWcbSalr50CKjfee5vRZKQM/gD2KtmCzalGRN3
 bPYjuj2/CMk+f5dFpTxzb53+8KfpfoI=
X-Authority-Info-Out: v=2.4 cv=F5vC5ahN c=1 sm=1 tr=0 ts=6b337d97
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=M9Sav1zvfn_GK7Wt-FcF:22 a=pGLkceISAAAA:8 a=lWDX1wDYcYZgHUGNRkIA:9
 a=THar67Lour0A:10
X-Proofpoint-ORIG-GUID: U-N4wl_VFKDLJu5oacT1gRCxcZ9OVJ_S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzNyBTYWx0ZWRfXzTYbeIojJKex
 WknSLg8gA3FYJju/W2AA2gBPVdqo6CXrqy/reqn79IbFc3BQUSVmmErnxC1MEghvmnodZ9xEKOe
 tGrlBfoxput5ebFlMk5Kjp656wzL/brDzPohS97CM/bdd63tdbCW4WK/3MZGyz3tivhxr1n7XIF
 9GrVSFzM8xQN8ClQjzH+1EuJ4c8UencgmapmCMo6KVCYjBLVM7DCMOTGSuGXP0Ug9na9CWbFrBq
 cUyAwxx9fa6RJxOancNuKWPvpqgN2PcRu/9Hv1SULaJvvBeL3gE2K0P+eR66ouQd0jz0/MgXN/9
 zFCIXJkcibGk8btPRGVcixNn5L01Mvje5rFGSfmcqJ2SkWqdTaAEIdDzdR41rk=
X-Proofpoint-GUID: U-N4wl_VFKDLJu5oacT1gRCxcZ9OVJ_S
X-JNJ: AAAAAAABWr8wGzv7cXKuck9q5FsUFCBx6380zipP6M8fTgkmZAaxoh3EmHmBGFw+E7n9BJ
 auHKxzksq6dxVXX6tyRpsYHNxNR+RuhNa+ohnX9AeyGP17UEYG33etHmi+HaLYW+Op8QXA
 wkkoO5ZjtxD4a6v4yBdoNv4xh6iLuLDm9WI7WXgvsYkvVXopBFC2SDPakIPAvC3XMt4mhE
 l1ag/174E6zrCDZRBkImJiBeITzrx5XBsI2RmteEf6lozkXDl767j88tretHPZ3mDfJ+lN
 QBTfU0eKE9V7yb85p5jrbliHZy+oWdjwtK8aYp7V36bVvmP2TyvfosR5iaEe0kyl8NaIHK
 xqUCp5kkQr2RmRERwrrLpCfv1xp8fsZLBw3Ufnk81/ONcLPMOqzq2cci5as71iup3S7U3r
 wsM5LQGM2UvzWK1pcnP6uyuekyj6hb5S0PdWqSZg6rEdC+1SgZyt7txNQ/8v8z10N8HRRt
 v8SMoex8WqmwoXL5+UQO325bAIWVhUCz5KaICXuf+g4kSBvixDXkyZ2U9Stbarmj1s+KRs
 QUlMG3ENtV6W3jRpn1WnGObjl0qSvlgQ0pqfV2CQIuDbiKLLm+K/hpS3mq8DzaIDaKWBVk
 sdv+zYZ30rLZtanOUE8cOF2vhiwiQfmXtFpuvxQN/I6kxuyN8FAAVY8yrAwNgRhQrO2k+g
 g9IHafvkK+3Hl4JHtFHNjdm6nWg2Zp4ihn3XBTq/KC/9fsqKlFRM0dRznnGJRzze6H4qhZ
 6jjPIp66xI5AfzyAaxPa3fhAkTgYjXq5v1FlThxxL4Errr+Grv1mBw/DRP2Wd2Bt/uEu86
 wy1j96WkcBo1dPc2ybxk+LUC+N3NaLdk5O9PNZfQAzAD83UtXQwGIYgfQNTOL/KhM7jUmH
 BdpiYqFF3NDRC2DsFqCO7brXNvi3+6oRQZKV3HwDGKIqI+OczG/v+uvQjtl/8PcIBCNE2y
 0Oc1cnwS19Hc18KQHABjWR1xW9gwN8DSKK2SxQB9jcBhnxCGv9ASkbfFBsycrP0bVibvnB
 Zw7/qA6LO/1mS4phMoAe5/2UaIob2/Z4NGj6fvn8XofRMYVH3SYbC7EzVKgDbNc2aXWWn1
 ymAhwO2Zc1izLFvqiIhv5wv3QYr71sOzrCqVigJPrE3YDrgmKAhUDbTzMnhlVoMFSy0iz7
 dKR1F6HJVJLSwh/kewkPcEDwEbFG4dBOBIB+XHk6QEwXYobqKgoqy4lE7qTb4Zlbfw8bur
 bpeP6YGbF0OTi1122ro3HfkIAo38OHBX1kSv5fQfWe5R/FQBRod6/FPyynqXNcVjAtAEPA
 3H1kem/ZUL1RT7AiLD1nb2cOZT9qcmu2jZ2w==

On Sun, 20 Dec 2026 at 13:38 +0100, David Fisk wrote:
> Tested-by: David Fisk <lord.xidious@gmail.com>

Thanks for testing it!

Yuxiang
