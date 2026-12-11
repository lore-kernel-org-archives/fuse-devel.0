Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018149;
	b=DwO1qD4qbEf1+OEhfEcA4sKKlqWiJ25Xat7O9h2gnYyhcZh1BWi3JFUKqyM4ImnoQrap
	 yE8nQ9XFfvefmDNqb5sDZGajVXTdyomqvlXPF3Nb8uq6gPI94haEm5kYQV2RHcYZI9aBl
	 5wj7+q7TQeXmlfTBw3VBdTcjh5wSdqQiD90a6O8n+pQTQHWQMp8D04jDAntsD5kU1hpwb
	 9eWQLz1I0fawK3nf7tTHUZmJTvMvCFWo3iopjeDQbGguRfZWtErQNWUWmLdVPpJTS5hm1
	 u5T6Ar5DwvUU7PgF0QVTI23U0KXjKDlvw5m6f0wKi8IRg3wEfeXM1/J0xNgz0Jymxgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
	b=u7AL/a+BjnoigOS6flK0WF4hZOTuTHF4qp/jQW8tsR219vznUS4QKLH+E+5fZUp5w7cA
	 EeBq+DEcLM3C9YdJFmuTc7QoUJTzubsdKmpWc5mzSm3/rAZQOvFrFbvhsA89vXlNYd9IZ
	 9rZeYMcqe6fssbgd2USWrHPLe7jz3Chv7b0VnGEj8iIYYmMg+iXEurEzQjw7H197I7vlb
	 k3Ymr0RzP2aYLO1AJx74zCR4xkjDN79T0aeBRLBFmvkjIP0kkZDEAvBxCONqURa2Ckgh9
	 98L4sXwCnAW8bcSmiienLEfzf+4OKYwXGxCsWzKdysfrVe851u/4TRMXuZEvUFfo7rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7JYB4xV;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB552606A33C
	for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 19:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB552606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7JYB4xV
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso6267505e9.0
        for <fuse-devel@lists.linux.dev>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018147; x=1797622947; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=U7JYB4xVm41Vwj2228Gaxn+VNQZKCSgdYqggOunXGMfgsFm3oK0qv4jw5Pj85n5Nj6
         2ieZPtCBqmMsuMn0x1TJOXEp+nZO2diOElGdMG4jeg4Tmsa4uM9uHp+iU4N6FYkkVoe4
         6YAiOrirp0pJuo90LXzKezzAblQoYMCXkFOzPYIdKpHWfFTSOZBtgZn4f4sNtOk8xa80
         iA6MKMB8lKZzU1Li6ygDJB0vt9IEdg+6Oiy+5z6HtdBT45Y7IXsG2mQLZRWADoAlfFt4
         LGqIxtghxBmVnyPtb4V82MxE+MjLEgDfTqWy4On6VRX4JIGQbFhYqDNWFMz+aBrqtXpt
         FTlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=1wYBgmjo2wZwdExc15/nT9irVwyNFnFsg4CmYn/u176fMlAD9uoRY72wfV0Qp9PVQC
         qVTVnLYpoNKnxrq/n4dTSsrkT99vgn879hCSsexXVM/xNZ7g1zmFdpLKfTdggrGnmnhB
         Trr8ZkX0OxvQfYL4jnSLgT6VSzgdp+iCdCVsNb0YF8mXBdvQ7y7t5mRNeY4nqoxWxL+o
         HenpeYOLymBltfaKktxs3L7cq8ay/0mpOKjdXFs6ZcxVY4kMOqX5TKGNhYNwu7iOYKU0
         igS8uvZdhRPBC6aMnnQG6KEw7H72jnG9FIBXBcu1wuxVIBNUXeO8aBcPjHHqRNzTIPbP
         C7KA==
X-Gm-Message-State: APuU4Z+WsJ7DKNK0rEkLNzziHSjWQFOPBYGjZnghDYkQLl60FQobgAqf
	SczFeZR2wpZdBqPzPJB88S8V311bImgF6vaRiUCrZerU89JbdSVEQOttCgZ5HN5s5MRt3iRG
