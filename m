Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795928190;
	b=OR7DHVTtkDVq3QKyFFkp6KIXdzq72QEWufKtkD0wxLraXOAgxbH5/jEk694zgZiDuMJ/
	 mWgW0BFcknuSaHcB1b1GePCsMugQ/DXywlW7mIr0J2404YTr4mYKE8mkOdI2LeV/sQt5r
	 g2+zLjxo+1Hf2JEwexTd3Te3YL7NpK9Kz0KzoIZZi6QPlMikUYuByo9ObTYo47dSH/vRC
	 Xi0Vs9Z0hwwGpDr9sv0/ps/WLzzKwyooMDd2rf1vR+32tzMdJp/ckNDV+T8J6j5QlZ6pD
	 P91uZ0l1SS/j2Ws2UWYnR+cHTffDUjfJodjQZLPoQLYo0cdvBT7uLVBSlcRTX/bY8gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795928190;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=//TUNX9xRKronzppyS8N/de4nuznB6IKNMyDevcB6O8=;
	b=E0XlJ02ZFpX7ndSZe9Co/Qcvm4pD33T3hNoE9lIo9QfsCSOfRfHp4n39Bct4iOkvre4l
	 D8u+qN9Mi82BbGZp+jaUAVpuL1GFlaM+87Jq+OS6p80TO/C4ESAbLlriUSzzalKgterIv
	 0E/tMxO24lyjbQu/AtCkBqArVHZPuXmzKMDFMX/+TG6UgouZuFyrYIaMupj611d+J7eUs
	 CGEq2oU7ukpdx5xSCVU7MrWZ844GPMvBJW8rwQAYiDVTmbWOmMq3fzpOO5+PedWmLUqPZ
	 KEEB8OQiz1GnI5KAsho19qaQEfC828M9sppzjZCUdC6lJqMCksD12S9z88dQ3D9dg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=NcXwrqmD;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=4dpPFp71;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E67606A69C
	for <fuse-devel@lists.linux.dev>; Sun, 29 Nov 2026 04:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E67606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=NcXwrqmD;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=4dpPFp71
DKIM-Signature: a=rsa-sha256; b=NcXwrqmDfKNz4Oa4uTGt2jez+iUP7SnR9iXO+MCst7vmtVFrB6AGPRndWiE/d0YlD8cdNk1KkyfTgrWpGEt9oEP3z7zoFLk8m2FHcB23qtPuojk4bq5cpYrthzF4CzeD/yUDAeT5rX0QTqzGtE/f9Sc/Zl7oFdoDfx3AyBauVXDE0iQx4YsHfg2U/JT0iD04ezku1GNmRxdEH36fHiL10hv1xEv8X3v2SqjP9gFmOc7ddcnUl4OM5b9J/TQjFYXOc07/wZnQg/aZw1ZQH6fKsa6t+PSNZg13wTSb82/2V731PCjvKbC4hLmdi8tVbp2jLJZXqFTFCdU8fv2w2WxSNw==; s=purelymail3; d=atomlin.com; v=1; bh=//TUNX9xRKronzppyS8N/de4nuznB6IKNMyDevcB6O8=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=4dpPFp71jyAox5oPW1dgu4bgFYW84yBi78a+l1A2kKLxLrTxQi/tiMY5dzAgWfMZqgu77UYGBSXaT7bhDjqEqkgoMyGYBUv/Vlguse2zzpnkM6qPGBqWUBz8lCDeNnT6XUtFWMHLg/MR/MuqWJn35OgU9hP4CrxVwC5rdoWsDGtVNfmVsN7CmL+C1u4yuLg7nq9IsWjW6+fmCcXp43Ngh0yoc0+jyXDjvnlDVVya2MKtZqYi3kXcwlcVekkshoZBIFsZ+U3RGxYnllmBLGC484drnsi2JkbxH9RvmUACBc/UAk4MWtVceIk4kirhFYQ7oag9hxF+1IXjg0fnHrMSvg==; s=purelymail3; d=purelymail.com; v=1; bh=//TUNX9xRKronzppyS8N/de4nuznB6IKNMyDevcB6O8=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: fuse-devel@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1215022363;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 29 Nov 2026 04:54:38 +0000 (UTC)
From: Aaron Tomlin <atomlin@atomlin.com>
To: axboe@kernel.dk,
	tglx@kernel.org,
	aacraid@microsemi.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	frederic@kernel.org,
	bigeasy@linutronix.de,
	gmaglione@redhat.com,
	vgoyal@redhat.com,
	stefanha@redhat.com,
	miklos@szeredi.hu
