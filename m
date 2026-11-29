Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929113;
	b=LTxm9Af/fLmGsDpyBMGtAD2p9gtrjDP8qh2SbytsFHErjuE7lJFKmbisVm89mATJCLFd
	 EDzgLlWkEm+sg9VjyU8OGDxWPjFtaZQbKRAjbYu8m1eLMZROVxE4qszeROIVMVv0QTgNw
	 C8XP5nWolEryzu0l/7EKBpdQ5O8OnfIA9t6GPPCfY/78E8OQHK58W0t6bSkovZYpRvdHo
	 0X4aUruKtucR6JYiuPePSKP3PfpkAjp3oIaLMZlijaCYqPn8H3haMzFNZA1+xoWuCNJqH
	 SmWNSkIjJnDu5wGVQY1FSPsCalfJuvg5HPhSiFmWA/NYk6HByyjjoxh6FujxwU+5X/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
	b=VAq1WFVQKj6BL3XcnfZ6q9+MgzepBqX/s5UaypNdfIksilI+fvNNlxgPRtHnliZ9cESG
	 rc+0a01DcQvjCORamyy4pfc3eh+ZhYgP9VXnf/uS+uZOQ0FItgctKqAnO4Zof4rJXoIkp
	 RiMJmKLsFUCn/NHOMrcIpR9diFxHL/3ROiEqzf6TsnRd1+pdOFVqqRcVr2tsmKIaYL7ce
	 Q9v+Ibku0IVQRQ1twKkQCdpcc35YBBD89TqiQmVEaB32cAw7o02v9sS+sYJWxZj1FVzI3
	 ly+zHF0Q/9Vdksk8t98LReOwx1CZQPVtiLCiukPgA6nnbn/SAvH3j9s2VcS9XefDVeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLdlTwFn;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26024606A31C
	for <fuse-devel@lists.linux.dev>; Sun, 29 Nov 2026 05:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26024606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLdlTwFn
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03eeda984so51007545ad.2
        for <fuse-devel@lists.linux.dev>; Sat, 28 Nov 2026 21:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929112; x=1796533912; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
        b=QLdlTwFnUxN5RM62CtIFBfcPtHgjcnq6e2J1yjO9VKXc7AkeWfGptiKvG7tFzvIzpZ
         f/1o1k+s+1yvYt7+xc694AFO0Wf7+epUohTtJsLCcMdnybaNvw5YvVPWRHjTa84C02wf
         BXd9yfaE+xc7Mn9GyK0uWbmTKoETwqD9L0XKbyqjJCVZDmHPzeK/vp12lTjVEaNy7yvY
         llq/yTYSBV+yaL64K/8IyVUiond9SnYaBC0IvzyhVVlx0WWFk54DKZDBmqjJQBJVGoEQ
         ouqCONUq/SAsMQzvHduowbVzpeGaS6awadUzEw4O2WPKqvJ0n7Tn9alCLdhCYbkEs2Jd
         4IkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929112; x=1796533912;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
        b=BKxpmCQaV0ytTcmNbNlvVvmafrd5Ya3Q6Z7/494M3NVL2pGukX0lPqfXXA78ic8+0a
         foKZ9oLlYq8ucYV5y7ApomMEqANaO+dOhtfS2nVZrEzsgKaXiiJuTBQMVpGI8HGgxUCT
         7U2KnTEhtraAOFiSHCcI6jpMyPl/XdY/ycwWUQc0jzi/6OZW8/4emoJSw2Dp5EODmUry
         D4mnhLeCSwlTKofZqCZd7xdahSi1TrfmlHsVWLN0yUMkZ6NuLa6BzB1aiOI96pvjvid0
         6W7puZGl99lDImh+BQiV4y7RZpINyks9n40Z4EVloWwaoV8YD7LM1yHAVYTNLzg0IxZ6
         p9jQ==
X-Forwarded-Encrypted: i=1; AL+hErH///96PzEJjWpHcaVWVQXtUV7uVCX75UI2/JX+T0kVCpEebSshcj8llYlD6s+Ee+37c8eNTIHlpPml@lists.linux.dev
X-Gm-Message-State: APuU4Z8QvF0gu719zL4YfdcP/HheAyMzmcVkULISU28OyWF5az2c4Z0J
	VGVFArInk5Fe+eDshfE3Qhc/KhIdSP9UAY0XxV7m886Qt9krcQCruA0e
