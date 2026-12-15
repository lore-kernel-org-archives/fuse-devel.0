Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797296391;
	b=Cz9K6CQ9PXEIENAwDHRwpqxxOoDSdcIF9MHFZLyIJgluFkzsDqweZfImSIDd1Aiq/maN
	 wGAikU+fJ3aY76lI5vw7Okpw1asGPsgx3lSK7qE5umEqwblVz99cM40aeqVUV1Gded8Nm
	 DEya5m5jBOu/lAP0bW3ZfBqhoKn7vbdjcBEI5rulXTZmNfpx3P/GSx8OxczmnpKBrdcam
	 TBlBMP8RbW8BQypVT8xc+/gL2z6GQgzadSewESOko4t2dN0jkOVhOHQCD3xefSoeWi8vD
	 AhQGfMPZL7+3Y6Xqyw1NsJwv1DN6iRg+8pNaRWlYGvXbmEWmHTBs/GPD4k0uAGPwPAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
	b=Es2IoSkBncHiH5x3eqjd9brBiiHvEM6/o07zNfu//OwtjpYjW0y/Wpx76/Xwq+dLtHue
	 fPx1DWEuu06bvwoWyATQcL2X2IcAcmGBDfr0zVCNAYNH8TNBu8ZIxoiIFhtMbWlK9qhVH
	 0+ZiDaBuYjmUHr1CExAZl2wd/nOPpNdkxvQIPRaa/e1Y/NpzfyvUZidVBKRm7ZR5zzSeh
	 CCE3ux5BsCX8NM3ziQhC6tYXFGyDubpfM2VnZMI1CnBmyulh/kc2gLIqiF8QSg3EEkof4
	 5WBZuxRHCndfF/cE4op0qwXwDL3xxNuIiBBXSFSnGtUKwRj1FSPZ5pTVxBCQY+v5TVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP1y0ZEJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C46606A31F
	for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 00:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP1y0ZEJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so1889865e9.2
        for <fuse-devel@lists.linux.dev>; Mon, 14 Dec 2026 16:59:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797296388; cv=none;
        d=google.com; s=arc-20260327;
        b=NvInMb182cfekbyTSEjMU7EOsQl2lxRMTMBAGmaRbKBnIJ8DqlNnzX6fxBqZwdm2DH
         s5yc9Yx9uO6puRyJBmkhSgTwuJIk1DdrtbtGvfSEd/gJolYtVBmeEER8epr0zHhjqCG4
         MKz9JLn0mNo8kLAiBO2JIDs9Gvqvnhzn2P5WD5DBQuy4tdERsFoFl8RIrFfHOMpn2q5L
         6DMFOb89xbajNwpnp3yrhLuf7gHaQtfPFzHwSxiJgq19WSFWYPBuSUds6tpT3qFoWbou
         YH9UPCQ1i0d5fDeaQr37R716Qi5hjWh6L2cxfcJVbn6defm/GVePLfrHimCNuhCLnTSK
         A6xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        fh=3Dx35imOTyVXEmIfI/l8cyTn0oYkf04svLRebDRY69U=;
        b=nxCm/rVdYVq4/VCc00uQpB3yEPI6mnHvD+ps13xWZilyQurd0UnryDjrlm4Fr1aIm9
         e/ZPLE0n2x2ekBpnAOz4Zk0+h2cFmolTSw+lUeuddYoHNzqo30GTz0na3L2xLoWIEDLj
         0lNeHIDdwPBY/dHAgWBfuGV4bahm+mMPEbkg9LfG/W9IkY8MTntQyIynuh1+e2Y9OYGm
         VfQWzYKkX90akhpnogrRanTuv4zd6ruGl959zkbqO63BLLLf6h8p8dMcIj54cTMFI9Z1
         RDCD9xPBrkd64HLH+Gu0UKZiWYXZ1R0Jv5M0QA1eDaNdsOE/M8EtgybfPHB9UI7mnJmj
         azfg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797296388; x=1797901188; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        b=XP1y0ZEJluRzwe+Q/chOw/KQfLr0apBF5Ngi56h7HBopQW+OIGFla/wULPlEbDt/aJ
         71PxiVyQ5j/9AhDkG5U5YR50LC0HFQxMEJJf8My92b468s5+f//rVJ3Ka+TvUFKN2g1T
         VyRobmbl+GDdIMte7RiL7cSCkFVtYxEZ+cJwyFMbz6FBWTvRMa/abRsQ43KaX8tDiKpc
         S2ny2r1s57kl01CWGMEvZKxPeKIt5lUQ4eeqWjPgMGq7CwOuNdRmtVJz/rQabG4pN5nc
         J19E5a9Kb25rol6xoVbW3NLHKk3wxJ6xStcTys6AgWQlLwjkG6bUTNK9qdjz7CezUxKB
         aVUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296388; x=1797901188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        b=KtOXTlsRLBcx8gvwWqhO3CB7eCIqK7uPnk1hlMUSRTTUdmUekg8kGoQIVhgDztERjc
         4t4B/5iUE2CemDCSrLu0MpxBmUO13gEHpcypElAZfq4LUQt8t6E/MZrJrVrukJ+wM2oO
         3MFSgioQIgpGFZq5Q60fYO4jkVR7th0/A5loYJg1agXY810MpIMdIwy4ltypTKxLYlxA
         Vl9aPYZ9BBQQJ+d/YuR5WrHKvT6vsVUV72L3a72KKt4RIC398YRfU9KA1oU0nphaO8ab
         9T3EyrCd6LvCmqt4FThWbG20vslHWCkbcmFGx+6oEuMjNkQVbbrqvPZe+LCU/3HxO5Uu
         Gu1Q==
