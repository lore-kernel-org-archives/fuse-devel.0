Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.66.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424871;
	b=K2BGSMqvSjvASe2dD6UoawRTDVeCIRhR9BZlazqjaRqPhGhn4fwAm0iG/FXinlsotZB6
	 IBSSiRfB8IxLcyMkdbffE/tWrrxSvUCX8QpRoDo/lxxgGTp5z4OdWFL+Ruy0JtLQ4BEf7
	 TP8iRrJpp9zAc88qmPe0ydwhzhQHcBihJFYRpG4cUi/Y3+jhSMzhNHrt1A9mMiMqCtrS1
	 duMhsFTV74TL362V5ArUjEbVnocqJcnrpaThMr0Yd4RSApTh4hk+vEgzCGMvtempcwqAU
	 H2M9rm5X8jp6aKRW0ajNDteRBE2sGY13cWUhrclLwW4hSR3w5xDEeGwD+P2DpXP5EWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424871;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=zfF2JOU8oBu3bHX/QalDndA3HLObETjLezE5tf7RM+o=;
	b=tAgvk01cupxGEm28kH0pAFwOuSiIDILgY9FE1s83w+deplsdwUoAMYJ3mKFvqhAmp0ik
	 2ezWM8LRv1FkCs5hxPEwTv6oah3gml3SdqBR65M32x3CgIKC6StgZqTbfsJCQq9W+cE4O
	 TbJTK3fuBO2L0fETygKnxddRB5sVhM1UlRnchHb560yfbtnjOdGVQ1v3lDNa7S/5k2/S+
	 sT3OG+wsIauZtJO6Z9miIehIhvMPeXvPH36zACjeHLb9WXq1GOnjXN/KNp+CwoWME0qTo
	 sPt1nQWbSlAwMkEKmik+yug3zCPpcF7dIsYBe16pKAbyYbRLhol3ocWRxX1rKzOQY+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b="ohf/27dR";
	arc=none smtp.remote-ip=57.103.66.29
