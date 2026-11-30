Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032430;
	b=zxzV8NzxU5+wc6UtdU8FwqdwFIzOV6Q2r2D/3lknp7fqoBZpbWG9UzUXoxEEZipGRY9E
	 87UPWvTIzQDXnrqX+4cgvco7P8LgbMHs0bVyPl/cy1OqtS7HuNOxVZeN0eL3gv2pnAgmT
	 YvYs4uGfanBYIWzJLaFnamxSqs7w9oxF41LZngldQlVRRBNu8TrRj3bxczC1wiNX4cYPo
	 mwZ/D13ZWCQ9uTLPgWhb3OBC2qgOkIL4ABm9v3Q6rv9hnispARvXpX/toPM4dlLt52YOk
	 oI/oCDsQpqwMKPoMKMjMejV90bwp6kgMqS1f4e5+x4rrl/aXcXlZ1bWRYTzws8hom1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
	b=CEVQekYTJhTD/pfieMhtGllQHNrQFiogxOFOLPkFkLTmb4pmHj9qIQAb8IV/VV/wUfD4
	 oTX6jK7lg3UBwh/CMCwIlOJu1gIHi2BYh18FQbaD069W32reWvbfSxzqJLkc1HrvgBkpG
	 RUVLwgwceKAjCFsIZ7eW32pKmhTQ13s/8jwDgJ4jAXUvFdvDObK78JFCkYH1lBhagoym9
	 jNFmyyN20X5N/UtOIb6bn41RBcCra6Ssx6R6pUFGq7SjNr/8Dg7YN/LijwzSHENj5/q/L
	 DXiwHbTKsoEQ8nqlncYJmGYgXO/bpvgTzP95EMEPxuYGD4fxK9yG3B73pb2++9vR54A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YUH9KMLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBB3606A33E
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBB3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YUH9KMLm
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51a02ad3acso867488366b.1
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 01:53:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032427; cv=none;
        d=google.com; s=arc-20260327;
        b=fQDWPhVdwjh/y4+V7aJ5MBwlmka6LheYWsCYILRZJrOfB5pa/l5qzh6j+5oHGRmmcg
         AB5TkoXWC5Z+R/ECxHmNZt0o3Eh7flNvXNQ7a6TCVoxxid/cLBHtoS2SwsW+jpsAbASC
         iRwsiMhxsu9DJoezBVggijwnkIMqrBbSaUHX2dOAU+iTdos+hZceAN/eThJgIAI+JXZN
         asTatmprBvD2IPMHuu5vqL+y7lROXDVg2TmE2IyzafsqsYN0R6c9XLLjl+pB6C5xjMBS
         ThPEgvBcO8LzcDJQ+RzMvzKcL17Xy5CLhUEXJEQ4b4Nj2WuuKbHB4FW7DzHG3Rl6pH/D
         g50w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        fh=L8Me9vrXAp4HAOzvwPIAzDSNnh7JEbbK131yP+tueHU=;
        b=FPBAjIv29LIVhCi395QWGi3SoN6/hdaHMSuNcZ73w5zQhGZ7jFB9saVuZ1ynw8uVca
         sH1ZV0vkhIu39b1GJZiTPnjfEeFh2p3GxUV+HsmCv5MxihsBDIImEski9oNi85ep8sv9
         qspMvpek16pTPoA4P8osUJNq//8/Pylb2KGprpPJZCaHwBQz8BTP4FSN3UW/9k5tPJ4M
         aI3H5COyfR1+hzdYBhW2ET+AZ/HdoNc2J9EdsE2dgKqAbVFMn1IXb/FkSR2SJYApRhgd
         GoMdPiyIjfIUtwBkH2oPQShrC+ECOG6Q0Q/U6OE6tUTcQxXnzcnmBMEMlS7/G619nsv8
         R+ig==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796032427; x=1796637227; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=YUH9KMLmi6L1vWARkudoqnIvgLfeiIlAeZF4G7VNURuJceoIwNF4QLJ6btpYs4gzea
         vivtdTyeDJViv01v2qpoMl/RMFZE2ybt7+YXogQihOzedmH3V+zig0eJV21kfXf9ONtq
         1mTayzSz2EbJ3Wz6G72B+Wy4PtDq4VWk4pXVczs2Tp91e6964sb7ZJuFzCdo1qicHY5N
         gfq8aiU0pMcki3BNKm+LzphPuoanxZc4vAFg9cWLpYeDPLwgp/Si5jIu31QkVF2AT3DK
         PAiQmtb/bWCoHWVMYt3TFEgHd/iCMimxNc1KdW1sPYfxH56euZQ685Ot63Sj5gvxczsZ
         44fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032427; x=1796637227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=ZHhyZZWnVMhNpG2G/iXtzTYo2EztECaA3ilRWI19Jv7cmB6Zq821sO5DQ0Lkt771Qs
         Gc1vzTlEBSKXF1UdVDPW8bC3+aQXPK/B2jPnxvwc0lFvPHG/fWVE/4bGm95oqm2uX1Cn
         b7WPhVGKpTl1s+X/0aDRCOx5FlJJ3fcmt3WxROeQpjv1fsaoHcPa5tRTg2iebETrY+wp
         seO7v6eR87K431XjNThUD9VouHnPjDzkFgqYwZ2ZSveGn3aRG209ouxeWg6t9hLbAsAF
         Dlykl6RcRc75Ae0Pd9c2poC1C/qTjfcWdnIFlnwWWd+oHJrCVA03jSLEa1QlrVrtGTVp
         QiIw==
