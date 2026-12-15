Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367280;
	b=nrZ7/rRpUVEpHuaTtb31FjuGPfIHhltnH+QApGL14JVmU4JNNJiHL6UYA3cTg3hKBg4F
	 AoHkdskp66/HUu8ueMgiyMVI03vrYMWBil1b+gOutVFOGk7tgkyWAgfSsLyD47nA3Qcza
	 Man/mMP+/KAJ6EkRZoOr0wqUFxmPXvNu8hvme4U58Vf27FabTBQJxbyjM+pG+wtn3HM77
	 4J20WY9Q5/R/WHrBox/fCAvxakVyhtyC6KF9QBrGUDh+0P/dTjXHGEgrfjI7bnxubZVKB
	 14cg7Yp0g8VySmtOfFFapHi+Nrdq/DvhV9aLNcvHnv07ZpkzJ4wSY7M47XpRLGX0mJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
	b=Y22C3bwYoQTBoULySUB1PDeyfUkjjH7ewUt+WTD0DBZRN7E8h1bRkvcOqQb85uzqWoGd
	 0So/Opf8Q/zeW8w45s+Tm6+HHN+2n26t69oPeHmpYUHM0bheA+bCqrvVkC8OrWUzL0Lkb
	 tjsMm5KC5M5tQqZnPNFn0WbYtlwp54ot4PDsJ8UsQhED8xutDPoM9kjHgEOwwOoqp+FRo
	 vNbO/QjDJjGGuiQAFVUSYTabsk93k8dPe24Oa0Uh1W+GUfaa02d95rChzo6wDWdZBlNAF
	 60rv5VBzOivOx6gQL01AV1F3KlaHDRXMKqAAwbLVMG1LCwqYJwrnwpjaPV3XtOYrmtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTVkAcCJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498CA606A31F
	for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 20:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTVkAcCJ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dee593f18so953504f8f.3
        for <fuse-devel@lists.linux.dev>; Tue, 15 Dec 2026 12:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797367277; cv=none;
        d=google.com; s=arc-20260327;
        b=UgDRCeQ/Ov9nhsgV+a6HGHmulUq2pyV6Wt0xEWR1BfuZO2RAiVbRn/8FRWj8td3KBm
         zuvpv6/yyYvVHTN45j/AlnvS+t6wI4as7ecQeIBIXVzqNBlEfLC4XWG96KbK3PmLLiOk
         2XlGW4sjwiqYQuk6IYIMuUwNj25fuVK/0SIyN/Fxr8uSM0ADWgGbCtcqPA73fYleWlZk
         +9X8QIaOArk5sMDdDsWHaGXaNX40xXl7YfFN+6alUEqp6kC+KAU8EhH3EpZJYpBaaAPz
         1WaHf/5k9CdpzvkcL3iFxAs5y70/evhLdhB9syerHJ3VseT4HLRw2lYT8f8N3ZHj7hV7
         2BKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        fh=/8vCck7HGXgftqcnCrDfPVwxkZZPmys8QjsVOdjuTtY=;
        b=ba6VlDN782uMgKAABlAVygdBlvOwNTIYaM3bjV8TfFKlY649mu/d98pySNRFwiJETA
         x9ErmDvPFHSNL1AF7cBOoE78Eqszag0rJ66c3INDKjrnLdctmRTkSM9JqlLP3M9P27FF
         x08JD6+n36SreCwrA1wmTxPKajPqbbZRiir/58cfi5TQq3aeGp6aUK2FvYfC1nKQeZRy
         aiLneMFN2C94tR8Asrq8QOLZHxtIiLa+ngkUymGf6zxbHpsTpduNXxPZ7PmOktqKrWgl
         1+uGXVSTeREvTDGTpuGwToSgiSq08Vkhx+8mdm6q/yH3MouR99OfIDfycq8Y78hTXU51
         F5Tg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367277; x=1797972077; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        b=WTVkAcCJm4v1PzpW8NoRA2aNgsZFJLVx9OOPeCw7xouujkIMne5BXbH2EM1bH5Kjk8
         BgAAm5rBRRixKAgHmhP720D+UCgqIU2LZs/hWB/HIttdEog3QvDW0NYAhZ5ek7A0fxwO
         FNYiDI2Y4D9NZkh+xf+NTVWeXx4LzF3uwSby/QiKn8IBYvdyKPUUhUfL02uCKEmWXgHG
         WuJN2pD+Vlfj3jf3inPF5TO+zBgVBB6Fsi9Jy0jLHCkaS3oYWlKqTidTWIgUMoUlCJfY
         1wVTrtzl3PjQVGqQhA+z1E4ATc9Hih339i66cElGbe1SvWHDuCP04vsktCe1DaE7J0xw
         pVXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367277; x=1797972077;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        b=DySJcNRl28oKh5brfi21Xyg+H9boA16dGdUQPc6kxKE9efXNqX2Yn5IzYLafiMI7lS
         P2GRT89kby28b+W7cZ0hdp0x06P7kHXb49n2RLR4ao1bezlW6mttImj0GN8T+O0XnumO
         /by3wFdjXLp412GtfCEWkkFJ04qwByuuh7q5QpPvaZFdyeK5nZN/KhQ0xuMbWL9PkJi0
         v8AoXjrnTn3oC/2z97GOkCMrbKpe+pCS/ZDj6Hp+xcDvm8YhEr6YCbc3AUxU5c0sViMD
         CfbUAOD0lO2i5+3YvvGymNgY6UHUnX8DuJsOGXdusSpgOK+JPPyOQeWTkaqAPySixHTj
         GguQ==
