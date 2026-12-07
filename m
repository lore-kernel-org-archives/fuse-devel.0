Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679213;
	b=nO8OhvXI5gMJwIYumMrZKE6puNOprFMBCWjSOnDIVWk2LshWO5qZFae1j6wSPIcwda+j
	 eeOaEjp9jqj8GhrVdacj2fZA5LXjP36LnKe7UDP3GRxa2fY0fsF6G0bhqsx9WCMsIltHG
	 mwPo4qeVCekGx7rx0wAE2ZrFFzp1KqEfbVjSEAM81LENjOVQ1R+55LiOeCg95CBw2sSWH
	 e6pDdOx+PL96HnIM/DzWJUGl1NIrN8lYeIMuYN4DrIa+9foofRp2IP+U6sqjomNLmX8uu
	 4CNWKe0Ghs/rGWkpwQfoct/s4wjXTCeYtVjliEg6f6di/k9b9H9/s/CAOw+SMcuIVxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=UXM+v/6T63snTApFBPjZSvPThoyCLmWfx4Cv7u14dpg=;
	b=eMt5aWuGGEdlaqxOvHy/zZ9t9RvE4sC3UMymq972SebmbU2RrlgROnrGNXcY0usHZSLQ
	 zcrtpCNduj3i3VD5I0MdxEzLlES1k1i/nP198tfZHbFxdmb1ZI974sRO81r2VnFpT5ruj
	 LFPzvru9f2LZq4+m7WaqOtJL9xuPGIpADAIbqJvcpBupJcBVxYfMfActLLIkzJZwcoLY0
	 WmO+6M9W6UG/TlzvBYDHJ+p8eVcOSPAskfpT8sblXbXfxkFvybWtRbKqKhmb1J/ZRtU5A
	 8zQpThT4xD+n47zsvfxPf9j0VCx3K+uc37J1R04nocAFqjBCcfGQJYtkUR2hNjsR4QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MA8vSm4u;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22711606A31C
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 21:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22711606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MA8vSm4u
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so226389c88.0
        for <fuse-devel@lists.linux.dev>; Mon, 07 Dec 2026 13:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679212; x=1797284012; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UXM+v/6T63snTApFBPjZSvPThoyCLmWfx4Cv7u14dpg=;
        b=MA8vSm4uWl/4V1k1+y9nj9iFmvL3mgtVKER2vgrVECmAaf5afv3G5/AGnlOWkdxFMz
         URytENRK5pF3S3TvKptvoCzsgmxxjLkQqZ2VGorka5ZweXsd0JqOU9/2gQgLx0AfJWHL
         MabBBEllcFF2brBUQYYcul0cUIaOPpSenDIOzMUpgLRoYAbRLQl2nymG6jLNrkZkDwkM
         Ae4WBl/BLyLgHbxDMtfkpIFh06JUrDomSgGYuuwbzPq6kssIW51SHKSHC3BYdq+iGjHH
         4cWGjIkljbPKyTA2Y/14/uFU7pZc2t9yhEzmHccpT+M1Ts1P0DWj8kKBhL5soy8edgjq
         ZiNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679212; x=1797284012;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UXM+v/6T63snTApFBPjZSvPThoyCLmWfx4Cv7u14dpg=;
        b=gbYOgrjBHLg6xYcAnQr+25dfCqMqN0V5cQz9T8EVGZfch4vfHxy0qkgqxcxhvq//WT
         zDmx7a7scHhViKNcz7PJkSMXhPl0BOmh/bp0y0xUpbeInz6pIjfKq/goLBOcArzxT/BN
         o3LuM5ag48SKKZMAEhVzj4hKJ1OcXNt7DTSNm9rM6ltu7ofpQfii4jW4ZdlRNzbWjSfD
         Q3qrqMiSSwvJwZRqa/cCwNkj0YXYgEuYqnQ46Yd16F+2T7idZjeYBd+gFkoxRCBbV4Yf
         F7BqqBoAPty7sYOrG6rOPJ/ywGB9U5TCMH/uETvysPHMpOCKcrQjoRzsT9AnbtGFbcJ7
         ql9g==