X-Gm-Gg: AZFdTZcrpkqhe6sYwgFpqRhvGcsE1Tm33TXoOlXeeISG/6R3nNOvaywpsHxAF7x1iHZ
	NIqTGjnd0yyu3eFx8u3EFmyUy8+lPjd/8OY9irIhxNEjOyxs4Xtj+ZFc/dWmhsCwsDzlHXaOaeL
	aFxIhGaYFD8EM5AYRbRR00VvM5Pfj5G4H9NVwePUEiHOAZQYlBot9K1YDjG/DKDsk9N7fw9l+pJ
	XJKI/CZfWMR3N80ze9aTIkmD8k3DA47kcpIqY+RKfpiX58EC/q/9S00FeD/vl4uSSfhiAW6AwqP
	04EuHA3Vv2QRO0wlJZZTvK2Mwxv9823sq5Aj3i3UziVkIE7ab7PN0VK6IpposB+LjOF6XPVywO7
	FCuODzLhjUWKMvUtY3bsNz/QTqVfnGG9xPYrsiX+GOLWOa1zm4QUwh226b4r6KfAyI4pqgAWyY7
	BUBGXpwHtKVpjvl5tx90zJvFdv04evqhtmOkqFLFIMoGkrXx5O58Krp/O5Id9Ab8Qi/tap9PyZ6
	5ViZXZyJ1PM70hckCmtHwnGzwWVEV+FsxAegl7aoJN7Z7CyBBl0cb4RzFUP7SaRRDjc84571w/b
	aEbJqnm3zSKOPaBqHXptZ0eNZg2ScUaadLX4VVqQfBnu434ca6VMkgKG14i4nfVEph7/cDlnRfi
	oWHytXptOLWTDPFSUd3BPmcvOVrKQdd6Ntkahf9sdk/r4ROfrmvnkZoomi8/+IxAjUtWzVEFRPp
	AafNqh/W1myvCBu80xYtEAPZ8MJau+H3DVEFZFsLaMnqR0qcMM71dRK43rbJwHXcY+pg==
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr6880395e9.17.1797018147256;
        Fri, 11 Dec 2026 11:42:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:26 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:09 +0100
Subject: [RFC PATCH 3/3] Documentation: virtiofs: describe the connection
 inode watermark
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
Message-Id: <20261211-inode-budget-send-v1-3-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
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

Document the two device attributes, the budget range, and how the
first mount selects a value. Explain how subsequent mounts share the
connection and how the live setting interacts with objects in use.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 Documentation/ABI/testing/sysfs-fs-virtiofs | 22 ++++++++++++++++++++++
 Documentation/filesystems/virtiofs.rst      | 27 +++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-fs-virtiofs b/Documentation/ABI/testing/sysfs-fs-virtiofs
index 4839dbce997e..fbe51a2ed3bf 100644
--- a/Documentation/ABI/testing/sysfs-fs-virtiofs
+++ b/Documentation/ABI/testing/sysfs-fs-virtiofs
@@ -9,3 +9,25 @@ Date:		Feb 2024
 Contact:	virtio-fs@lists.linux.dev
 Description:
 		Symlink to the virtio device that exports this filesystem.
+
+What:		/sys/fs/virtiofs/<n>/inodes
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RO] Number of live guest inode objects on the mounted
+		connection. Reads as 0 when the device is unmounted.
+
+What:		/sys/fs/virtiofs/<n>/inode_budget
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RW] Soft reclaim watermark for the mounted connection, in
+		guest inode objects. The range is 0 through 4294967295. Zero
+		disables budget-triggered reclaim and is the default.
+
+		The first mount takes its inode_budget= option or the value of
+		the inode_budget module parameter. A write updates the shared
+		connection and queues reclaim if its inode count exceeds the
+		new nonzero value. Inodes in use can keep the count above the
+		watermark. Reads return 0 and writes fail with ENODEV when
+		the device is unmounted. See Documentation/filesystems/virtiofs.rst.
diff --git a/Documentation/filesystems/virtiofs.rst b/Documentation/filesystems/virtiofs.rst
index fd4d2484e949..e0bb752d327b 100644
--- a/Documentation/filesystems/virtiofs.rst
+++ b/Documentation/filesystems/virtiofs.rst
@@ -53,6 +53,33 @@ are ignored. The atime behavior for virtiofs is the same as the
 underlying filesystem of the directory that has been exported
 on the host.
 
+Inode budget
+~~~~~~~~~~~~
+
+A virtiofs server can retain host resources while the guest caches inodes.
+The guest can start reclaim even when guest memory is plentiful by choosing
+an inode watermark for the connection.
+
+The first mount can set the watermark with the ``inode_budget=<n>`` option.
+Otherwise it takes the current value of the ``inode_budget`` module parameter.
+Both accept unsigned 32-bit values. The default of zero disables this
+reclaim policy. For example::
+
+  mount -t virtiofs -o inode_budget=20000 myfs /mnt
+
+Allocation above a nonzero watermark schedules asynchronous reclaim of
+unused cache objects. A pass aims for one eighth below the watermark and
+backs off when the count stays high. Inodes in use remain live. A later
+lookup of a reclaimed inode can require another request to the server.
+
+Mounts that share a connection share this policy. A subsequent mount can
+omit the option or specify the connection's current value. An explicit
+conflicting value is rejected on a repeated mount or remount. To change
+the mounted connection, write
+the new value to ``/sys/fs/virtiofs/<n>/inode_budget``. The adjacent
+``inodes`` file reports the guest inode count with the policy enabled or
+disabled. The device's own resource use can be measured on the host.
+
 Internals
 =========
 Since the virtio-fs device uses the FUSE protocol for file system requests, the

-- 
2.48.1

