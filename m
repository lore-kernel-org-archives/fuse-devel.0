Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683107;
	b=GTTMiZoc27yVyU2z1G/19OYy/mpULcaQOuPrfP47VpRJUHfAMCCSubbGz9pgOJ9uVx8n
	 gTWGT9NZqzZmXIOkf6Yz9YziKExaAZnmClAp5ew4YdnHDpHaGJNGh/sbIDs9sGdxL/S7s
	 AmGP1M8SxPNxMHFsCC8qw/1ehQNTQev7/tKWFukqX/BD2o41aULHGNauM+KrWHTYFnzH4
	 R4wSzSC4TsWCkZqcwmo9pqFhPos1LakwmfzWp9CjumcdZ+ONd1WnHmIJbOc/2c2rv8zXj
	 /iwLdt4AvOjeuxisOL4/eCJSWT1Pzb/5RJnyFJdoQhtTEB18Akk6158tFWUB0mhf1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683107;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nP9UcPAIUBiDA9fDr7HI2sSrV9Q5W64Xw72eyM2S4IE=;
	b=eaBWDO+/hrQlO5b3jX91xJcHxGeUGUeZkUpIWaofRu3J72hCj2voTktzsJ67K/5pdCR3
	 jYEQt1B4ub1AnEkfZjdw8RDdmSxA8gN56z/Wv3nbU6hPVmY38f/8lirc1SKHm6H3e2rjE
	 OvI8XeHbvpRp131PIw2wckgLLGsrfRcwtAx66k/l0O4KbX/5dYmLHUA7RDTnAw/YPMVaU
	 ByD8ZDnifqadljLSJ8Fw5+2wSFNE36G5fl2ympLpVWH/JkrhXqJiMb3SNYrElrwuk87CY
	 p+9TurxyRXuVej6XJvp44n6h1cE+RkB6exDuT6Jck/np/kZ/twVG6f+Gxaz2uHMoKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=ENjd52dJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kXg8vl9B;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50689606A31D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50689606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=ENjd52dJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kXg8vl9B
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A65347A02FD
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 17:38:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 17:38:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796683106;
	 x=1796769506; bh=nP9UcPAIUBiDA9fDr7HI2sSrV9Q5W64Xw72eyM2S4IE=; b=
	ENjd52dJ6FlSaJh7hyncza7L7huYuwF4PVOI/9lu/NGzLL/iQ3DeCoDna07s3/Yq
	qnxOjdobdq2NIUXeEOI6BkKyN6PIqxInk4eFO2Ij7IwXFq18N6FW7bq0oU5IlhXi
	W7BxNsTHnlYPPzSObkJqHRZm0vA/M7/QIMuFrpl+ZfbJ/KSZWSEED5sTN1RXhVw3
	Ky05X+9wPKYEDHF97XfbnOthoIp2/Jy4rwbztAj8zt5p6iVL3J9A7eG98s/svoSy
	xRKahcL5vTEs24vKJDZZZ0PBGK/WcwfOwdb8xg7JAO46wvvTe71uKDN9Chrw3QEL
	qz9ASvByKlsg6ULXH+Shaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796683106; x=
	1796769506; bh=nP9UcPAIUBiDA9fDr7HI2sSrV9Q5W64Xw72eyM2S4IE=; b=k
	Xg8vl9BNEii5PN7oV4DV947cM6RFK3/WHelaejP0NMIbx/PikfgcydPuU2dsUzv5
	CaFjafe6yBdHPMVMdJ2jvjt6kSIUwgwgdqx5FtE467POcTok+e6As9MNRtOZ5els
	scKGr5cPeYQDVj8l4hGDQqkeUV89kD0PficzeZfxC/MPl0Jp6bS50WqVdZHNiyax
	sjMb1JgDh5FThq335EAESyZ05B3hKRqlnASqx5r0pvsQbxrYnhmwaQxXUC0JNBVF
	pJ35gTSlS7AHI41vQ0Z6uSoI8pOl5/Nf5Cckc20QNk+U5ldmyU/ZHXHq+5ztJW9k
	aThGvhzfYREbMfxs4OFFA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796683106; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:XuXHsnTG61XgdGZ1UEuROzmCre4wHLX5paVGghAfGGAxzEb
	QBjuuIQX9/t7qGJTZ2giiSZVVbIZRhbSIRtnjxgr2ep3e8tZtwIRP8IcjQWoQduq
	Jvof+VHuHN+4XJNhLF48ESgaEbd5+UtVfeRT9FZqoFrF8qZwErxbO6wEpNT8y9RB
	hkZ+kb5iyK8lJt68RkxQtOo3yINx/8R09iz3B1ZRfp5oZ2EChfprqPi+pHbKMct5
	cqF5Epqij0OWGcPq+p9fRzZ8wI/YZb7v8EROg/zgJsnR1K4OknW75MoyYFDWcvqX
	t3qBpVly+dEW3aoLndbGjmjQVluxa7y/WoQIWfA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:1pKg9e7nR1qRj9LSlwLu0eX/58gNueY0wbqSJ+Aw5fI=:RiaJMt44Ev9yjl+CBd+7gN3rSDWedazq+k4pkhhtjMk=;