X-Gm-Message-State: APuU4Z/h428uxrUAmaLTUDdu1Vpbprl0PncytgajZ1qgdLCu7/CxZa9W
	I5pQijlwP8/ysZeJQhAYHsxtQRPOSm3m/3x0mjAPk7DdnBPiOg/qduicQue2hm5Ngvo=
X-Gm-Gg: AZFdTZeTFgNiDmOtNlrPBw4PxAnaZAMpi+d+CNnuL/kkJIhpSRyNiOEoHcqqrJ2EMcm
	q9vEUG4KkDe/geHvZYb6QWqiRNB7+mwLG1JRjiBi9EXRijA8CHPw+IhQobJULq5n64aafV7GloT
	7rd9o4+BWug9fPq3QCCrwnFdSByu1GOnjIqTPyGF2q+1ztQmGBl8xha9O66PNaPbXDOEUvCQ+PU
	6Zi850RWTzHWeKt5X7hJtNrKdmjx0k+Cx/Sba6tkogyo4FYhgviicBxnwyEqCjAWbjphAHmR/96
	4TJxCSig4aWY7rHxFJjE+hz9V0fi4bnIdpSx7+S0+AFCxEWzxW2Xk/zLPM7vBjLrLSOeTICaH0O
	BHA4KdTum2G2Kr0VkSmHx3RSAZ1s8gbbmwJkn7WuuaqFGltJp1PCQW/wSXA6LAlVscYFNNwiOzg
	Zb+OpJ2h+VSGb32H1G7HDzzW8LfZV3CHu7wAzuQpiPRBDnLfKAC9FIyDWyLItFPI12xdugKUoow
	0I8LWPwd4TmuOSU/zhPe+2uPsEpmzb54HPvl6XkdQ+lWWvgmnXgYf/u52523uXZezBIW+SUL7aC
	c3O0JVvlNMlfTlimY2xg2AkZfaBokQk+RI3FxBGaKXGfI8tjs1bMh9DbmHl3eGNz0Wo0LEHEK9k
	w3XdaUlTr8sfeMJyEkVnUtkSjrnD65u9dx8MAzTQIEeMX9a3x
X-Received: by 2002:a05:7022:ea8e:b0:1b5:2746:8cee with SMTP id a92af1059eb24-1b5d7117f52mr10342922c88.18.1796679212205;
        Mon, 07 Dec 2026 13:33:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm34257145c88.11.2026.12.07.13.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:32 -0700
Subject: [PATCH] fuse: honor IOCB_NOWAIT when reading requests
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-nowait-fuse-v1-1-93cac973f9d0@kernel.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3bz88sTMEt200uJUXcMUQ+OUxNQ0w6QkSyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBz6PSybwAAAA==
X-Change-ID: 20261207-nowait-fuse-1d13daef1bb9
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2

Treat IOCB_NOWAIT like O_NONBLOCK when waiting for requests, and set
FMODE_NOWAIT on /dev/fuse and CUSE channel files, so io_uring can read
requests inline.

A nonblocking read of a sync init device that the mount hasn't attached
yet now fails with -EAGAIN rather than waiting for the mount.
fuse_dev_poll() had that same wait, which blocks poll(2) and anything
arming poll on the device. Wait on fuse_dev_waitq instead, which gets
woken when the device is attached.

Writes can still sleep on locks, as they do with O_NONBLOCK.

Cc: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/fuse/cuse.c |  1 +
 fs/fuse/dev.c  | 33 +++++++++++++++++++++++++--------
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/fs/fuse/cuse.c b/fs/fuse/cuse.c
index 2538db153991..95efd6d1fd35 100644
--- a/fs/fuse/cuse.c
+++ b/fs/fuse/cuse.c
@@ -538,6 +538,7 @@ static int cuse_channel_open(struct inode *inode, struct file *file)
 		return rc;
 	}
 	file->private_data = fud;