Received: from outbound.pv.icloud.com (pv-2003k-snip4-6.eps.apple.com [57.103.66.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37781606A324
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 12:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37781606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ohf/27dR
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPS id 9402418045C9;
	Wed, 16 Dec 2026 12:41:07 +0000 (UTC)
X-ICL-RepId: 01a27ede-e8c5-7d78-a2ed-ed16b001de00
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797424870; x=1828960870; bh=zfF2JOU8oBu3bHX/QalDndA3HLObETjLezE5tf7RM+o=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=ohf/27dRQy3Op/c9u7zYCAbJUdjt684F4fZToJ6YYI56Fnjss6EvZeOczqoQWuTOdFC1i9uSb0pPHJ0h7dU0CoQ1IJU3HHNNc23xG0O4KtUjXp2P1YWhGFX9lFEcBNPm4ghz9nQOnAlME+34kFZ652T2pdAn2qdww3YNGEDYWnhzCuFR1FYaeaaWI8J3RGXqnPojMlM1Q3ucFMF07kxVzr3AJSPk85+NWy5Q2Pq7QdhTg//nwOQFB1CnREUeKT6RQ43mBqw62z6SxHXmFFaEEJR4BmFTR+W+VJby1ICPymblS+Ik8gcMwjzEg17vLfTMHraWQDOeINWxNTE5YHYszA==
Received: from fedora (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPSA id C610A1805096;
	Wed, 16 Dec 2026 12:41:03 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: Joanne Koong <joannelkoong@gmail.com>,
	Jeff Layton <jlayton@kernel.org>
Cc: miklos@szeredi.hu,
	fuse-devel@lists.linux.dev,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and close in setattr
Date: Wed, 16 Dec 2026 20:40:51 +0800
Message-ID: <20261216124051.507342-1-kurath0307@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <8329522c899cb668d073be38e43b6af6bcff26b4.camel@kernel.org>
References: <20261201100323.2958149-1-kurath0307@icloud.com> <20261201101031.2981145-1-kurath0307@icloud.com> <CAJnrk1YRibb0Rkyej=-2v4Cop+pp+C+mrKJZd+WTvUdzztKEAQ@mail.gmail.com> <8329522c899cb668d073be38e43b6af6bcff26b4.camel@kernel.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX1EmmMd0aoU52
 E44CrVmGzKV4MGy+wv4KDWvt6FabYY5bSz0LJD4j0gd48UzmdTSJuBI1a92MCU29pzjvf/rggPy
 n3rpRzXJca9SzKUnsXAh9Nv9f0Z/Qnl9PqGen5saJiMK60oTOeyJjY7v6YZ6x02heL3/FqYErAk
 qk3OtNPxeMcrQWJK3yP1iDpd+qDS11cfdjaiwZNDZqPlQD2wJ7ftmgfsNTzaGoBmqzeuxjAdDn8
 i+7Rb1szNq6dlxcqgWDMKx+m+lFdGYMGyNmEJMg1iix1f/3NiX+xtPDDDZ0EUzSGv4WoZ0Kq7PV
 vvHu9RSVzZUedXRFzSDbwLJadAbLYYkLun/yYIDXlCzW4/n2GQCALQhqOqV2Pg=
X-Proofpoint-GUID: VRiPyTTvywGgXXfPVf17gCA1pVaoQilw
X-Proofpoint-ORIG-GUID: VRiPyTTvywGgXXfPVf17gCA1pVaoQilw
X-Authority-Info-Out: v=2.4 cv=YYAodARf c=1 sm=1 tr=0 ts=6b2286e4
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=KCK4-79IMmdzQhB2:21 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AZoGnDOZhPiq548KR6q9:22 a=CDQGe5fn93Z7WzS2Hg05:22 a=3zowN696CWo5Z4lfMLUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX7m2WV/dY3uBr
 NXCodP/Q1g+QZvUVauWhT8cDQDtyWh2eZWGk1t5ZYBriVhDkWXQFl8RiYehswS/QNbVk/XeNFhT
 uE2ia0YqdLda7i43PJWX9I0vNbAbhuc=
X-JNJ: AAAAAAAB7q5lAquu5vhKMJB586OlD/zxyp41ZJkFB1s+CpF9UexjRNXGPe+7f2PyQ/9VTD
 SICZj9gbI8Lqw1smSiyQXOUpDzEKAxJDILs0uBa6j3AcNCIt8OzyVZMIM4FKHOfZnKVrfD
 p7fg8a6j4QMF/dK1XxF1byKh+Yo8PAsPLvjUVfmlOoT2tfR/xy2y7akClFjLpIDH/bAWXM
 F1kY8nz610mrKkiNdukDtk43A10NwP/UBvgKCRonK+YnrIv8nkCgC63XXuvZ1gbh/w4zdp
 4UBegojHlVMjFLAQ7RP8i6B0pjAE6C7Vw0+zjRoVRD7MKH7cVw3jBTQnm79NxY4awwNP8M
 8V7aWaFNAlXYMQRumxp2EnhhLdj0nHRGothcWgc5YrfifBwMSzt+ZKYiac8zuFmCmAdjAa
 O0Wxi/y78Vp4aBOn/40QyGX5InCxoB9igBIhyiC8Pdzniew5Dh5ZWn7tssGNtbPJXZ9M9D
 uqzZh6+CU7miti04GQMV0bbA+jn4/Dy5dzN6ttgL3tMpa4W6itU8zwrzCp9wNadPOHRKMp
 qYAowdWt0GOFOOIhQ46oHjHUAnPMuhoH3XpUYcxkKHYvw7Q5GPweJZE7qHey2v12oZDJcE
 PSj65FLLWVzYovYnGzIvImbqjDvK+G9aQi5cjyKorEGeP6bQNBFftKNsfALWnW2GUJ2nJF
 8fdRJW08m0rHCYTgr2fr5LBBVRWHydeSahuWe4c/tyDIjm6e55/bQNaHWSCWxaxWpY24Gy
 bMbL2OX4ATdf8VCR8P7hsrOH8cMfVfnW/HCJiHhcVzgBjYx71TzhzKKeyaHjLjpTSVzXX6
 ist5Nt+Sng6RbdY3oZvTV32s+zJJg+4xx/pDhXmnEvd2ZLHianc5H7oFSQbrM5sE1nMT9+
 cixSjchZgDSJBQk2TgPS87zkJVDyrZPDFvd73E1PhoWMWNoA0mu4qHOHNPTrNxqhT/tsbb
 vJkhgVbI9YamgQuocSaXUXtRAngL/nnBAsBR4ZAXMXL2euMaN38bfj55C9B7XQ8cuzCg03
 e9Oy6SZtzTDpPDvRHe4c7OlNMRp5C7V2vk/rUJ+mUUMI+dT+ZdfaoZqYtY7CizfqCb4sQh
 p09ttci6/sdM85kxQf4Z6PbNvk0jh4k5613jpFNabyedwWpVAO7yFgAw0z1xL1DrUkROUq
 /wAl2AlxR+iYfDo/PF8wth1FzYAkvMYfmcl4oNqcyS1rzit5IEojXptZQJqJns0MSEnZT7
 uLq/jmhTj+2u9o7rHm1J5T4K8X83+wPU66Me57Tfnnb3YZz3yP1zdS6BiUHRp79XlNMPIN
 d4SPpcVUpRwg==

On Tue, Dec 15, 2026 at 11:36 AM Joanne Koong wrote:
> fsync() should already report this without the patch, since it uses
> errseq (see file_check_and_advance_wb_err() in fuse_fsync()). Could
> you confirm with your test?

Yes, fsync() still gets ENOSPC there, only close() loses it.

> I think this was already possible before commit 0c58a97f919c (eg mv
> writes out a large file, background writeback sends it to the server
> and the server fails some of the writes, then the write-out in
> futimens() consumes the err, close() returns 0 and mv removes the
> source). THe commit didn't introduce the data loss but it made it much
> easier to hit.

Right, I can reproduce that on the parent too.

> Could you check the file's errseq in fuse_flush() instead, eg
>
>            err = filemap_check_errors(file->f_mapping);
>            if (file->f_mode & FMODE_WRITE)
>                    err = filemap_check_wb_err(file->f_mapping,
>                                               READ_ONCE(file->f_wb_err)) ?: err;

Thanks, that works, and it also covers copy_file_range() and
fallocate().  I'll send it as v2 in this thread.

On Tue, 2026-12-15 at 14:50 -0500, Jeff Layton wrote:
> I disagree. Reporting writeback errors at close() is unreliable. It's
> not required by POSIX and since most filesystems don't wait for
> writeback you can never know whether the error will occur after the
> close() has returned.

fuse_flush() already writes the file out, waits for the server and
reports these errors at close(); v2 only stops other calls from
clearing them first.  mv doesn't call fsync(), so close() is where it
finds out.

Yuxiang
