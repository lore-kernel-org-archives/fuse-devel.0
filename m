Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748972;
	b=WOz1nKlshSiWkwB/CoO2cuwtATFl6szXcrDVAQF3fLBSZmrVC3Xv2fjttGZ88JHx0qG5
	 bT0OVfDTTZf/q4+H7XEbMGPbA2FxsfNJi3loDkpELpPTwb6kFDEdP2IribVBPSWyY/qvI
	 UO/rvR3T3W9cEnX6jmlmg1ZMWbBG+8Oz8pGQdQlCSQFQ4Fm0eSdnASKHBr1uHqCNeVQeZ
	 6p46+38KPlPxqVp0qycsl1HHNlc7otd9AZ3v+IKqdV+DbkQKHKLdyiW2T0Q/D/1irIJFQ
	 XRiqAvEOqEUR0tn6fu/2MVifICK+u1gV5EIDoQiilLf0042IT5vO7ZG2Lotc0/aCRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748972;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-JNJ;
	bh=0qnFMipgywnZEA3FkUu/UdicY9X4S23oT+bMtrAs5xw=;
	b=icavdIITM3y9nYR5WYdraSu4/ZgHJlZnovrOcPwkfoRF3YVYJOXeyikZOAwoVCg+DocH
	 laijvQ5T61rW56EPjqLtQ3ev7bS4bv63Tgl9ClNm4kZwNVEKrEBqDmmkYJgqyWqbS9ST9
	 QRW+GFhyTBrC9naP1B4tzGJg1Jcjdaows16bPHhCSYvnNZk6qVhoLGlWFgs7J72ONmrzj
	 KscRYoXoR5GdsKhapdZUkR6Xtse2VcgUG+tP9pX9dhL+Bly+wJ8gIdHwjABbcz1PInqn0
	 RlTT5rtSg3WtD2bolCu3MiXFKNj+HKSTu5HSH3Q3V2dtMMRzfPwhAtNEf68WT6Xv/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=U65wzxj8;
	arc=none smtp.remote-ip=57.103.78.230
