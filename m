Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007131;
	b=gNrf7pFRMCk0zcMRWLZ1+qHAXMt8xPBqxNWrV9Yl7iUe2Zb4EIQ/JPeweDdazTmbJ7NP
	 zODKTv31KdZ5Hiysahcv9rHKDbHyD/03KfwfKIiNoZ7kRgFblmL5PG9snJXjnk4mogaaO
	 KPwKW63NGp6OhYod4GRRfQgOcEBz1F/h6rV2EXjR9p67DLX7Y2Qss1VPtseBu3881kb7S
	 kY2TlxcY6r/gsUJgr45cMtcZMrVGGVE8pagtHw4pd/cC7fWtinzIKB5BbjhyAt6M4qGA0
	 P5mPk7lalQoWphN/xvY9BAs8VX/0MofXQmhaizsTu4ERFdrQMcW+LFxeAuIhv07CR5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=xiDyp5qQcV/3cS3OTk8U1zrrElCYQoNAIRI9q+CXrXI=;
	b=l0k8OqxROIbrKtVgPFbIko5k4SSEdOsbVYqTOVwrFd1RM3Rjt85vHqEZDkTCTvZ/7z4f
	 aLug+5IIbhTm5o2FZdNdriavATdoZpTIka770851uKiN3posLA7Co9/jhicgDW3tbvH2C
	 K3EfoBA5891RLKq/1gVrh52ntsFkkeeBJVdUyzzUztq4vAKSMXaAeTTuFaoBkpMLoLINr
	 nXIyhTSIsMkIeX8cUnhqg8bzGvHlCoIfrOF4A6WYIV3AhBroSHCgRKXAwJMUn2mLOwvTo
	 14tm9JoyLTnhl/2FmY6Q6m8RM4WCcSzq5cAcjZtba5rqcsCLTDvzmhUTf3T3Z9YCUxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=GnLAEGC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F05606A327
	for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 16:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F05606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=GnLAEGC5
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55b8cd4e2abso10127511cf.1
        for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 08:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797007129; cv=none;
        d=google.com; s=arc-20260327;
        b=Y6Al6+qAB0DRtOX8Wvg8erWurR+dB7WGx9Dhp1pIiU5nvvxKXDrHnfjxx2fpnA0sdm
         uGXr7QaxY10WUdJkYoxGnuXSVbdfTuPYKiYoj/pJfe5g9UeydrcXg8U7xlhZt5ZhtPOT
         33pRKOI4N42djh8ClbaHcmLw+tLIJbp9uWuN9kK77pSpQ15ZzR6LcGzNpZ48h2oug9Yq
         8SGz2mvb071efUSr1Q1FhdJ3oh41lts2zusAUrJ9LOQdr1ozq+v3BvGgzymm6s0mF2B2
         HYzd+1k2rrE3kSUkgOs9TGloboPgC5D4bShTccSgiijid9unYgV8sQ79HCFhkr6mT/Aw
         oAJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xiDyp5qQcV/3cS3OTk8U1zrrElCYQoNAIRI9q+CXrXI=;
        fh=qEXaCcHbm7rQSclTjgZND43crpPJ9obOJty2J5U/1UU=;
        b=s9XaN+arKr+lFNbt4yXO1aE18icBTh4Iidm7ykgZbxDjy0eRHFqHlOs2Vcpql12ejK
         rUi/RjET6BSIA5YX1774Dp6KbCjagzkHsz1htH1CDEJSrq8ZYhcdGKPoY1tET0oHga02
         rJTjcxl5+EsqXQzBdjw0jZqPibkEV+U/bHb62MU9MMmGUPp10DdHFly+v/SDRVgp3FCc
         6qaySNzXkeLf9B52EgZdzza2zt3JxwPepyhq8jy1Zz+/VgsK/tg0tsoFzHM1/QuHVc6w
         wJDorLteJiqZLNj/Sy/c03fdt6y2GWEsFQNQ9nPd0eBItxPIeQg2Z3+IQsZm3liTSDJ/
         pqtg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797007129; x=1797611929; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiDyp5qQcV/3cS3OTk8U1zrrElCYQoNAIRI9q+CXrXI=;
        b=GnLAEGC5VmGCx0WiPPIUrMyMLL8BSgOAKAdhWS1VV0Z09kOo7RnhggyanA10xmjMXz
         VafeS5CnQGG/AEenfkSQaXNcrtLPVY0DR4gG1ppKfXX4HyvXq3UwT6EVUy3TF7jv4tOR
         6JyodFJjOstXjK2uVdKZ1/P4smvSTcfgA5wUY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007129; x=1797611929;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xiDyp5qQcV/3cS3OTk8U1zrrElCYQoNAIRI9q+CXrXI=;
        b=i1x50Qt8Ie+gxrRzjFsmOstRdZd7Rg93zHnYK/hUij1qp4SrlKVfU/gbQoJ5vJ9m7J
         u4Eh1GXX+O6FjRhNtTCNHfraBVvcMTMGCV2U6Iu5LZXDYvXEY1V4cm6uawUuBWtsi2P0
         uTU6VyDSH2hMVSsaO11dkjIePhxrG4T519lJe4m5KxBkxdQqdMALBRBLX/bz6oqcomGA
         oh9YB+8okPdQ7+Tiv+MpxK1u0nbZKxRBzg5BMO1XR7VpvMUGaX4R1Ov3/3bh9ngwjs3J
         /w9wYC+kDBXUoLRXRFeHayH5ROEpFMkVGgDz6ZheIlngQRKZdJmJr5Hcox/SxS80gVbd
         hnfw==