X-Gm-Message-State: AB4q+uHTD83lO0IXaGaO2UUi+LElnlW/o89VrxaQiNob1G0MbK8h5qgc
	a0pY31c0zBFQqVeWcv2VTMIReaC/WEpiY2IuhksztkaWRPgxBEaYjXxtOYHIc5VuI97aJc9bzYV
	gVaeZpq3Wbo7aLhszGzwTg/KVjST1Xw8=
X-Gm-Gg: AZFdTZc9WMCUW3CqW9yUdh4ZZoISwrim+Tsg1VgpTFtysqyBbrymBgj6QJqp9HpU7R6
	W3D1XfAGQoEJRPi3PYEZNOjzp78QOkQOqIxVCjq/GDimAcLEiJymZ+LCyei9d0kS2uG6xmkByrU
	NmpMq/bwPuvleraj8O6FVWYmG1Pq5MJDZGTC1hCskuzUifQfUAEz9xW9bPgc9FsC0WLO+8RPNAP
	VXAtWP9hVxdCIWirHJ8feMyrOMK9SSTLhM1kILtkeZQS/lYbcGa0OS0Y+MhmEeB/Ucqfk2sE4mb
	/Fp0IfDXkYjjkAF/kPpWr2OvNcugS2MRpJ/nfSPMJka2zOCO0MG4tKeE46oHrlaf6cNngQDOnE6
	la3NUNlPEu7T2A40NAhJ2DsqSN7LN713rDN2mmWr6od+nafO38TzyRr/FAoCgLsnSNG/GcQ0fUm
	w3xXulvoF2ITAAeFPRdarBspj8kNpCdjnvB9Zx+q20
X-Received: by 2002:a05:6000:3111:b0:4e5:d5a4:a85c with SMTP id
 ffacd0b85a97d-4ea7f388d8bmr66168f8f.43.1797367277491; Tue, 15 Dec 2026
 12:41:17 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-2-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-2-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Tue, 15 Dec 2026 12:41:05 -0800
X-Gm-Features: Aa3M54qjmam_Gk5s77lcHU4SQy8FkQp0AEBwi9LcYatECtDPm9Q3owhGYh5iEGg
Message-ID: <CAJnrk1Yb4=b30D-EyE4YxqZ4SCTvTCzgXrskEB8haza=94GsAA@mail.gmail.com>
Subject: Re: [PATCH 2/9] fuse-uring: run commands issued without uring_lock
 from task work
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org, Lee Seong Hyeon <ihopenre@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: Bernd Schubert <bernd@bsbernd.com>
>
> A FUSE server that set IOSQE_ASYNC on a COMMIT_AND_FETCH SQE had the
> commit issued from an io-wq worker, without uring_lock.
> fuse_uring_send() completed cmd A after dropping queue->lock, while A
> was still on the io-uring cancelable list.
>
> The server could commit the next request on the same entry with cmd B
> before A completed. fuse_uring_cancel() runs under uring_lock, which
> did not keep it away from the io-wq worker:
>
>   CPU0 (io-wq, IOSQE_ASYNC, cmd A)      CPU1 (server)
>
>   fuse_uring_commit_fetch(A)
>     fuse_uring_send(ent, A)
>       spin_lock(&queue->lock)
>       ent->state =3D FRRS_USERSPACE
>       ent->cmd =3D NULL
>       fuse_uring_add_to_pq(ent)
>       spin_unlock(&queue->lock)
>                                         fuse_uring_commit_fetch(B)
>                                           ent->cmd =3D B
>                                           fuse_uring_ent_avail(ent)
>                                             ent->state =3D FRRS_AVAILABLE
>                                         io_uring_release()
>                                           fuse_uring_cancel(A)
>                                             ent->state =3D=3D FRRS_AVAILA=
BLE
>                                             io_uring_cmd_done(A, -ENOTCON=
N)
>                                             kfree(ent)
>       io_uring_cmd_done(A, 0)
>         // A completed twice
>                                           fuse_uring_cancel(B)
>                                             uring_cmd_to_ring_ent(B)
>                                             // use-after-free of ent
>
> Solution is to re-enqueue requests to task work, similar to how
> ublk_drv handles it.
> Generic recommendation is that IOSQE_ASYNC should not be used for FUSE
> SQEs, there is no gain: the queues are per core, and an io-wq worker adds
> a thread switch per command.
>
> Fixes: b6236c8407cb ("fuse: {io-uring} Prevent mount point hang on fuse-s=
erver termination")
> Fixes: 198f45eeb9f7 ("fuse-uring: fix moving cancelled entry to ent_in_us=
erspace list")
> Cc: stable@vger.kernel.org
> Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
> Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
> ---
>  fs/fuse/dev_uring.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)

Reviewed-by: Joanne Koong <joannelkoong@gmail.com>

imo longer term, I think the more robust solution would be to
completely unlink the cmd and the entry under queue->lock when the
request is handed to the server (eg clearing the pdu's ent pointer
together when we clear ent->cmd) and having cancel only act on an
entry its cmd still owns.

Thanks,
Joanne