Received: from outbound.st.icloud.com (st-2004j-snip4-10.eps.apple.com [57.103.78.230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CB5606A32F
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 16:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CB5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=U65wzxj8
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-7 (Postfix) with ESMTPS id 5A3781800187;
	Tue, 08 Dec 2026 16:56:10 +0000 (UTC)
X-ICL-RepId: 01a25695-8935-747a-85e7-c3903ff514f0
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796748971; x=1828284971; bh=0qnFMipgywnZEA3FkUu/UdicY9X4S23oT+bMtrAs5xw=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=U65wzxj8eL6VzfJr0SyfpeHJnwBgLyyK8ENjtCcoWsvpuC0BZMFt36c31AS5y4VZmziresK00AYJ7bvC57ESMZRHFRh7apE0GmJJuL1zrQ4sDCXUJ6MFCX07snb6ZHapJ020id+6CFZctmYMEf2e23Kp5LTtfjHD1Fs15pnIccB3ssNbDB4HyVnMHsOY+lBrrUp8kQ1nAbS51BFXIie1leAeJP3H8gmuU9YdercZ0ZED/iAjUhYpG9pHSA/8ra4QXBQ1TTefsQozwQfmG1D3t3/J6o8B7JXRlh0z1Lk5/d2OB5D+p0Bf/HhVN9ULz3sL8Un5aHO45+gsIRabA0QieA==
Received: from fedora (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-7 (Postfix) with ESMTPSA id 6602E18000A1;
	Tue, 08 Dec 2026 16:56:07 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: joannelkoong@gmail.com,
	miklos@szeredi.hu,
	fuse-devel@lists.linux.dev,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	jlayton@kernel.org
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and close in setattr
Date: Wed,  9 Dec 2026 00:55:58 +0800
Message-ID: <20261208165558.1427443-1-kurath0307@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208062027.3156547-1-ericyunlinchiang@gmail.com>
References: <20261201100323.2958149-1-kurath0307@icloud.com> <20261201101031.2981145-1-kurath0307@icloud.com> <20261208062027.3156547-1-ericyunlinchiang@gmail.com>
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
X-Authority-Info-Out: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b1836ab
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=KCK4-79IMmdzQhB2:21 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=EYaFdmsEC1CjpenOt5ir:22 a=DQNyVv6Damu5ko3fWwIu:22 a=pGLkceISAAAA:8
 a=MtM47DeC89P6btRkr24A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXzQFPgstgmBPX
 wkpW+Q36f//kVuIsgEJDShsUUbJmqU+F9crwk4mAY+8Y0GeWADabHz/IpHEgC77dUNPklJE5Pwo
 rtZCKcijX/EWAlPD/S2kR/W33ucUIQLaeB3E/UBixj05TSi4mQNvGUXzUlJczmj3bBiAkDHOJ5S
 ijxgfBhxsRH4TZEnyN9gaHyNTh45xN3y/mwQPhZkqcTEhosZ9WvCBlr3npm9NTyJVTwbp+xWC9h
 wOWsDtda20wEHcHYRD8UYp6H+KqQ7JzE2C2qxBs+GTQIlAxMhstKUHtSZ95K+o6G9vrna6PcP+R
 M9w94lDEcEBjULJiktSmkbabE/IHkH09F7K+jmYmGLx5tsmOYClU1xdoZVRB5g=
X-Proofpoint-ORIG-GUID: NNPAotuhMuD4kMl2Qpb3Kiv9b3mDo-OI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX5AbB9/uLhtbQ
 aUidg4nuNCtHWWqGKcvnc6loWyIfLVOQzfHFM3ZKnRvjvikWYhG0oWW2HHYYU2LZ33pl69sD6J+
 IzKcKWrC7D/EIUkIKhg26I51cXxhf5E=
X-Proofpoint-GUID: NNPAotuhMuD4kMl2Qpb3Kiv9b3mDo-OI
X-JNJ: AAAAAAAB9b+QAz1EKm1MewX8fSwiBMXXnh2SrUMoZAtEC7VKR1Kk4to/5yZzhr9X3RVe8I
 8JbAIwBASvQOHxwZwcy7iqwi3Lq9FR1FrtknW+lgto0XWg8Z+cswvJntPdsoIthNS8eXiW
 tebsHz+Hf5g4xbI3KthyH6nIxJiv88ayPlU9PZLTB56pfb8LQzFqc2S3Doo4Fn+Eu0WV4i
 NTqTAGs/wzrIS8EL57O/6bOvI1Hgcg9K5Qd9IWY0QdTV4xTpOwLDqeeTNsDHUkGbC/6j1p
 6b9V5yV+f8I5978O7yRv4roSU0fNbOZCessF9cZqH9JcnrQvs3BfJhQWvb9pq1BW5dgv7Z
 k45/PRplhrYBIWaZhIcxV0m6bsCkcwDh/U1wFxvGrYEGj0V6xokC74disXP0Gz3o3/toYD
 4eysLWDiHb+GCc2cIIN/XlA03NgQ/QcwA7XOvxkhyEQeK/8jnpBiz5HKDO0bYcQDIkedJS
 l/e7jPXfs+UN6zxpiRfqWuiL3lcB7DxmcKg4FRmjxz2ewi8FUo8YxMHcOiH3Lm7+Lart0S
 74giN8tTW09t5qYA2WkPvAwtrMQ+AW9pE//3b/wxA3c9HUoFWk/szVPRHFMkpbogFhrpDH
 jGsrs2APyxiCNnH6j3FrQwllQuDS6UJnupJFH9QJlA6X7ZgteJiUSex0LST1rOh8unrbjD
 F8uEeeKRYnFGc1Fk4WHc83EVLC/jut3swmXJOLBptdwYl678FfFy9PrzkKsi2MWLSHWWWa
 CV+HEUDdzlItGmNLKPizT+pCMZmVA7ZrZ+0cXVEX2jKxuQxtDZKIqNgkBXtKNDfOO1RiGa
 jAZRGYgOqGP2FB5ivw1vitilsxuHqNLZCg7YZQYpcGymQVqdtN36+dBy0AD9P9GGVTkcSs
 zgAFRHJfU5eBqaz+xbaMx7Ctb5BjR+9R20RF4s2Ma54JWyRt4ITXvYcmjr+HFQmguWKJVc
 /egSlQAP1SHU/jyjXzoZQaxzU3gXIFrSrrUmcJgdwTD4wfruqO7NgWEKAAC3zKBupxf1Of
 bUlHlJEp8wmv0a3owuxjKZsJgeior39K4AoO2kpEV36w+qqqZlmYspkG9M9UkrDiTaODSs
 Q+9tsjVG4hMlXqt+lFsF1LhYv8BqMkc9kQRHmNsZ6SMIG6F//HTVkm41tVcMPsGnddi5yE
 n95Vts3ODJkwWIBwJ2TXpjSgEM+YCCvGTbrlWlH67HsmzEXwUWH6H321YdL67jsnxXqD+I
 mSCt+OqyItEHg/sn+V03Nx//sKcfi/dZu7BHqeHuzGRrSRCil1C6ayoI0TIkEt5m4bNBXI
 yr3JIFYyr+YO5c5fQKdP0K

On Tue, Dec 08, 2026 at 02:20:27PM +0800, Eric Yun Lin Chiang wrote:
> I tested this on v7.4-rc6 in QEMU, TCG only (no KVM, no real
> hardware): x86_64 (q35) and 32-bit ARM (ast2600-evb, Cortex-A7).
[...]
> Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

Thank you for testing it.

> One observation the patch does not claim to cover: after the same
> 1 MiB write, at least two other calls still take the error from close()
[...]
> By my reading both calls reach
> filemap_write_and_wait_range() via fuse_writeback_range(), which
> clears AS_ENOSPC as write_inode_now() does in setattr.

I see the same for copy_file_range(), with the written file as the
source and as the destination, after a 1 MiB write to a test server
and a 16 KiB write to fuse-overlayfs, both with the write-back cache:
close() returned the error after it in every run on 6.1 and 6.15, and
0 in every run from 6.16 on.  I did not try fallocate() with
FALLOC_FL_PUNCH_HOLE.

Miklos, Joanne: unless you prefer the check in fuse_flush() that Eric
asks about, I can send a v2 that also leaves the error on the mapping
in fuse_writeback_range(), so that close() reports it after these
calls as it did before 0c58a97f919c.

Yuxiang
