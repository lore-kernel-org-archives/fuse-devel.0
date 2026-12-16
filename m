Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452343;
	b=RbKXddYUtCi7+ssbTYIP1VlTDsOU5Q3oMwzqxWb6swBBaWcdco1euC/wrTXF4SqrkO2p
	 zLBFcAhGc5905z+Y16LOFX+KxuMBPAXdsBavg2s2kJbCgJFJzlZPd/gYQCRLrg7TU70TT
	 ccjoWoyMtPtcNPfCtbOWc0pLTs/Fdb7OvVI7p+rIt+cvGxXdczSXFjuUi0acK9Gs2Y1p6
	 2Sz3SqTo7sxRPmDvXcqpuoJXllR6fYSzMsFEZ7tDQ/ykz6Y9YXqtMTwsRA2CKy/CVTpAH
	 anA8Hn0BcQhTKH28a4hTRpMBfKH2BiViErSrARE6ETqX3/F94wWIrTxp8U8QLYRtcYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452343;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=VqGH7rl4TzfbDAFdyyvU3yinmiIHBWRlJmdNazJ+QX0=;
	b=PVTY2JS/l0+bOLXvrnEFnkfpk9AhImxf4RUi55ODqP2NY2bFbF2ZhQUYjVGpD6J20xVz
	 aQtsmZwF5SIS1h8njubhmX2a8FcuwxYizfuejSnDHeLxmYckzEyunkJSgMk1ZGT7zuD/v
	 zWEE7E8vuxHS6bJJn2tphmsELSNymoeNAtg+YrXAnCpGJ93ZnJ//ZNFJQ14jYkZG0Hdnr
	 S9W7nmXfsGjhQJ4Nh5Ye1WIbAu8TF54MReOwJRStkTA0de2FHVCfiFb0YOuJIwv0G1xve
	 f//vQ2x04p/xId/+odNMpNE8//jID9b4gDlAHylFJdf9Wb/FJfAx04i+otEjdt++HLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=DMf3Wtek;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Xj6QJYTk;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3580606A337
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 20:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3580606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=DMf3Wtek;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Xj6QJYTk
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 0FE411300660
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 15:18:53 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452332; x=1797455932; bh=Vq
	GH7rl4TzfbDAFdyyvU3yinmiIHBWRlJmdNazJ+QX0=; b=DMf3WtekYq/L43TTTY
	pqdRfb9ZLn6pPNtQKnWT36eBT/CnM/sOmoitzYJreYzRhJPxnPImC0vv/yPS+Duh
	mXbXEjPcgWR5jjWh3ysVGLWt/b9zIMPvLmND/Kaul6KZ3Eh9K3LOH7noemc52UlI
	YvEG/d7/FiQ8PbN9NGobFfX1WYm0e+UQr4e2oevilCe68xKKmEPsIuOuG7CSZXzf
	s2Ut1Vjy5H1B9TC+/1k0jYvRQAYuDhlz/8A+/in4mGfPSZb6M4/HnuyPicrmnUMf
	ilVlrLjfT/q6oEvjst2g/6FsOwPEwCHaP5PrEJDdqtvFuWBfkwVKOYkpVVO996Bi
	PxgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452332; x=1797455932; bh=VqGH7rl4TzfbDAFdyyvU3yinmiIH
	BWRlJmdNazJ+QX0=; b=Xj6QJYTkoERB3XROhWoZMNP7XbMPqsIG2zZwLuI16dYw
	V++7KOWicwicJOVFEYfg5JAyqHUR4vUrrb7Udk5VCSQoXkJm6rJwQzYKUuW3IWw/
	fWSpjGZudI7ucjPdNvsqKqK3tX+Q4nOBOSF2wZbpjtKhblfGz5OjOypGAaoxHrxE
	/FfWgXIEQnDpiZ0FW+vzKWvrzjPgGZN2DK6O72RYybyNf1CcRCxWX+BnghRjaYjn
	sgdfzBcvWA72HyB5IyjzMj8ijrZVO9bHvOZBy2Pm0fynF55i+h8Z2VB4yt2nfW89
	7Ldytm5sDDskjkOw7bvCQJVOa2BzvRi8ZYsmjq2UCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452332; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm1:rsa-sha256:TL/W+2o7Ab9z4a5/UB/7Xs33RxcIJIbaSQSWt4KWHU86BIe
	9i+TymUTQmgUbKgELGWPESbsyA3YbARFGDMLXBoXmODd+ZGv+6DEz3tFRQXohoum
	1mdy0EpihtZy+fzZ2ZUOazxGhaEDDb90XwBkA4k8qfTqLFOun4gp0EVyhQpHbUiy
	vyW66xxTVDiG8ZUO+avZmrUdUjkSTAGS6z0WmqhH7XvRNsasNe6fVb5Z8ETLbT6h
	TUknVEEFfRAU7HW2vADKOJxT7MrZT8+1pWxWejPZVc14Ofv6PsHcB+/5HBs64U6b
	k/eTw2fhn5R1dVetaCTfupv98cReQlh3Gyw4jEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:UI9FfqAxnUc0gzQY6W7iQa2C+cDyMfnREiBLHH416/c=:XzpmxERT3D7iSR2mH+vY0fTPhZsQEIl9GprnGGw6I7I=;