+	file->f_mode |= FMODE_NOWAIT;
 
 	return 0;
 }
diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729cba..d6619cff3ad4 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1422,7 +1422,7 @@ __releases(fiq->lock)
  * fuse_request_end().  Otherwise add it to the processing list, and set
  * the 'sent' flag.
  */
-static ssize_t fuse_dev_do_read(struct fuse_dev *fud, struct file *file,
+static ssize_t fuse_dev_do_read(struct fuse_dev *fud, bool nonblock,
 				struct fuse_copy_state *cs, size_t nbytes)
 {
 	ssize_t err;
@@ -1459,7 +1459,7 @@ static ssize_t fuse_dev_do_read(struct fuse_dev *fud, struct file *file,
 			break;
 		spin_unlock(&fiq->lock);
 
-		if (file->f_flags & O_NONBLOCK)
+		if (nonblock)
 			return -EAGAIN;
 		err = wait_event_interruptible_exclusive(fiq->waitq,
 				!fiq->connected || request_pending(fiq));
@@ -1565,6 +1565,7 @@ static int fuse_dev_open(struct inode *inode, struct file *file)
 		return -ENOMEM;
 
 	file->private_data = fud;
+	file->f_mode |= FMODE_NOWAIT;
 	return 0;
 }
 
@@ -1590,8 +1591,15 @@ static ssize_t fuse_dev_read(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct fuse_copy_state cs;
 	struct file *file = iocb->ki_filp;
-	struct fuse_dev *fud = fuse_get_dev(file);
+	bool nonblock = file->f_flags & O_NONBLOCK ||
+			iocb->ki_flags & IOCB_NOWAIT;
+	struct fuse_dev *fud;
 
+	/* don't wait for a sync init mount to attach the device either */
+	if (nonblock && !__fuse_get_dev(file))
+		return fuse_file_to_fud(file)->sync_init ? -EAGAIN : -EPERM;
+
+	fud = fuse_get_dev(file);
 	if (IS_ERR(fud))
 		return PTR_ERR(fud);
 
@@ -1600,7 +1608,7 @@ static ssize_t fuse_dev_read(struct kiocb *iocb, struct iov_iter *to)
 
 	fuse_copy_init(&cs, true, to);
 
-	return fuse_dev_do_read(fud, file, &cs, iov_iter_count(to));
+	return fuse_dev_do_read(fud, nonblock, &cs, iov_iter_count(to));
 }
 
 static ssize_t fuse_dev_splice_read(struct file *in, loff_t *ppos,
@@ -1623,7 +1631,7 @@ static ssize_t fuse_dev_splice_read(struct file *in, loff_t *ppos,
 	fuse_copy_init(&cs, true, NULL);
 	cs.pipebufs = bufs;
 	cs.pipe = pipe;
-	ret = fuse_dev_do_read(fud, in, &cs, len);
+	ret = fuse_dev_do_read(fud, in->f_flags & O_NONBLOCK, &cs, len);
 	if (ret < 0)
 		goto out;
 
@@ -1978,10 +1986,19 @@ static __poll_t fuse_dev_poll(struct file *file, poll_table *wait)
 {
 	__poll_t mask = EPOLLOUT | EPOLLWRNORM;
 	struct fuse_iqueue *fiq;
-	struct fuse_dev *fud = fuse_get_dev(file);
+	struct fuse_dev *fud = fuse_file_to_fud(file);
 
-	if (IS_ERR(fud))
-		return EPOLLERR;
+	/*
+	 * Don't block waiting for a sync init mount to attach the device,
+	 * get woken when it does.
+	 */
+	if (!fuse_dev_chan_get(fud)) {
+		if (!fud->sync_init)
+			return EPOLLERR;
+		poll_wait(file, &fuse_dev_waitq, wait);
+		if (!fuse_dev_chan_get(fud))
+			return 0;
+	}
 
 	fiq = &fud->chan->iq;
 	poll_wait(file, &fiq->waitq, wait);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-fuse-1d13daef1bb9

Best regards,
--  
Jens Axboe

