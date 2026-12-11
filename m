Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018143;
	b=PIWkgwov8MiQXkchQiTAblK4Pu21MKp3tH03IhHtswhdcBriWN9AY6ww1egwO4IEHrsV
	 rG67mTpfRFxrzOd/2PxfKyM0sAPpYAT7uQ1hzZiv9sQ8GQQsoef205DrAQ4gghVmrFBhH
	 SAS1lVCTPayPVpk746/gqbOACU2MYQciSGvRXwiRiNCRy2zZNAHbqA2DAFEyrCwuzjE1Y
	 2EpFErv/Pq3SxwQ9k7cEIQXafAwVn77Ahs+Py3ewIHSZHdaeGxIsg20lY/kCBuAqUvfZT
	 Iwd+QfRCoEVKWi1fMl4hSLB626CAW5m1T7ZRTPCH5iA/XB8h+Sy1umNPEOia7AcXD6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
	b=Lo5qqZdmxDPM5JK5Pdrb80odzoTAELjzXTLE9JptPyBueS4EuJDYJTsOACvJ33/NNkfy
	 70rQq2xR4DDuHMjXJ+iu6ADYHYPvqxnoHaHgVfdwgZNi4JuMea3bo0KO+X/xmXwf51B14
	 /I1MYRj5INC+Ri6I1lsLnNrNFoe4o5q/kCm5DEjW4gtfiDnnXXgHKLe7kFyR85wWjqRyf
	 HsF0oxP3H1Vfua7Xd1te2ng7N7XKPhF6CTdM/v3yC1ktq+NqFeFvfeNI2R9xgdqgz5t+3
	 rgikzY/7mR/eJ7BdpTci2wE4QyrYT1TjgX9bdVMJfcKnQ4dYpMpNkrxvtenlS2MMHEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPjxxyYs;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93AF606A325
	for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 19:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPjxxyYs
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492690dd5daso927050f8f.1
        for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 11:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018141; x=1797622941; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
        b=rPjxxyYs1adrgtdhqTy3Gh+wuE2Eh0GDgqlVsBDOA9teHVpcuSE8k4Bn5quvXJcxbl
         pHRdCai2msE/2/K3SyTmNKH7lu845f7gVupAYhIiKq547zQ2FB6oz3qIBrLXnAkmXOTa
         7HlnO66MApJh2JTkch7n1YtAEf8+L7V0M7t6Rsc6QiZ6uyYf0lqw8zb1mnfzxIE4U7Ps
         3ebKaXwN9Go/5ZCiYzSr4++WRmvUH/+UkL7iF/gdnQj/qFjVlXq/qKLGb3bzKtSvQVIP
         Lb5odXy4zcJO9jkxUhQwyXM61zaCs1mq+hyk5QGcU7b2g2y98BQRBuDLyC+mK9kBhhvJ
         JVvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018141; x=1797622941;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
        b=KzdrtSHeUlTJdpsERbWA0jpdPQr4Tgaw2CaSSeJ4yd+XViVUj3CxQZpd3rlK7fhFPj
         GAzWpmhxAe9OLI528H/UId+0NbYb79FWX+zxcqdcOFK6IC9qrOKwoBKroX/b2h1Z8pmH
         3xyP3t4xMsrm5KiFlw5uKor/V+VHdaWa0bQp+qUdjjj/XQZfA3F/8BONVHuuQuGOjZEO
         EhR6xinBP4t08v77RdfLsYKjkDOfnKVj/6dL0+UhKwzXjnguLdIfvkqH/sMWw9mz7knr
         XxTHiVOvdgMgm5f0rQzcn0fmpTWN3YnpUDSx3kZ47wcTQcUsOmntGJjf/RXgGo7f2xzL
         7Ozg==
