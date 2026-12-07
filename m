Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681044;
	b=bn4zikFAIZXf0ILeA7TvthlJUjW/bqIU86L543ktlJbORXslNJD1+hRJoF/+LeELoon1
	 14ygeJDp3O4jp7gU9MN+II3mvJKCBssnm9Xgmr3GByQeR6hnaxzXSwV0efa2u2Pe6KpIm
	 wRiFoOXQ2EQeWdv+vOvzPcFMxLOY+p2mfFB5BluuYkum+dxJAeXgZLyun3DuXWhBZu0C8
	 dPRdR28TCrzj7u4iebp/5o+h1bq6wiboEdvdP4iSZuMlHKK9VsUazwVKPuPXvPHn7goQ6
	 M8YcAcohUMrmkhDeqNzOMifpD2VuUW74IqzesSiN/Y622FqBgPP8XKyOt/g4ZtbwA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681044;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rhGC9AGEMZ021Wz6VIwS7jj3WoTLAtgR5m+/wbW7LHE=;
	b=sBIMTOkWVUPK/Rd5hnyqoyO9B5FoEE9D/+dGTDremd/a69P7cCp9TuJuU2TgFC9H/ZLs
	 fvU4+ug5cNzV+iCVjuAY4atVjGMZWAaQg+4EZwQ7kQ1XKOqOBiEz3YAqOf76kW2mWxgyV
	 /tQoSAgtl5Ae3qgDQed68nKg0cn6ReqX6sKmoWLHDwlxC2MkXIvc+OmRi7z7bdslNhJs5
	 fjJSe/hdpv2yw2lxbqGWzPaAmwTNSe0DmNgbEDF71WpR0hfCRqdQy88MEO1GS+4YYmgyt
	 snL8DkPQGaGleeCda1RAVbOBtFhCxcpkEV5QD+KtcztCFvfXKoj9pYYC4hDN3xtRcOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=fQWRlZE6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HVvvtN0L;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BA3606A31D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=fQWRlZE6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HVvvtN0L
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id AC2A47A02E5
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 17:04:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 17:04:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796681042;
	 x=1796767442; bh=rhGC9AGEMZ021Wz6VIwS7jj3WoTLAtgR5m+/wbW7LHE=; b=
	fQWRlZE63uT8WYzB80iDN++VowWNHamEqfoy+I4gzMoZb01aQE+iHu2YCkpIF/iH
	Y7LI6aCZK8Iw5am6Z1QOm77ekmI9oAhh2jWNc14kjvs6TuFSDH8cv9OoTgksGR+h
	ya6ZwgWTHrLwO96JALYC6u/tDpKByMxoQM8vv4a7eJcE1NSKEbXdRHqtHmCh6tOp
	Y++XxaoG7pobXGMmOOe4h5NTA/PG/ozVaetM/8xroev9puOdWRyt/s6gFesoKkiv
	mnLUXEF4y/mcGU3OfJIyNngvSvdBneW+zC/XMDr9WOwxF3iiW9X/84DpYHwFVxCT
	Mw6b0kj/1Akm2UutJhlQ2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796681042; x=
	1796767442; bh=rhGC9AGEMZ021Wz6VIwS7jj3WoTLAtgR5m+/wbW7LHE=; b=H
	VvvtN0Lr3jBDB+vHVfTFyj1pmK2KEZLaStqXH3RNDYZY3KXVThMcNPbzwHSjymTl
	otdZ5LKc2CNHOQhL/COPu8LPwkIpeAypDVu18eEGIbguMXRIw5/9yCNEN39KbMfk
	MX0iitjiKRAWEknGy4foaKNhXVeUSJSyAiOKvUSQKasJiEn3ESkeeVYgC7MuhufD
	Ytm7QViaWm9KyXNyGkRA7+CB4I2zw18ZFbTQlGt5Py8V0tGdFvmoUH6vF/Le5TdD
	gzriVJBpuBJpuiz1H4kz7YAFjQo83AwkUinVkk1oK9thHvJPMnbUo05t94FGfQmK
	V3np7sCoqg1tnQEwRtirA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796681042; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:BO07TPEC848RHByQ5ApOxj091XUpzyG20ggL8PbS5TYT9xO
	p/8yMsi8bv7VRXHi9zR691+uxxQlFpWoRaXb48lpgyQuQ+mTwY7frtHQ8WYKHFC2
	MLP6mt1SzoPXZITKXA4YDGYfx0FdeEtS0nBi4Kkm3sapn/MjPCOa5BNkGzV9KW1U
	2oGifbcLoXU5jEOrDpyTsdStPYbgBghzLfc3rir7Kay/Gy4lC7LHnKqxSi8VCKYU
	2NjtZpncSb/zaTTHitDFyiUqidy2o1ea7TjiBK6NeqOQW/ioGceE9IPigSihdlGT
	0LicxdKdh5iJrK1FULKR20QnVlYeJzvJTpNSAZw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:7WxFXgAqLmyw/MFAtRq3nWrad5mRIIHu3T+oeQSSFDA=:AYgKTzDt+dAlrycg8Zc+QT2/pVmVW3iOtC4ObLyq6ko=;
