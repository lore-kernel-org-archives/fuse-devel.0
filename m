Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710867;
	b=4aMxqvBwVqpgiptinpKZyJ+df6sV3P836qPr8idjStz76c56XtCFuMKzGQifYwXZW/Ls
	 jIhdB/v2fP6rDTCkrChQP2slh6+3iXouVqZf5CaPcpKsdh7N8UpG9LHY05FMshkb9CvuQ
	 kbL3xD5Y4OPJf90+TLlejVZeEyi6hZKE3GWOA6bW24zTLS+O9J+Rruus72dtDlvodLgZa
	 qchyGNORl3TbrlvtXX3KDX2F5+ndwcIJTPFswNu+yViGLqFMn/zTuayEAqRbWHcyZTmFJ
	 5wPGD4eu1FNeNyxJkRfTfG4+I0HvR5pqcYrJRjXRQPAM+WGLJkK9a3m7qQXMD3GUnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TRG3YjJ9hhaHOFEV8BfoEwal0eLoV+Z1sL5AH/hMLYQ=;
	b=cWai0jtRiwBzXJOwtEn7cE34cgMWIe5s47d7NkDJS8pOT9nVvP9oI7gYuKL1h7Rbyiqy
	 dN6/KwF7zozkDaa0VarAEbm+IJLyaarh8lQJTe9T/YQVXWrOsBxgcP6C1iMU3g0iqWG9D
	 JXHMskPsomKEixZdwTyuFjPq5C9pqskAY9iqZec9K7evjKdXHRtMMWeEys9EXC729AQEf
	 8qMynPhddplXHQzhDAwcnePkYVXISubDFbSMyEcglEaTdUBKz4vYZ+qQFJMGkZrhA2ff6
	 qm1Jt+lya1sipS7MzfWgofpc7/9579BKrhXiF8hbkyHsIi7bbf5ksKOTzmbeg0L84IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abZoVEsW;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1D3606A31D
	for <fuse-devel@lists.linux.dev>; Tue,  8 Dec 2026 06:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abZoVEsW
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02f04a426so32897185ad.1
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 22:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710867; x=1797315667; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRG3YjJ9hhaHOFEV8BfoEwal0eLoV+Z1sL5AH/hMLYQ=;
        b=abZoVEsWqV9tpFYxFexM8tZSGfbSoQx2iezuW+QSUzrzBWL4sLAVfeASJq4O/6ctqm
         k86wf00r3aAupyrfr9Dwqvk3snV0xOLIQVyh1EoM32PsciGWvDnXbiPXwZJN4Mmq9Xmw
         H+W7kf62AELdyjjiEFa2AN8ylXLIZ7x+8Veu7kDc+Ujv/Gp0pVEtJvkqFOb8x/0JMZDo
         2gAXzhlVTwcDhxgTwYgYP81kit+F6FXVRLhFw58DvrN4EfY5p/n4UOYze4/bqsxMTF8R
         nvuHXOdpjDpA+jiBXnitK1SWaFVlVrtsJ26boKP7RkIwhYkhiALv5k6E6Dgw5+LOgSh3
         BUOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710867; x=1797315667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRG3YjJ9hhaHOFEV8BfoEwal0eLoV+Z1sL5AH/hMLYQ=;
        b=ovbvvLaT0N3Mw/J671Dd/FA7wsnfQ0wt4RA4MpLUpDd1OnFMplh1sovynV9v6rSsf4
         uAvwNS1TdfMVG+5dGMNnh0UXnOx2FIrNqyH2CHVmhobw0cchcQQWtlRxxc7KoMSbaYOm
         mIE1E5RYobSGZEzXgsJa3MDXwJjIErAs+31DMHWOGhZ0DvQVJf3axt+iSmKRRch+z/Ws
         YsfqYwWp2JeNOwHsCsbu8YufxSGLP/2swjy0NyS/ROgFCqybTGydit+rWmf7xhTnD8zm
         r/YCEaFHM/P0LckQJ8BUZMbf3BrZtnQW8f3QchUDMqHmlwVjk91K45Dfzdm2e2hXyfbN
         +mLw==
X-Forwarded-Encrypted: i=1; AL+hErF0Tk9f8ZbYoXlVpVC35HN2oRfgS9rD9wSV5ngXUD+YdT2E/BBrNT2TO/8AACue7ntAVH2JXH+2PmiV@lists.linux.dev
X-Gm-Message-State: AB4q+uFegY77sfUfqd0ZtF+15OcG9HJQf+/OQDCD0TKjHiLZxLUZ+XeS
	xN+VcWuoF7pCazyVvzdywFf2PDaQzP08vIOA/MWVXQz1IPyhjM+lCYhV