Cc: atomlin@atomlin.com,
	dwagner@suse.de,
	eperezma@redhat.com,
	tom.leiming@gmail.com,
	ionut.nechita@windriver.com,
	corbet@lwn.net,
	vincent.guittot@linaro.org,
	mingo@redhat.com,
	peterz@infradead.org,
	radu@rendec.net,
	akpm@linux-foundation.org,
	steve@abita.co,
	sean@ashe.io,
	chjohnst@gmail.com,
	neelx@suse.com,
	mproche@gmail.com,
	nick.lange@gmail.com,
	marco.crivellari@suse.com,
	rishil1999@outlook.com,
	linux-doc@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v17 02/10] lib/group_cpus: remove dead !SMP code
Date: Sat, 28 Nov 2026 23:54:26 -0500
Message-ID: <20261129045436.255364-3-atomlin@atomlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
References: <20261129045436.255364-1-atomlin@atomlin.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

From: Daniel Wagner <wagi@kernel.org>

The core scheduler recently transitioned to compiling SMP data
structures unconditionally to reduce code complexity - see commit
cac5cefbade9 ("sched/smp: Make SMP unconditional").

In alignment with this philosophy of reducing dual-path maintenance,
this patch removes the #ifdef CONFIG_SMP guards and the dedicated !SMP
fallback logic here.

While the !SMP path provided a slightly simpler execution flow for
uniprocessor kernels (avoiding SMP-specific overhead), maintaining these
separate code paths adds unnecessary complexity and testing burden.
Removing these guards simplifies the codebase by standardizing entirely
on the SMP logic, which safely resolves to single-CPU operations on UP
configurations.

Signed-off-by: Daniel Wagner <wagi@kernel.org>
Reviewed-by: Martin K. Petersen <martin.petersen@oracle.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
---
 lib/group_cpus.c | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/lib/group_cpus.c b/lib/group_cpus.c
index e6e18d7a49bb..b8d54398f88a 100644
--- a/lib/group_cpus.c
+++ b/lib/group_cpus.c
@@ -9,8 +9,6 @@
 #include <linux/sort.h>
 #include <linux/group_cpus.h>
=20
-#ifdef CONFIG_SMP
-
 static void grp_spread_init_one(struct cpumask *irqmsk, struct cpumask *nm=
sk,
 =09=09=09=09unsigned int cpus_per_grp)
 {
@@ -564,22 +562,4 @@ struct cpumask *group_cpus_evenly(unsigned int numgrps=
, unsigned int *nummasks)
 =09*nummasks =3D min(nr_present + nr_others, numgrps);
 =09return masks;
 }
-#else /* CONFIG_SMP */
-struct cpumask *group_cpus_evenly(unsigned int numgrps, unsigned int *numm=
asks)
-{
-=09struct cpumask *masks;
-
-=09if (numgrps =3D=3D 0)
-=09=09return NULL;
-
-=09masks =3D kzalloc_objs(*masks, numgrps);
-=09if (!masks)
-=09=09return NULL;
-
-=09/* assign all CPUs(cpu 0) to the 1st group only */
-=09cpumask_copy(&masks[0], cpu_possible_mask);
-=09*nummasks =3D 1;
-=09return masks;
-}
-#endif /* CONFIG_SMP */
 EXPORT_SYMBOL_GPL(group_cpus_evenly);
--=20
2.55.0