X-Gm-Gg: AZFdTZd2Q5ldrb7K1SVqyZxEoGFwQ9J3UfDLmiVcXtujGJWKGWZnABpdm4Nua+ko+u6
	WmWs2bSxAOZpqEU3w9ttfjP/ryFFzqG7q+GcrAq/+NbmZieWUta+vDxhJ9nCowTQPIs1j6540ej
	eoFCEhoFmXK6lGk1Gvh4E6E8smHm7ZDaLLqdtAlB2M1ozCvQ9MEiopWquDWCIuX6oqv+O9jedZ/
	AwQY/HRZO1nXR7/IVKhmSqQ1uiBg7pXlbs9abkSJSoK9DVufFyifctZxWobmLbx/NhRxNWsLkCJ
	6OKOFYVxF3cu5Z7b2Byp5ADx64s1NmQkGsoAZ73Oo71T4GQktdDvFU9IU3+tP+Jj57ZUPsO+z9N
	yzdcqvn31OrRp2ZIsQed/BXPqtMusuJmfpE1o7in8u22crAzWGatAVkGBe/ljrHxjRnArKvbXoi
	KRFy588cpDKh9ISe3uRBwzmkIc6igy2/vOxKwwAqL15HCTIwdwposgozrXGGD2SYHvXJW1LrVG9
	QNBk3BGagBqDFxuwiOiwqeRd2yxFBhE8alQDFyuhFyDTcGi9vzeBLM5iXw+jSeROAdSt0pZ3AUr
	3kXQKgDDLkCZpVGY7eUGKAdCUhdPo/X8zjsuGOPvyRMwOSSKibcf0rpFhtcb8dV9yMyqfJ+40gH
	A0XNndg==
X-Received: by 2002:a17:90b:5407:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b41c8fe453mr31375337a91.29.1795929112439;
        Sat, 28 Nov 2026 21:11:52 -0800 (PST)
Received: from [21.0.7.175] ([47.57.232.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm48993705a91.12.2026.11.28.21.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:11:52 -0800 (PST)
From: Vaskar Kafle <vaskkaphle@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Guenter Roeck <linux@roeck-us.net>,
 fuse-devel@lists.linux.dev, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] docs: fix spelling mistakes
Date: Sun, 29 Nov 2026 05:11:48 -0000
Message-ID: <179592910887.2222.8084251064997207106@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

Fix three spelling mistakes found while reading the documentation:
two in Documentation/filesystems/fuse/fuse-caches.rst and one in
Documentation/hwmon/dell-smm-hwmon.rst.

Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>
---
 Documentation/filesystems/fuse/fuse-caches.rst | 4 ++--
 Documentation/hwmon/dell-smm-hwmon.rst         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/fuse/fuse-caches.rst b/Documentation/f=
ilesystems/fuse/fuse-caches.rst
index 0778dd3d..de1a452f 100644
--- a/Documentation/filesystems/fuse/fuse-caches.rst
+++ b/Documentation/filesystems/fuse/fuse-caches.rst
@@ -156,8 +156,8 @@ in several occasions:
=20
 - When a new file system object is created (e.g. ``FUSE_CREATE``,
   ``FUSE_MKDIR``, etc).
-- When a lookup is sucessfully performed.
-- When a dentry is sucessfully revalidated (``->d_revalidate()``).
+- When a lookup is successfully performed.
+- When a dentry is successfully revalidated (``->d_revalidate()``).
=20
 A dentry expiry time can be set to 0, indicating that it is stale. This means
 that a ``FUSE_LOOKUP`` will be sent to user-space then next time it needs to=
 be
diff --git a/Documentation/hwmon/dell-smm-hwmon.rst b/Documentation/hwmon/del=
l-smm-hwmon.rst
index 3e4e2d91..243ecd2d 100644
--- a/Documentation/hwmon/dell-smm-hwmon.rst
+++ b/Documentation/hwmon/dell-smm-hwmon.rst
@@ -180,7 +180,7 @@ models/BIOSes.
 For performance reasons the ``/proc/i8k`` doesn't report by default
 the AC status since this SMM call takes a long time to execute and is
 not really needed.  If you want to see the ac status in ``/proc/i8k``
-you must explictitly enable this option by passing the
+you must explicitly enable this option by passing the
 ``power_status=3D1`` parameter to insmod. If AC status is not
 available -1 is printed instead.
=20
--=20
2.47.3