X-Gm-Message-State: APuU4Z9I7KGvAwYD0K3Rpu6dSasMJ5WJ386QURhx231+4LynkiSKlb+0
	mSVDQmD6wPjIQq0xz1IRD5+6ShVxEax5lLuKc7lUf9b88maPcTtL8teGgRlvkuA1/WBYc68uyaQ
	ZGjxEER9tmgXUFHmdFQfLYsWusitBvPE6wvw17QYVxA==
X-Gm-Gg: AZFdTZdfoHZ5EEfp57dSMyYCY+h4Hnx1TtqdKASnkrU2oR+ahgJpHDXPmlK5KJPiw5A
	xk8AusRr1j7lD0HTHl4C8giQMlC0Fgz0ZCb1pjwCsmyBpogqNf3En0/aOkQ4HdlBpm/X98t/k0r
	VGowfPyQBCE7wFvAJTI7EdLOjBHI0BrIBFUxaZ0DAIYV3HlMWJNt74hZqfvhTQ4Tug0c+zANV5C
	SkZ3pbdvMVYibjd2x5N7aC8/YW3lMWzVCdr69j34R7pfm/XeqcymBJXhWBPqlbQW5MKr8zOyC4/
	c4/STcgWhwVj8zYKM7oqZ4wHJ0XSsHh/Vs9Fgex8D5W5QOQP5Xdh8/Szn9uVAwlnNXX3oCvvl8g
	j2gAs3/jceA7yFBblAX0aeaN5VPrqQPAxBAWpwSFlWBP91i3oR3C6gEvyixH+yixJQKv2ijc=
X-Received: by 2002:a05:622a:191e:b0:55b:f621:e7cb with SMTP id
 d75a77b69052e-55e991b4966mr57288041cf.21.1797007128719; Fri, 11 Dec 2026
 08:38:48 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 11 Dec 2026 17:38:37 +0100
X-Gm-Features: Aa3M54rE02m9AQ5vpDz0ErEjsJSheX4-TjVPoI5KkCCfCKLcDPsbuevP5IqYOeo
Message-ID: <CAJfpeguQh+SULGR+6UxsTPmr2Q9R7HDjZS59xo8_0=e8mpj-UQ@mail.gmail.com>
Subject: [GIT PULL] fuse fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Please pull from:

git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git
tags/fuse-fixes-7.4-rc7

- Fix fuse and virtiofs bugs reported by Sashiko

- Misc bug fixes

Thanks,
Miklos

---
Amir Goldstein (1):
      fuse: refuse kernel-internal files as passthrough backing files

Christian Brauner (2):
      fuse: make readdir requests big enough for the largest dirent
      selftests/fuse: test listing directories with long names

Li Wang (2):
      virtiofs: fix potential unmount or device removal hang due to
stuck FORGETs
      Documentation: note that fuse request timeouts do not apply to virtiofs

Miklos Szeredi (19):
      fuse: fix fuse_create_open() error path
      fuse: allow O_DIRECT opens of dax inodes
      fuse: don't invalidate page cache of dax inodes on create
      fuse: don't truncate under a shared inode lock in fuse_direct_IO()
      fuse: fix readdir cache size overflow on 32-bit
      fuse: reject FUSE_NOTIFY_STORE on a DAX inode
      virtiofs: fix DAX range leak on unmount
      virtiofs: don't abort DAX removemapping on allocation failure
      virtiofs: retry request submission from the worker on -ENOMEM
      fuse: don't take a lookup count on the root inode
      virtiofs: fix forget leak on submount unmount
      fuse: add FUSE_IS_EXTMAP_DAX() helper
      fuse: don't clear the rhashtable key of a removed backing
      fuse: reject zero backing ID in FUSE_NOTIFY_BACKING_MAP
      fuse: check for zero 64 bit backing ID on open
      fuse: don't allow changing the size of a DAX inode
      fuse: don't allow server side copy into a DAX inode
      fuse: don't allow FOPEN_DIRECT_IO on a DAX inode
      Documentation: fuse: document extent map passthrough

Qihang (1):
      virtiofs: fix lost wakeup on a full virtqueue

bob (1):
      fuse: fix stale @dax kernel-doc for struct fuse_conn::vdax

---
 Documentation/admin-guide/sysctl/fs.rst            |   7 +
 Documentation/filesystems/fuse/fuse-extent-map.rst | 125 +++++++++++++
 Documentation/filesystems/fuse/index.rst           |   1 +
 fs/fuse/backing.c                                  |   4 +-
 fs/fuse/dax.c                                      |  49 +++--
 fs/fuse/dir.c                                      |  37 +++-
 fs/fuse/ext_map.c                                  |   3 +
 fs/fuse/file.c                                     |  51 +++++-
 fs/fuse/fuse_i.h                                   |  14 +-
 fs/fuse/inode.c                                    |  89 ++++++++--
 fs/fuse/iomode.c                                   |  14 ++
 fs/fuse/notify.c                                   |   8 +
 fs/fuse/readdir.c                                  |  34 ++--
 fs/fuse/virtio_fs.c                                |  54 ++++--
 include/uapi/linux/fuse.h                          |   2 +-
 .../testing/selftests/filesystems/fuse/.gitignore  |   1 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   2 +
 .../filesystems/fuse/fuse_readdir_long_name_test.c | 197 +++++++++++++++++++++
 18 files changed, 614 insertions(+), 78 deletions(-)
 create mode 100644 Documentation/filesystems/fuse/fuse-extent-map.rst
 create mode 100644
tools/testing/selftests/filesystems/fuse/fuse_readdir_long_name_test.c