X-Gm-Gg: AZFdTZcLiTRT5fLsB5UKgjbgUpUf2TxYBm+Hx/KDetM+Hb2kTrlTN2nM7iMzKDH+TCP
	MSt2o3c9dEJU09L8s0+6zaeeSMdp2MJUR4SUPbnXGbsOgH3HK5xkF3Dqv8jdBqJ1WlsHyU8BReq
	Fc8ZeF7Fa2eIdsaLjOxlz4ZND8TlQRKJTV/4+Dn98EuDN+Cn/EbWGfgdS6sbS/IhOOCrChvNMgY
	sqj6MD7LG10YfRhmzXn6il6PL6RJIyeTjiUbjofG+CXzHGqzGebYazkif8oxEYH+1oAYbpRpsf8
	d98Y6gworpadUz1WaBRd4gXrOcKJNJPukQ+ILb70a3PsPq2xCgJFLqRtZyhFgTIXoFRXbdhBade
	mBZhpDL8xexNVLjdO+AomsiKn+9s08O7MkJ7Sg3xGyBwQPtm7nI2oRqKnrVsWgKbRhbeSxxaLJi
	ugkMT5AfFDGWnfnWNCJBjT6W6bxyeO7EvebJ6KYfyagzpYWtH35ii6Pl/lCGE2AX6lMc97hW7NO
	mL7A1KIjGc4qvRPH2V0SzuqO4m+WcBhAdC9x4qQy1202/q3WLwlseaM4mDfkl0AfPnMcvO2J8cS
	QZIplUW/YtBsNDMylXoQQa9wtvIKge+lBUFmpEqD69HJOGldENkykEem54HRXXq+tPny9A==
X-Received: by 2002:a17:90b:264b:b0:3a0:9640:803a with SMTP id 98e67ed59e1d1-3b5e0549873mr11710018a91.5.1796710866691;
        Mon, 07 Dec 2026 22:21:06 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm983225a91.0.2026.12.07.22.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:21:06 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
Cc: joannelkoong@gmail.com,
	miklos@szeredi.hu,
	fuse-devel@lists.linux.dev,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	jlayton@kernel.org
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and close in setattr
Date: Tue,  8 Dec 2026 14:20:27 +0800
Message-ID: <20261208062027.3156547-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201101031.2981145-1-kurath0307@icloud.com>
References: <20261201100323.2958149-1-kurath0307@icloud.com> <20261201101031.2981145-1-kurath0307@icloud.com>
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

On Tue, Dec 01, 2026 at 06:10:31PM +0800, Yuxiang (Kurath) Ji wrote:
> When the write-out fails and the mapping recorded a write-back error,
> leave the error on the mapping and go on with the change, so that
> fsync() and close() report it, as they did before that commit.

I tested this on v7.4-rc6 in QEMU, TCG only (no KVM, no real
hardware): x86_64 (q35) and 32-bit ARM (ast2600-evb, Cortex-A7).
Servers: fuse-overlayfs 1.13 (Ubuntu's 1.13-1 package, libfuse 3.14;
x86_64 only) and a small libfuse-free test server (both arches),
write-back cache, backing tmpfs full.

GNU mv 9.12 of 16 KiB, 64 KiB, 1 MiB and 4 MiB files onto the mount,
moves that exited 0 and removed the source without storing the data:

  x86_64  v7.4-rc6 53/86, with the patch 0/86
  ARM32   v7.4-rc6 42/43, with the patch 0/43

On x86_64 every 16 and 64 KiB move was lost (40/40), 1 and 4 MiB
only some (13/46).

futimens()/fchmod()/fchown() between a 1 MiB write() and close(),
runs where the call got ENOSPC and close() returned 0:

  x86_64  v7.4-rc6 20/26, 22/26, 20/26; with the patch 0/26 each
  ARM32   v7.4-rc6 13/13 each;           with the patch 0/13 each

With the patch (applied cleanly to the v7.4-rc6 release) every mv
exited 1 with "failed to close" and kept its source, and every
close() after the attribute call returned ENOSPC. I did not check
that the new times or mode reached the server, and ran no xfstests.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

One observation the patch does not claim to cover: after the same
1 MiB write, at least two other calls still take the error from close()
(x86_64, both servers, 20 of 20 runs each on v6.16, v7.4-rc6 and
v7.4-rc6 with the patch):

- fallocate(PUNCH_HOLE) on the writer's descriptor returns ENOSPC and
  close() returns 0. The program is told, just by another call.
- copy_file_range() from the file through a second, read-only
  descriptor returns ENOSPC and the writer's close() returns 0. The
  writer's own calls report nothing; I did not try fsync() there.

On v6.15 with fuse-overlayfs, close() still returned ENOSPC in both
cases (10/10 each). By my reading both calls reach
filemap_write_and_wait_range() via fuse_writeback_range(), which
clears AS_ENOSPC as write_inode_now() does in setattr.

Miklos, Joanne, a question, reasoning only and untested: should
fuse_flush() also consult errseq, not only the AS_* flags? The report
tried checking the file's errseq cursor there without advancing it,
and found that the attribute call and close() then both report. With
this patch setattr no longer takes the error, so that double report
would be left only on paths like the two above, where close() now
reports nothing. (On v6.15 here the attribute call and close() both
returned ENOSPC in 36 of 78 runs.) One cost I can see: a check that
does not advance reports again at every later close until fsync()
advances the cursor. nfs_file_flush() has a similar check,
filemap_sample_wb_err() before the write-out and
filemap_check_wb_err() after; since errseq_sample() returns 0 while
an error is unseen, that form also reports an error recorded before
the flush.

One outlier: v6.15 also lost the source once in 86 moves (4 MiB,
fuse-overlayfs; mv warned only about preserving times and exited 0).
I have not looked into it, and did not run v6.15 with the patch.

Eric Yun Lin Chiang

This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