X-ME-Sender: <xms:US0Xa60husWUROeYyvDdG3rUwr40W-cH2doYajIexYvcUTW-3KVXLg>
    <xme:US0Xa0GFLN9Dr86Z04iAN8TTGezjYnaMiHdxGS4YzjRJA2q5t03Zc2i1uxPi29ebB
    -sh-9oVpXPuHi4ycm1rDZ_dhJkjaf1gNLWSEAv32RIdXi7wDbrlKg>
X-ME-Received: <xmr:US0Xa34wg6kaqqTJJTJXwj3ZnhfiyT4Ob__9f-WTFti87cl-jXqAt4R1_BkCPM8Y5hdmHfjX42TZiy6s54fh7ULNXfgKv4AVh_2YuKJfTvzu_eZMeg>
X-ME-Proxy-Cause: dmFkZTFceJEKvW47cYmtQ+TTReytwxBn00stVQRuhyGKaReSEzGQb/a9s/M/7FcO2ZWimH
    xVfwGV4fkDuRX6BCgDMJzsBsv4t+041TboQERieAB2oMOXUN7gcOzKnaxKU4sGAds55oZ8
    ps5PJuhhnOR66Xgt74QKr8Mz1AtGELU6c/UdCU5Vxg625CbTcDh6sf0AF7Flnw0oY187/2
    CPpXGxF7g5jwlSv1B55oOP7td4Tclx1mY7YLgDJL4to7XGf0fLTUqYGR3RTymRm+9yK4aZ
    IhIpEPsWD+C0VTl6GvKqi+O6oZr4YMNqSAmtOw1usjX12AkjS9rjgQHy3i21xdoDWem6Lw
    BHGS9Dxyery54bt0RSM+1TJXS8aOZVVpeZIOYdL28HG5G1F2zcAiJvBPsp1lJTSsGXymXc
    Lhgm4CfeeWMrlyQw5MwubqxxS9IPL+AYdsguC/K2TgSId+zKq4Cnc6JClV7wtnEJU7LOLY
    Q+SgP7v6QRJturdM/y5j537yR8CQ65z4ea/np8XaAtlHO1xJClq0SgypqDZvkzdrkx2R0k
    7Rzv5Zqm4AKn6Sq0+SEBk6jo6ZpgudafxkguG+sz1Ng4Ma7qmprNEDNbeHyNdI8hYwNu89
    +XvxBhE0uyUmnXAFO7qmTTbrPVTdBH+2797joRRkNcwUnppl3M3g5nT9zfuA
X-ME-Proxy: <xmx:US0Xa6vntNv-c6Uxq91FG2m1P3VSzfEkjlPRfSpmdW-dNSnkM7rlyQ>
    <xmx:US0Xa457D53DjMDD4roNztxe_eGrFlsMgWCBJYJDI8grAXVc9zFVYg>
    <xmx:US0Xa1V9FyLgmrzLQKZspBsITiblTUJ-RWK3hl4XR0Y6rCKL5b1juQ>
    <xmx:US0Xa6_O4WY73tRpBL2XxQOkp_Tt9eptf84KVw8leU_HyLPfxR_LbA>
    <xmx:Ui0Xa1cyK6u0Jtfxs7-3WqfPpb89trKMIT9owbW5CMO9ZmOjfExx9bmH>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 17:04:00 -0500 (EST)
Message-ID: <8c72ffb4-5cf5-43c8-b81a-86f3687026e6@bsbernd.com>
Date: Mon, 7 Dec 2026 23:03:58 +0100
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fuse: honor IOCB_NOWAIT when reading requests
To: Jens Axboe <axboe@kernel.dk>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, Yun Wang <arsenova@a7snv.com>
References: <20261207-nowait-fuse-v1-1-93cac973f9d0@kernel.dk>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261207-nowait-fuse-v1-1-93cac973f9d0@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jens,

On 12/7/26 22:33, Jens Axboe wrote:
> Treat IOCB_NOWAIT like O_NONBLOCK when waiting for requests, and set
> FMODE_NOWAIT on /dev/fuse and CUSE channel files, so io_uring can read
> requests inline.
> 
> A nonblocking read of a sync init device that the mount hasn't attached
> yet now fails with -EAGAIN rather than waiting for the mount.
> fuse_dev_poll() had that same wait, which blocks poll(2) and anything
> arming poll on the device. Wait on fuse_dev_waitq instead, which gets
> woken when the device is attached.
> 
> Writes can still sleep on locks, as they do with O_NONBLOCK.

there is similar patch series already

https://lore.kernel.org/r/20261122152514.467423-3-7z0423arsenova@proton.me