X-Forwarded-Encrypted: i=1; AL+hErF3aVi0biumQPgzhC0O9SXsdrdYsb9NQcwPVVZMXZVz3p1voPKxS8L/iCiSziY5yZC9mpRtvae+ZtSV@lists.linux.dev
X-Gm-Message-State: APuU4Z+CDc3f8aCtFtZ1ScvRN3bkk8/Qsj7CVD+wQOU5EAlgJxT17rvd
	o9dIVGQ3DUmRCYrKS1+XAZPDNtRK5BLE6tK3ZfjbrvNerWubnBg2qj+dujW5PXsaRAVDsZnZ4Ny
	USz5xkidra9jmJg3awXJMXaP/HYL+13Dsz6uZjeLQdg==
X-Gm-Gg: AZFdTZc7OVT2liiOd/Cg/IY5363pIetnKnvT90bwvnMtOsOr3GbZ3q4D4UOVqQ1+laV
	eshgih7YrN4JOqSc3hi0NvwenIFeNFk5pGPFh+ey9RTaduibyYyBsQPPfKeT2a4kMgMGNbdm3Dv
	1uJgIW+s8ZiOxiMNRvVjaLtDsImKsQO99T2HLMb6j/AlIijyeq/RQQdFoEiK25pVD6ZyLOo7B9T
	Kv5oVp6RgtuopnUHlujTXSWxLofVq3aF18b48/7prR6kr5lIYBLaLJ++Up23UBGU9AWtd2/SkFn
	8xROHLkG9/Y/YuLJ05/SXaeVSbBOwiJyeieEz+hCOkL8XTR7xaV+Tnqj6HQvGJK2dVk5eISnK+x
	fnfexEV0ibaC/fPgT1W/bLSEDYG71PP3yYDGJJQVo6Bf+yon3sn0252VvL+uoETt6YgT4cg==
X-Received: by 2002:a17:906:1e04:b0:c3f:d912:ff8e with SMTP id
 a640c23a62f3a-c513a5ec26dmr2163611966b.16.1796032427501; Mon, 30 Nov 2026
 01:53:47 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129045436.255364-1-atomlin@atomlin.com>
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Mon, 30 Nov 2026 10:53:36 +0100
X-Gm-Features: Aa3M54oxoSRSCoMtWARlKYd39bLZY6M0UI6zPc9veNsaDKmBCmhgGyaZadioQjs
Message-ID: <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, 
	bigeasy@linutronix.de, gmaglione@redhat.com, vgoyal@redhat.com, 
	stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, eperezma@redhat.com, 
	tom.leiming@gmail.com, ionut.nechita@windriver.com, corbet@lwn.net, 
	vincent.guittot@linaro.org, mingo@redhat.com, peterz@infradead.org, 
	radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, 
	chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com, 
	rishil1999@outlook.com, linux-doc@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aaron,

On Sun, Nov 29, 2026 at 5:56=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> =
wrote:
>
> Aaron Tomlin (3):
>   sched/isolation: Prevent out-of-bounds read in isolcpus=3D boot
>     parameter parser
>   virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
>   genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
>
> Daniel Wagner (6):
>   scsi: aacraid: use block layer helpers to calculate num of queues
>   lib/group_cpus: remove dead !SMP code
>   lib/group_cpus: Add group_mask_cpus_evenly()
>   blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq is enabled
>   blk-mq: prevent offlining hk CPUs with associated online isolated CPUs
>   docs: update isolcpus=3Dmanaged_irq documentation
>
> Ionut Nechita (1):
>   genirq/affinity: Confine pre and post vectors to housekeeping CPUs

Feel free to add my Ack in your next version:

Acked-by: Marco Crivellari <marco.crivellari@suse.com>

Thanks!
--=20

Marco Crivellari

SUSE Labs