X-ME-Sender: <xms:LPIia3kV6UWEGTzc_Zw_zUothe-oyL3x9Se-HeU3rLPf-KVBDae5OQ>
    <xme:LPIia1quo8JNm6ZCLU6-XJppZvEdHJh2KqP3K5KwReHnbhIUOAaM2xiBFOt1tF5U8
    XELIRxNN7NP72PugdlLaF1J98LSFh9SWeV0sQFMGWNSYSMy039FNvE>
X-ME-Proxy-Cause: dmFkZTFjkoHxSN/FUXh9QPaV4VbSfj+QbQEwh4jHg68F4x3oRgrc46xRt8s5XCmTvw195P
    V1tXyE1ZtE9Ygt5d08XKz6j2arzUgQiJ9DfHcFsAhSNtL/ZkFHc8C5RBxJrueUEYMHc8e9
    h9b3SfpribwEppVx8MD75/zBphAqX5gGz55++ypRknyla/bufP6C6WiQp6S6dWBElFtRYK
    rscdEbAmAH8uhm+VU2UV1r2cA6kh3VdXQr/sg8JzrESjxgffUWuje8NCsEvCajnCUehn4P
    DOFie3AbkAnUhGcTuRWc3mCazjUlLukq3LEYi1IiBspIRZY1ddlzugm9I7wSGH1855bwEK
    aU6Icp+4agqkOQNYRodDoABygpzh8eOL1Grejy1OfjT1txLp/mwyuzVJOxWMkfWxIunTdn
    m2l+GHiQRZbSJ3YF2RKZ558/H29JUj1WQWEyFn9l7xA0g15fgCXRQz1kf+t3ulnHeNhf9Y
    EKkLqhqnzLcE3JpFYkaDkDx2yoT9tqPzZYWLQ/S0oteWzSWzpZAHkBwmx0d18I0e2cg3l8
    c3Dq4xObdweATemWcnOVgnJP+q8hccEpc3nPPAtCC6b+ec8bNmxVpIVuM3lkLYKnORmXGs
    kseoJsriMKrkgD2uRP0nMnEwPsc/wKgU4cUUp9gf6tGrhwaCbqUYYmPKF3Vw
X-ME-Proxy: <xmx:LPIia07ZKJ1FxV-SaxeQ17NEhlX5COW2R5I-n-BtsJDHHaZUXCLFXg>
    <xmx:LPIia5nb-YzPdrbEsuSXmOIxZqiKbZVV17rMMoV-OVj6cPblz2wkZg>
    <xmx:LPIia9RQfelUoDB3OufkBUyWoNdNzAvcAmBw3q1Cf0ivNxhIHk3zjg>
    <xmx:LPIiawFSV0BVb8CvC6okk3fpmwGLdAiAeO__iwG88IQWPffo1GeG_g>
    <xmx:LPIia6O0rFNjqjNeYKEDJ3w2FCJBDXH5q7PCFT39Q2ViAQ6p0Dg1SDq9>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 14D5BB6006F; Wed, 16 Dec 2026 15:18:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ABpReY_wgVQw
Date: Wed, 16 Dec 2026 15:18:31 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>
Cc: "Alexander Mikhalitsyn" <alex@amutable.com>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-fuse-submount-ids-v1-1-4cc9088330fb@bacik.io>
Subject: [PATCH] fuse: use i_uid_read() and i_gid_read() for submounts
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

fuse_fill_super_submount() copies the raw i_uid and i_gid into a struct
fuse_attr, and fuse_iget() then converts them from the user namespace of
the mount.  That only works because only virtiofs has submounts, and it
can't be mounted in a user namespace.

Use i_uid_read() and i_gid_read() instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/fuse/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 1868a9e22bc20..dcbd1c9faa1c1 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -1662,8 +1662,8 @@ static void fuse_fill_attr_from_inode(struct fuse_attr *attr,
 		.ctimensec	= ctime.tv_nsec,
 		.mode		= fi->inode.i_mode,
 		.nlink		= fi->inode.i_nlink,
-		.uid		= __kuid_val(fi->inode.i_uid),
-		.gid		= __kgid_val(fi->inode.i_gid),
+		.uid		= i_uid_read(&fi->inode),
+		.gid		= i_gid_read(&fi->inode),
 		.rdev		= fi->inode.i_rdev,
 		.blksize	= 1u << fi->inode.i_blkbits,
 	};
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-fuse-submount-ids-6ddf451394b0