X-ME-Sender: <xms:YjUXa2T3qPcQXCARWtmfeIXjRAXFRnU_YkyVqLLElO-6DCS1SoVc3w>
    <xme:YjUXazMlN7saV-w-ZQT24oRk1mYPdcNGzfeFSm9P1BAGR3U6MdeD5O_QwxnyU5Yx2
    bHzy2PWO6URV5M098yi6XTrGA_1_k7cY9KnTzvpj9qClS6VuiVrpVc>
X-ME-Received: <xmr:YjUXaxOxaPs8a_WJg8HQyGjUxttzJl41yFBvvJ7IjpHT7Oc8aPz7fKF8Wy-EZYAvmebnpjHtHpTzp6wbN3g-PT2nkLQ7PyKzY8sPlKGNJifxOrS2Ig>
X-ME-Proxy-Cause: dmFkZTGaJJI6JJpFSIYk+7OOwzSfac9f+0l5A6RdrauK59xbeleJE7hGnW1lvmniiy0MK/
    AB8qC0KBY7JObarsSnKC38ULyP0BCaFJKU/YK4azmnB2Dzf3pG7Wh1+35CkekVMK4bTnMr
    lyuYeZIsGty2rubTW2xSc+GXZG2bXZmVcLVw27XDX0kXZYthPfTXVDrJKNe/S9acCtnZGY
    8rRI4hyA0wOnJIgzk7GaX6MRL0HhyLeKyqJQZL8+HrtHSSwN/xhtF22KKfI0y0eybzCxAy
    sw8NaranUaQDf4mHadjSCyiLoJ32fNBGo4dGWVTQHwIHDdUl7DOkyDey2luN9R7bZxDmA3
    QbjL2Qc8klfVe7gmN5TXtvjuRbRjzd/fdBWk4mNToGo+81LkDNj3rJGu3QbWTRXnUYdWeu
    MRUR4YzD6rQubzdo9ESaRC4I/QfIjT8ojAK0+Bl6czHeiN9B8aqOIlp2aV1Y+43P8tnz9T
    YDdHUiRm1XFCbASd8jhhCqi3TzAFikwulHz8sgKPbUTTLTmE+3JjJLZi4Q+/3R/BNBqgXa
    1q1lRZ/eke3EZ9XXT6Gg3z7oOq3VpoNDUxDTSPhxU/27twMc489d4HJ/BJ9ut+9kWxQ4Ev
    Rrq+waTG62411wKGJ1+aakNwixAISrTiNoWGktD6qImgYA6ofr+3a5LrTsNA
X-ME-Proxy: <xmx:YjUXa7v6-Lpf_sZO76_CuS2uCMj65_8LfWWQZEOVCrWBn0dWpR1tAw>
    <xmx:YjUXazU_DAZ5eJod4c0_DsZ9XtymUMipPmQtJEqEhshGqLEPjq5o6Q>
    <xmx:YjUXa7sIbtlkpqziPkAJW75nfxcC6Fl3DHNJUKLwgruTR9KHLyb77Q>
    <xmx:YjUXa3XD6BP7SCRdfS0ifjX-kcD3M_7F_VruLVPLgqFUAfJSWlZZQw>
    <xmx:YjUXay7oZtEnmqUstitr2dRu8XNXWSfeBcNrR99yoCYguzEA-2n56Cxt>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 17:38:25 -0500 (EST)
Message-ID: <dbfadc7d-9d19-42aa-9938-365c95d20a86@bsbernd.com>
Date: Mon, 7 Dec 2026 23:38:24 +0100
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
Cc: fuse-devel@lists.linux.dev
References: <20261207-nowait-fuse-v1-1-93cac973f9d0@kernel.dk>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261207-nowait-fuse-v1-1-93cac973f9d0@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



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

Reviewed-by: Bernd Schubert <bernd@bsbernd.com>
