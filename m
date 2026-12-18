Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797616782;
	b=wzBc9vZlIg5RlwMiZVgdMpNbYWQcD65CfeUehR3/ib28XQSVW+3qF6c04jn7Ke1eGqlm
	 sDvdlx1THbWqYvaHQMbX3O5fQai1XT9fzFb2bUBZaTB1loQTM00T2OlGVhEBjJOB8uxhn
	 1n4eIPtw2QQknduu7uo06XMBBNRucGsKLA5fQSEb/MTQDrgGcBPaSzfU6tHvP6FJufqwH
	 najPlpjmQFekL6nxFenArqSwtcMd8cMl8avuF/7sA/p9R7zdX2pMaNlu8myZVtwDNEj24
	 ecWAI+PkuwtJ/7dqS+Mgy3nz+jFuFv5duJUq5OsfymXEtEjRbFSwiBzVmPnqkRFayGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=KMI2P4pPzM8qKvixSDPtoClNxEKv01Ykpy3JkBswKbs=;
	b=zMcKuFBmtw2KxyRBGgrDkILg9xixgtMUPzT6gTh+qaQlXcaZHt89jawd2lUiXvx+A3sC
	 X8d45Xb4RMHyX3RRMtelqXnPmTHCJD1mtO96LBeUnatg6IdjgdgcZPZ7I58fe0zPGpls9
	 U7WjTSIiiVWdkHzQKXOnnxgJJuU/2/uoSDsigs21eV34EzhKc7+d4AhmBrkCigYfqsMp4
	 ESGmjqibuql7UJ00Tu+phQR8Xak37HCZV9Pyj6ACDEcUZwZNPX5wCqJySBZKOmM+cSU0M
	 qa5cdywOooD4lraIWv3WoLo/wAUNdNCgixTVuEb6cPjACGMCzfUNjZpSn1r2wjIxcWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=YGHulCt9;
	arc=fail smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E36606A332
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 17:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E36606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=YGHulCt9
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b067cc4bdso298156385a.0
        for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 09:59:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616781; cv=none;
        d=google.com; s=arc-20260327;
        b=FvdS32qFEVRn/4w/XcxTcH9M7VkfM0L7WvBLKShHP/EAw6PjCd1zCWv3NABWr+n3GE
         tL8188JpqMJIaKjnyCckVs9dMvdH9ZcbM1yQ+tp6BJtaBNA6qyUzhaY6XeJX169Qxhzl
         dp4ZPNHZecG0U1ZmVlEbSwXesUW7wQJzZbQuGqKJhbSKfxvu7VzlK/yqx1WrXZLC+iq6
         r5gVT5laNkAENrWlON5Xk2FvJCoPtL66ufC9AV28HMydNV2bF2hbtGQkbjLDV0VNCyOT
         c9j09IgXZB4IJYtlHtIGVu4ETS/DfF5Facs25gXU1Q54Thmrs+gPn8dQtQLMwlGKbVoa
         xc6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KMI2P4pPzM8qKvixSDPtoClNxEKv01Ykpy3JkBswKbs=;
        fh=qEXaCcHbm7rQSclTjgZND43crpPJ9obOJty2J5U/1UU=;
        b=Ajo/08LAgvB6/4Sp60pNBcJ6FuAjCm07yQJiipKuLhepTFraYfkTwkCfBsPvmFRoxw
         K7l4N6Hih3GOtZKodMEmqaLS8iRTgAgh0/oUdoUKaPl3SaY5x4ilFIsE/zuvwT0pnb5i
         sO/xBfJ0un84Zx8O1WLHzI8YkSVxMn6o6U77qAjY+agQv/I8ZYsvXXY4BkJTBOOVF8Rr
         3HVeaaJ9ILbb8X1x6CaaiCZ9OcO2MtbrYsM4tTHRpVqRo7Ri0jbg8jb5JnssAig6P6ag
         Ah8RcU+mox+AgUed+Cy5fouqrFyrGHkMrRnxep6tMPE5p/38wOQNT2rlC/L1hdj/tZRA
         mPfg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797616781; x=1798221581; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMI2P4pPzM8qKvixSDPtoClNxEKv01Ykpy3JkBswKbs=;
        b=YGHulCt95UV6w29rpYO4z1LwaYXrsDFvO3GAcDPNcELAoShpcS9FvAggBjLPHi5uCY
         pIzs/doUTB4r5YKU5HpkyMphMlUhGKPLKZnK8HcMZ+fo9ifUjOsKCBX9N4/xT7wGtyVX
         yJYIXnSvXdD/lrHKCUmLTMO52OIJfWwc9WXPU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616781; x=1798221581;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KMI2P4pPzM8qKvixSDPtoClNxEKv01Ykpy3JkBswKbs=;
        b=MPfOj2L5VpieqDxL2ZtLcSz+OkGpkuAv8s7QTEzRe38VvbJJ4eLffccTKWEq/iKXq/
         d7cgkcpD9ZUjglA4vOOIm/ljFzEy7BhT+BxjDzNnI5Nqal5lL2Qo05PcfmHFw63D6AaG
         vRJ1lzEYBzMCe527ioxLWiJvLOMGCAvgky3RguBmQckrMTdwsXRkiH1xJC/t+TIdK9ba
         UILnmOJloZfJ93SODzunw6U8nrdONvJg2AGUVuOxlEVPS7YCAEP7VEKnZ4LpmRMcMqD0
         VNahsTwY8qTQe8qdT8N9qyVFRdeYHaT4HOgaAakRMLH0w8uHwnbpn9Q3PDu9CvYgvkAa
         bAlg==