X-Gm-Message-State: AB4q+uHs+E/cAWRXLu6GGzvoJwrPLXZMH4GqJ82OfVoo0hjFUhTAUiM7
	+RiOwuuviWiHEbr2cuPdoIlRlce4pcuUBilG5R8m0AAaYYXo6duOgWKlehIOVyXUeBxq4hku
X-Gm-Gg: AZFdTZd11JYHAsqT6UqUiVYO7GZfloZ/socB2T8Saj4uaLVJrlC5JbiTaZ1FrI2WYav
	OEvkRMxaRQqZt3KiDmo3KBtxQdZrtEboiYBjXeiVM5dBehS7AEuA83kk5L7MStIdSPUolP9AMC3
	rjAceBRxs/2RIsabmqdYkYM/Qt/Kpikv/oyyazETTzPGwrN2a9g6qbiphGV7CUOlP2r9SELC5Fn
	/esDP/ovB71V529JmbHhc4IaPSp9k2lwzC5E/V8bb+jbMOTWqOZ+9Ym5Mxh9uMnZZrohV7s3DUq
	QTWQ5PAvQEloTAOP31LZcyIXyA0mRL9nb+5Dwk+h9K1AglQZX2xgOrIYTFL6jc3vBfis4BkzaVV
	XsC9TUw2rcJLfPQ4xCaZvsdphaejN7gW5QwNomZEcH5TGlpbKPx8OnkWyqfkDvHvPPBTuZBE+C9
	VwseRmA85H5ocBpzGYtFtlkfIg30hkP9UxjMcI/z0BxSWyuQn08pL2v+6m/ceDmHJIJUU8pg5TR
	NlGsd2gk0NjTfO4osDr+6ESQYxk2yu/8zhPLn1+5NdUuD96Qjl+X30+KlBfiWQx/5aciQb/CpuQ
	IHGW9/MLFFqyjuw/+/IMOMK+YyWe6YsSZnIKtIYk0rQyLYWaea247474/AQNkKuyu3isLR1YCrZ
	/17eGLar59ufqWNSy0BPKuY8d0uQAfAbEylPzvqfLBcdQDHvjMyv2pKjIcuywfYr02e0F/tQFCd
	6LAecV/wtfLjbufhnXgxRPJOQ48JXKHVXJhEB3mk2bG76eqlYXvRtfwTMJBYMzKswmWA==
X-Received: by 2002:a05:6000:2c0c:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e33ed50aa8mr6575862f8f.30.1797018141021;
        Fri, 11 Dec 2026 11:42:21 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:20 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Subject: [RFC PATCH 0/3] fuse, virtiofs: reclaim unused inodes at a
 connection watermark
Date: Fri, 11 Dec 2026 20:40:06 +0100
Message-Id: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3cy8/JRU3aTSlPTUEt3i1LwUXQsjMxPztFTTJFPLZCWgvoKi1LT
 MCrCZ0UpBbs4gsQDHEGcPpViIbHFpUlZqcgnIWKXaWgBDknuwgwAAAA==
X-Change-ID: 20261211-inode-budget-send-82647fe5b59c
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>, 
 virtio-fs@lists.linux.dev
X-Mailer: b4 0.16.0

Hi,

A virtiofs backend can hold a host file open for each node ID until the
guest drops its lookup references with FUSE_FORGET. These files hold
vnode references on macOS. In the Virtualization framework setups that
motivated this work, the VM retained descriptors after guest activity
ended and applications outside the VM reported ENFILE. The guest can
still have plenty of memory.

A host-side fix could release those resources earlier. Apple supplies
the affected backend as part of its Virtualization framework. FUSE
supports FUSE_NOTIFY_PRUNE. The v7.4-rc6 virtiofs guest driver provides
request queues and a high-priority queue, with no receive queue for
that notification. A guest-set watermark can initiate ordinary eviction
on this transport.

FUSE counts live guest inode objects. Above a nonzero watermark it asks
VFS to scan unused cache entries, aiming for an eighth below the
watermark. It backs off when the count stays high. Objects in use can
keep the count above the target. Zero disables budget-driven reclaim.
A later lookup of a reclaimed inode can cost another server request.