X-Gm-Message-State: APuU4Z/Bz4KpWA203Ljrr+sjLI+CyPTYZVtYyDNROaZD2HNeH8LUQhCz
	6UgpH2OPxLQuPTmxii2jsalcGidTb2pYlSndVIN39T8Zu7Eg3h+z5x2xuTmr/9i1SU9xyI15Jm9
	e9BwsV0jsaRkAlkxKp1ZexvfDJ929wWA=
X-Gm-Gg: AZFdTZcVYCN53wTkccE0iEzGT1/DuiZxS4Gu4yPV0u+qn/IcPVT6vwPYTMPgTtzz6ry
	okPvvJQZJsQskdizbwnK3Cy4WQ0cXDXZp0pgH6n38572YYI0EjqjrdxWkcLylUOwpS8pDwmeQ6c
	sHrUCbOiBNPHiEtIaojAnN8PjxiY/o5BSDgO2rCLx6toK1Un6FjVJnSy2B1kOuuBjxuVn2BZ9c3
	KlAJC3I9QCgSAbQ2dgwYHINMllWn5OTxJElVlnb0fbnCP90qVb/BH/JBJCeMN1F5/zBPBZuPsMD
	qL7D5wLGsmNQyZRNCz7VnWVJcAiHXz/HqnRPjBXfr/mR6PwsP7ULhNRObUuGn18PP6DkM66ZaMh
	4deeEEeZID1N75zQH8fG6POuX6rfuNjxa97ScBP6LpxhEtd8uLzlzva4Koa78HCx515bHgcA7TB
	KGSobOjfXwSC8XXv7Q/sw=
X-Received: by 2002:a05:600c:19c9:b0:4bb:e402:33ae with SMTP id
 5b1f17b1804b1-4bc368965fdmr151570505e9.16.1797296388322; Mon, 14 Dec 2026
 16:59:48 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-4-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-4-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Mon, 14 Dec 2026 16:59:36 -0800
X-Gm-Features: Aa3M54oV1nma8eoiOxk7oWRFOJRvAmFc3IBoSuj6bF0y7XWZ2_o_puOu8Pzeswc
Message-ID: <CAJnrk1YiZLuofnD9Q_iRbir=Q-f3rajiV6Z52GdNNbGN2Kx7BQ@mail.gmail.com>
Subject: Re: [PATCH 4/9] fuse: io-uring: end the request of a pending send on abort
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
	Justin Oberdorf <joberdorf@ddn.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: Justin Oberdorf <joberdorf@ddn.com>
>
> fuse_uring_queue_fuse_req() and fuse_uring_queue_bq_req() assigned a
> request to a ring entry and dispatched the send as task work in the
> server's task. Until that task work ran, the request was on no list.
>
> A stopped server (SIGSTOP, a frozen cgroup) never ran that task work.
> The request timeout aborted the connection, but the abort did not end
> the request. The caller stayed in request_wait_answer() until the
> server was continued or killed. With FUSE_HAS_SYNCFS the caller is
> sync(2), so one stopped server blocked every sync on the host.
>
> Reproducer, with libfuse 3.18's example/passthrough_ll:
>
>   echo 10 > /proc/sys/fs/fuse/default_request_timeout
>   passthrough_ll -f -o io_uring -o source=3D/some/dir /mnt/x &
>   cat /mnt/x/file          # the ring serves
>   kill -STOP $!
>   stat /mnt/x/file         # from another shell
>
> With this patch the stat returns ECONNABORTED after the timeout, while
> the server is still stopped.
>
> Entries whose send waits in task work get the state
> FRRS_FUSE_REQ_PENDING_SEND. The abort ends their requests and marks
> the entries FRRS_TEARDOWN. fuse_uring_send_in_task() then releases
> the entry without ending the request a second time.
>
> [Bernd:
>  - put FRRS_FUSE_REQ_PENDING_SEND entries on their own list,
>    ent_pending_send, instead of ent_w_req_queue
>  - end their requests in fuse_uring_abort_end_queue_requests() and
>    mark the entries FRRS_TEARDOWN, instead of a separate function
>    that only cleared the request of the entry
>  - fuse_uring_send_in_task() keeps its if/else and decides from the
>    entry state, not from the stopped queue; the cmd of an aborted
>    entry completes with -ECANCELED
> ]
>
> Fixes: c2c9af9a0b13 ("fuse: Allow to queue fg requests through io-uring")
> Cc: stable@vger.kernel.org
> Signed-off-by: Justin Oberdorf <joberdorf@ddn.com>
> ---
>  fs/fuse/dev_uring.c   | 50 +++++++++++++++++++++++++++++++++++++++++++++=
+++--
>  fs/fuse/dev_uring_i.h |  9 +++++++++
>  2 files changed, 57 insertions(+), 2 deletions(-)

As I understand it, the problem is this flow:
* the request gets assigned an entry at queueing time
(fuse_uring_queue_fuse_req() / fuse_uring_queue_bq_req())
* assigning the request takes it off fuse_req_queue and clears FR_PENDING
* if the server is stopped and its task work never runs, the request
is on no request list, so abort doesn't end it and a caller that gets
SIGKILL keeps waiting uninterruptibly

Would it be a simpler solution to assign the request to the entry when
the task work runs in the server's task instead? That would mirror how
/dev/fuse requests stay pending until the server reads them. A request
waiting on a stopped server would then just be an ordinary queued
request, which means the abort, timeout check, and
fuse_uring_remove_pending_req() can all handle it without changes and
we don't need the new list or the abort/task-work handoff. It also has
the added benefit of keeping the caller killable when no request
timeout is set.

WDYT?

Thanks,
Joanne