X-Gm-Message-State: AB4q+uGwbETEjNTOMmjeTM59IACYaVqpKMqcq0LebDKOQPbluyO1S5FS
	+Suk77zJhNE8WWzgqmVMBH+tZxJSy20SAQ9iW7vneO68NIyH9bXiPTwcg2iCJdXqscFZVL5C8L6
	drGjEdK7V4/NM3ALgbDmSiJY8fsAd0aAxrTz06KrH1l9rMPx7W6SSr9U=
X-Gm-Gg: AZFdTZcRI8AF07D3NQe04kmy/br68tfjqD31kui/OFEbjEKv+tokk/L/TFYb/ZbQPS3
	WuIS3hlOxM52vsDvRGq3lP1roSsPmc14mz4hFc1hPJ34JR33G8om3dQXFm3LNLh+pApY8/dr1lb
	sJSXUW4qenabTA6rAxe8tIjkco+18mOXW6h7tpJzaLDjcJXfQK+feW6u+BCZdhWbF5ZIqimxHtI
	OQtcwQArrC5HZAblVm+icXX3xVF6SVcjCVoIoP0Wy0Ch6Wf1OqFfb9oPoRvaEcCJFnu2QDaM3F7
	xi5rTd4AfGsIrKedbCHVvPjnCOCn/5QKUUztNuwpXFDBHzEIwGw6qCvVKmbos8nF/QZej0rMcxa
	N9aA8XVy3BzhbiBoi18JKErPUOWELW7hDJY9LjpfN4eAfsyU0I/YPRHp8XGVcONXsNVJv3H0bYs
	xu/+eZegn0ni7vgI2gR9fLHDmQTrlO9Ft7yQ==
X-Received: by 2002:a05:620a:a194:20b0:94c:919f:7867 with SMTP id
 af79cd13be357-94f0f3281a5mr895877685a.1.1797616780948; Fri, 18 Dec 2026
 09:59:40 -0800 (PST)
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
Date: Fri, 18 Dec 2026 18:59:30 +0100
X-Gm-Features: Aa3M54rFgX3nueUNn8EyOTZn9A2qq_5NkwHzSnJWsveZywgoLcmJIK9P5ejjKF4
Message-ID: <CAJfpeguZbREWgTae6-ALKJ5vY+qC7umH-Mij_fbVidWXP=gWDw@mail.gmail.com>
Subject: [GIT PULL] fuse update for 7.5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: fuse-devel <fuse-devel@lists.linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Please pull from:

git://git.kernel.org/pub/scm/linux/kernel/git/mszeredi/fuse.git
tags/fuse-update-7.5

- Add a combined LOOKUP + OPEN/CREATE operation, which allows
improving performance for network filesystems (Jimmy Zuber)

- Cache "no ioctl's supported by server" (Stanislav Kinsburskii)

- Fix bugs found by Sashiko

- Fix categorization of a fuse source file in MAINTAINERS

There are trivial conflicts against the vfs tree in
tools/testing/selftests/filesystems/fuse/Makefile.

Thanks,
Miklos

---
Jimmy Zuber (4):
      fuse: move fuse_statx_to_attr() up
      fuse: add FUSE_OPEN_ATOMIC
      selftests/fuse: add test for FUSE_OPEN_ATOMIC
      selftests/fuse: answer unhandled requests with -ENOSYS

Luis Henriques (1):
      fuse: fix async readahead check during congestion

Miklos Szeredi (5):
      fuse: report short FUSE_WRITE replies from the writeback path
      selftests/fuse: test short FUSE_WRITE replies on the writeback path
      fuse: torn read of i_size in __fuse_copy_file_range()
      fuse: check for bad inode in fuse_page_mkwrite()
      MAINTAINERS: add fs/fuse/dax.c to VIRTIO FILE SYSTEM

Sang-Heon Jeon (2):
      fuse: defer dentry_tree_work until fuse_dentry_tree_init()
      fuse: do not schedule dentry_tree_work after fuse_dentry_tree_cleanup()

Stanislav Kinsburskii (1):
      fuse: cache unsupported ioctl requests

---
 MAINTAINERS                                        |   1 +
 fs/fuse/dir.c                                      | 344 +++++++-
 fs/fuse/file.c                                     |  32 +-
 fs/fuse/fuse_i.h                                   |   6 +
 fs/fuse/fuse_trace.h                               |   1 +
 fs/fuse/ioctl.c                                    |  12 +-
 include/uapi/linux/fuse.h                          |  75 +-
 .../testing/selftests/filesystems/fuse/.gitignore  |   2 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   4 +
 .../selftests/filesystems/fuse/atomic_open_test.c  | 920 +++++++++++++++++++++
 .../filesystems/fuse/write_extend_eof_test.c       |   2 +-
 .../filesystems/fuse/writeback_short_write_test.c  | 443 ++++++++++
 12 files changed, 1816 insertions(+), 26 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/fuse/atomic_open_test.c
 create mode 100644
tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
