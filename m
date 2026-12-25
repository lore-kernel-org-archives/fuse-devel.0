Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190371;
	b=MoUHniHB/dgYpMB2GrcMKEwrEQKOggg5WrpSTDEEQEgGpYGMFik8vSYxPi1Vx8pqePgg
	 FTfwDwrxOiU8WolcVdp5ZDI/JhA47nSgQESrT63jGsYizKkoTGc0jRqEiTauMPReF0kN1
	 qcAAaiBHlmcgn7yLZEkXgzMR8E5BkpB4IkM5PU2BxPNDOtaLZyHKwaet17WtUBowlUaRF
	 /cMmbJRGWV3EMkmxLbxllEPYv9iJBhUl+DA1UyYPPLVToOK6dqS6nyi6JKzm5MSFxru04
	 iRnz17fen1XUFetwh3viapXlEz9T7HlGjYH0kTbeGjNEy+dYHFUmjRd1X4QTGIOJbxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190371;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vg97HijF93hgUg6sbmAGr7yyWVeqsfr/Co/5+ZeH4lI=;
	b=CeOTFeKi2nbjC8UHiIg7KNYx9bUnzxD61EqQ2F2hImrIjk8PbnsOiiyxapIQuOF2AwXv
	 CgR4y9tNYkUX3Q1AIabNoqdEn2oe/BX6/3Gyp3/gGPSGXyw0gnx5lhT90UXDt+fsxKdph
	 H8KDN5B7DBvpEOl+0gtEXV7y5tftmgcLPoko0DgAfLws6twpj3zPUySWNgnjhpfmNf2fL
	 WHRiEJNW98P3JdJHWE28DZLcLkMVSoPVI8M3gfvZWFwaEKa4/L6orvCWuEdfrtQHerr4H
	 cr7utCm759eUOU7ZKfYxS0Ky8/ky+xKt6TM9VZkQvC19il7Oa3BNkFJHW9UT06YQMrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PkVlFQLN;
	arc=none smtp.remote-ip=91.218.175.156
Received: from out-156.mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2AB606A31A
	for <fuse-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PkVlFQLN
X-Envelope-To: fuse-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/8v9UFs2m9KzhKoJQfUdBLdIo2abp+lwETbTWJpDrSw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798190367; v=1; x=1798795167;
 b=PkVlFQLN3SLEGMountjqADWlcBMcv6S4b4/BOWN2AtZF77M0/6K95NC12wjLhm76ggSx1L6k
 sOmbZGql3eCyLrVzRjZhEvO91SMn3cj9J6b2y+WzCKRTuF4/0ffKfmTznUUKbXnCRaNtH1eT9gD
 UJRYG4yQeAlMT6Tpvvor4hns=
X-Envelope-To: fuse-devel@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3e497544825eac6a;
	Fri, 25 Dec 2026 09:19:27 +0000
X-Mizu-Trace-ID: 3e497544825eac6a
X-Migadu-Flow: FLOW_OUT
From: Baokun Li <baokun.li@linux.dev>
To: fuse-devel@lists.linux.dev
Cc: miklos@szeredi.hu,
	bernd@bsbernd.com,
	joannelkoong@gmail.com,
	amir73il@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baokun Li <libaokun@linux.alibaba.com>
Subject: [PATCH 0/3] fuse: reduce unique request id allocation contention
Date: Fri, 25 Dec 2026 17:19:09 +0800
Message-ID: <20261225091912.3691160-1-baokun.li@linux.dev>
X-Mailer: git-send-email 2.55.0.427.g3ec1f9b5025c.dirty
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

From: Baokun Li <libaokun@linux.alibaba.com>

Hi all,

All FUSE requests on a connection allocate unique IDs from a shared
fiq->reqctr protected by fiq->lock, which becomes the IOPS bottleneck
at high concurrency.  Switch to an atomic counter and per-CPU batched
ranges to remove the contention.  Also add a tracepoint to observe
the refill behavior.  See individual patches for details.

Performance
===========

64 fio jobs, 1 KiB direct random reads at QD256 over a single
FUSE-over-io_uring mount on a 64C/256G VM:

             IOPS             P50 (ms)   P99 (ms)
  Before     3.77M            4.31       4.62
  After      5.98M (+58.6%)   2.69       3.12

Comments and questions are, as always, welcome.

Thanks,
Baokun

Baokun Li (3):
  fuse: allocate unique request ids with an atomic counter
  fuse: allocate unique request ids from per-CPU batched ranges
  fuse: add fuse_unique_refill tracepoint

 fs/fuse/dev.c        | 64 ++++++++++++++++++++++++++++----------------
 fs/fuse/fuse_dev_i.h | 19 ++++++++++---
 fs/fuse/fuse_trace.h | 19 +++++++++++++
 3 files changed, 76 insertions(+), 26 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.7