> 
> Cc: Miklos Szeredi <miklos@szeredi.hu>
> Cc: fuse-devel@lists.linux.dev
> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> ---
>  fs/fuse/cuse.c |  1 +
>  fs/fuse/dev.c  | 33 +++++++++++++++++++++++++--------
>  2 files changed, 26 insertions(+), 8 deletions(-)
> 
> diff --git a/fs/fuse/cuse.c b/fs/fuse/cuse.c
> index 2538db153991..95efd6d1fd35 100644
> --- a/fs/fuse/cuse.c
> +++ b/fs/fuse/cuse.c
> @@ -538,6 +538,7 @@ static int cuse_channel_open(struct inode *inode, struct file *file)
>  		return rc;
>  	}
>  	file->private_data = fud;
> +	file->f_mode |= FMODE_NOWAIT;
>  
>  	return 0;
>  }
> diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
> index b198cc729cba..d6619cff3ad4 100644
> --- a/fs/fuse/dev.c
> +++ b/fs/fuse/dev.c
> @@ -1422,7 +1422,7 @@ __releases(fiq->lock)
>   * fuse_request_end().  Otherwise add it to the processing list, and set
>   * the 'sent' flag.
>   */
> -static ssize_t fuse_dev_do_read(struct fuse_dev *fud, struct file *file,
> +static ssize_t fuse_dev_do_read(struct fuse_dev *fud, bool nonblock,
>  				struct fuse_copy_state *cs, size_t nbytes)
>  {
>  	ssize_t err;
> @@ -1459,7 +1459,7 @@ static ssize_t fuse_dev_do_read(struct fuse_dev *fud, struct file *file,
>  			break;
>  		spin_unlock(&fiq->lock);
>  
> -		if (file->f_flags & O_NONBLOCK)
> +		if (nonblock)
>  			return -EAGAIN;
>  		err = wait_event_interruptible_exclusive(fiq->waitq,
>  				!fiq->connected || request_pending(fiq));
> @@ -1565,6 +1565,7 @@ static int fuse_dev_open(struct inode *inode, struct file *file)
>  		return -ENOMEM;
>  
>  	file->private_data = fud;
> +	file->f_mode |= FMODE_NOWAIT;
>  	return 0;
>  }
>  
> @@ -1590,8 +1591,15 @@ static ssize_t fuse_dev_read(struct kiocb *iocb, struct iov_iter *to)
>  {
>  	struct fuse_copy_state cs;
>  	struct file *file = iocb->ki_filp;
> -	struct fuse_dev *fud = fuse_get_dev(file);
> +	bool nonblock = file->f_flags & O_NONBLOCK ||
> +			iocb->ki_flags & IOCB_NOWAIT;
> +	struct fuse_dev *fud;
>  
> +	/* don't wait for a sync init mount to attach the device either */
> +	if (nonblock && !__fuse_get_dev(file))
> +		return fuse_file_to_fud(file)->sync_init ? -EAGAIN : -EPERM;
> +
> +	fud = fuse_get_dev(file);
>  	if (IS_ERR(fud))
>  		return PTR_ERR(fud);
>  
> @@ -1600,7 +1608,7 @@ static ssize_t fuse_dev_read(struct kiocb *iocb, struct iov_iter *to)
>  
>  	fuse_copy_init(&cs, true, to);
>  
> -	return fuse_dev_do_read(fud, file, &cs, iov_iter_count(to));
> +	return fuse_dev_do_read(fud, nonblock, &cs, iov_iter_count(to));
>  }
>  
>  static ssize_t fuse_dev_splice_read(struct file *in, loff_t *ppos,
> @@ -1623,7 +1631,7 @@ static ssize_t fuse_dev_splice_read(struct file *in, loff_t *ppos,
>  	fuse_copy_init(&cs, true, NULL);
>  	cs.pipebufs = bufs;
>  	cs.pipe = pipe;
> -	ret = fuse_dev_do_read(fud, in, &cs, len);
> +	ret = fuse_dev_do_read(fud, in->f_flags & O_NONBLOCK, &cs, len);
>  	if (ret < 0)
>  		goto out;
>  
> @@ -1978,10 +1986,19 @@ static __poll_t fuse_dev_poll(struct file *file, poll_table *wait)
>  {
>  	__poll_t mask = EPOLLOUT | EPOLLWRNORM;
>  	struct fuse_iqueue *fiq;
> -	struct fuse_dev *fud = fuse_get_dev(file);
> +	struct fuse_dev *fud = fuse_file_to_fud(file);
>  
> -	if (IS_ERR(fud))
> -		return EPOLLERR;
> +	/*
> +	 * Don't block waiting for a sync init mount to attach the device,
> +	 * get woken when it does.
> +	 */
> +	if (!fuse_dev_chan_get(fud)) {
> +		if (!fud->sync_init)
> +			return EPOLLERR;
> +		poll_wait(file, &fuse_dev_waitq, wait);
> +		if (!fuse_dev_chan_get(fud))
> +			return 0;
> +	}
>  
>  	fiq = &fud->chan->iq;
>  	poll_wait(file, &fiq->waitq, wait);
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261207-nowait-fuse-1d13daef1bb9
> 
> Best regards,
> --  
> Jens Axboe
> 
> 