VFS keeps the memory-cgroup walk and checks the remaining demand between
nodes and cgroups. Each request is limited to the usual superblock scan
batch. The helper is exported to fuse only. Virtiofs exposes two device
attributes, inodes and inode_budget. A device-local mutex protects the
mounted connection while a sysfs callback uses it.

In software-emulated guests with memory cgroups and lock dependency
checking enabled, arm64 booted with built-in FUSE and virtiofs. Both
arm64 and 32-bit Arm also loaded fuse.ko and virtiofs.ko.
With virtiofsd 1.10.0, reading a 16-file fixture left 17 live guest
inodes. One policy write setting the watermark to 8 brought the count
to 6 in all three guests.
Files remained readable. A held submount retained the same connection
setting after the original mount detached. Final unmount withdrew it.

All measurements are from one MacBook Pro (MacBookPro18,2, Apple M1
Max, 64 GB). The KVM and macOS guests ran v7.4-rc6 with this series.
The emulated guests ran the same three patches on v7.4-rc1.

  KVM       Fedora Asahi Remix 45 host, kernel 7.3.4, 16K pages.
            arm64 guest, 4 vCPUs on the performance cores, 2 GB.
  macOS     macOS 27.2.1 (26B131) host. arm64 guest on the
            Virtualization framework (Lima, vmType vz), 6 vCPUs, 8 GB.
  Emulated  QEMU 8.2.2 TCG in an Ubuntu 24.04 arm64 VM on the same
            machine, virtiofsd 1.10.0. arm64 guests with -cpu max and
            a 32-bit Arm guest with -cpu cortex-a15.

On this tree, a 20,000-lookup workload gave the following increases in
open descriptors above each run's baseline.

  Host measurement                              Off  Watermark 4,096
  Asahi KVM, virtiofsd 1.15.0, sampled peak  20,032            3,895
  macOS, VM process, after the walk          20,101            3,925

With 5,000 files held open on KVM and a watermark of 1,000, the guest
counted 5,005 inodes after the walk and 1,002 at the first sample after
release. In one run per setting, the first walk took 21 and 16 guest
system ticks with the watermark and 4 and 14 with the policy off.

Open questions

- Is the scoped VFS reclaim helper an appropriate interface for FUSE?
- Under software emulation an idle guest stayed above its watermark for
  30 seconds. A further pass reclaimed entries in a traced run. Should
  the worker recheck when inodes become unused after backoff?
- Should inode accounting be limited to transports that expose a budget?
- Are a connection-wide setting and a live guest inode count the right ABI?

The host observations are discussed in Apple Feedback FB25936171 and
the linked reports.

https://developer.apple.com/forums/thread/741572
https://github.com/docker/desktop-feedback/issues/218

Claude opus 5.5 & fable 5.2 assisted with the original implementation
and measurement tools.
Codex astra 6.2 assisted with the revision, code review, builds and
guest checks.
I've reviewed to the best of my ability.

---
Lachlan MacKenzie (3):
      fuse: reclaim unused inodes above a connection watermark
      virtiofs: expose an inode budget for the mounted connection
      Documentation: virtiofs: describe the connection inode watermark

 Documentation/ABI/testing/sysfs-fs-virtiofs |  22 +++++
 Documentation/filesystems/virtiofs.rst      |  27 ++++++
 fs/fuse/fuse_i.h                            |  24 ++++++
 fs/fuse/inode.c                             | 126 ++++++++++++++++++++++++++++
 fs/fuse/virtio_fs.c                         | 100 +++++++++++++++++++++-
 fs/super.c                                  |  68 +++++++++++++--
 include/linux/fs.h                          |   2 +
 7 files changed, 362 insertions(+), 7 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-inode-budget-send-82647fe5b59c

Best regards,
--  
Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>

