Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797135253;
	b=Jqr15q+ofgT48sKDingF7v4ktoaM3LVTCjOaHD3rWcve1lk7A8pg6xI4PdJwM8UvMygB
	 4QI1FPMmyrZ5JayYbr2GeD/RmgHAVAj7HpxfbIem6DzIYK/b7PfZpwwfWM7KJl1KStGiT
	 MTqRWqjj8I0es7ml/hCZeBUzXGB0tfLXFTUSEFE3UhXESWniyC3brOfTj4H7CegRcVfir
	 1szrJCH+qs9Z49AiROysUS6cDu0Dik3aFxDqqo8Gixx1n3hD0J61WRGNiD+0mUbEKbI9s
	 fp00kGGraVhk4sdJnQm2VeoN7XSZhIQV+hbKdG5Au3zx0RSvkaDWaGDoS3i4mJxmHDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135253;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4iUKdfVpMMbKc8C6Fa4QLu0MmQ+Ltq63IZVvmLBJjuQ=;
	b=IOynpnLiU7ZhRj5+8bWvjID/+ctyL8UAO8x5JalHEsBQQ00anhObQRNwOkQh1krqcdXN
	 RHlQcWzafQ1PGkGXQWpAueCz2/h+KcoKC6YS8/50o9rrVdA7h846y+MUBF5hGVXCT+Tbr
	 yAFNpGzewdy1o0M3GZiz+4HTra8BlvYgkyB9WmEmovyLhU6H4p1SJzhWbDMeA/BC16p+f
	 85qkBTxgeyZs7MV85ijMrDXpsuaDSU1vHYFPk4yycfAWT/LXY/CiHeJmdnhGdKRSrFSuL
	 j1+2Q8vsTbhBD+tOPgFgTOVvUjrFq92e0PTkICJEU8C3F/FOhKJZuWcl7wdRWU/3i6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3LxI8v+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0858C606A31D
	for <fuse-devel@lists.linux.dev>; Sun, 13 Dec 2026 04:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3LxI8v+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797135252;
	b=uQuN0IwBPXNjQ7nwlAuQYjxIXM5toY5R1nNKSgIsTs/1pXm3Qt0ExXDz2GGQmaFxf08a
	 FxfKJ1Y0naYRd0iX/mOggRKbrgKAMBFJX5VzKfW7org4YsaELcINZKgdjIW+TUMpRLsWg
	 0kQ8x/BcEJv63mVVLKYFXkuhW1AJWubYXDcgCbOyMWaVIQh5lQBCCEAcg2Exngyhiv6OY
	 Syg1yQ6exomWivI1OY8GWbgKPn2beH4x7ek3hVTFE5f8OYogKW+Y5Sl4yL25zBuNWiDxO
	 tWeIHVKF5rOJvVHeVEI/zsfhA2QlY7WpG48pgn8g1t/EKKe/rxag9NtXhRQreZTVRPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797135252;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4iUKdfVpMMbKc8C6Fa4QLu0MmQ+Ltq63IZVvmLBJjuQ=;
	b=LVyXTa2QGVW6iKklMiCTqOEHxD+d0DSfTkMwuRRdlv+s1WKqORot3I6rxU90jFwlvJ3E
	 II2PDh8RSMMAlIrRR62TPZmg6+1K42IoT/w9EvqCMAhoOR5SIdKn4VvtRg9R2YaqB4PlD
	 L6c1lWu8+MrFjsUJi0ET413OksN8nzPMB4MRbnWBBI7BQ+8jHlekKrIzrZ475AWpbrvox
	 R62tW+GO22c0poosMk6+fRXO1HdTDkRaRuNiQc78STvycYWJS1b4evJT1up5ZtoxZrHiE
	 uJcrJRJYkMaWPF2IVlOFVjC/pur7a/0is+FM5FJycDQ3pMgyPY6flqh17w6ltbOH1gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B99C1F00936;
	Sun, 13 Dec 2026 04:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135252;
	bh=4iUKdfVpMMbKc8C6Fa4QLu0MmQ+Ltq63IZVvmLBJjuQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D3LxI8v+9jTP+5tR/XNr3Sj54rFi16v4MtbkpAEaizO/i0b48hMsNvHf/A1rfvfUX
	 oep7DjDhlHiahXTtFAhworXbhqz7yBkHVzNlPkOLe59DiLkxOr5oxBsBxtU8U4xOU1
	 cwUHeDh7gJhin1wCPrPqjcBTZ+tXV7KTKZll385i8QrQhL8nnhP5I8DlejnFhtnPEr
	 9YYDNlVSCr4cM0luieON8X7jmW6t23DqmjDjEAzVLDD0AvRzZR5q12FpfklngRe4Ek
	 FBm2wbBGGPpFvRsr2r3N/7/4tG9UnGKkDgBrBJ8K//fNbBHIRylM9WS1Mxfcyq2T19
	 nx9/JD9CDJI4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5ED8D531E7;
	Sun, 13 Dec 2026 04:14:11 +0000 (UTC)
From: Ambrose Feinstein via B4 Relay <devnull+ambrose.feinstein.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 20:13:55 -0800
Subject: [PATCH] fuse: flush cached times without the caller's credentials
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
Message-Id: <20261212-fuse-flush-times-nocreds-v1-1-c9f9a6a05efb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ6CQAxA0auQrm1CK4HEqxgXOrRQgoOZMsaEc
 HdGXb7F/xu4JBOHS7VBkre5LbGAThWE8R4HQeuLgWtuiYlRswvqnH3E1Z7iGJeQpHfsqOm01TM
 pE5T8lUTt81tfb397fkwS1u8P9v0Azf4zZHwAAAA=
X-Change-ID: 20261212-fuse-flush-times-nocreds-7147f6f31f21
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, 
 Ambrose Feinstein <ambrose.feinstein@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797135251; l=2902;
 i=ambrose.feinstein@gmail.com; s=linux; h=from:subject:message-id;
 bh=tK0EtVUY19qNKw0BQnKkrmR6WRaFhvIQIoLB+qR28Ts=;
 b=K9A/RcgBQcAXYmzCPn+Z4pR+JeEWH975ygiOT/hFdKF8xtGmWBcWkDzW/Rjq/skSGw4bbkh71
 UWzsAyno3T4DrAwl/OlCETCV0U8VIVb9X4vZrnpqNov7OSjDkK4BBv0
X-Developer-Key: i=ambrose.feinstein@gmail.com; a=ed25519;
 pk=cGW5iyUo80W7KwA4nTE6cdQVUh8Kyevyix21D+Puk8o=
X-Endpoint-Received: by B4 Relay for ambrose.feinstein@gmail.com/linux with
 auth_id=1859
X-Original-From: Ambrose Feinstein <ambrose.feinstein@gmail.com>
Reply-To: ambrose.feinstein@gmail.com
Content-Transfer-Encoding: 7bit

From: Ambrose Feinstein <ambrose.feinstein@gmail.com>

With the writeback cache, fuse_flush_times() sends the kernel's cached
times with the credentials of whichever task writes the inode back,
often a kworker: the flusher, or fuse_vma_close() after mmput_async().
For a server outside the initial user namespace, the kworker's
credentials don't map, so since commit c9582eb0ff7d ("fuse: Fail all
requests with invalid uids or gids") the request fails with -EOVERFLOW.
The inode is clean by then, so the times are never sent, and once the
inode is evicted the file's mtime becomes that of the last WRITE.

From fuse_vma_close() the failure is also recorded with
mapping_set_error(), even though no data was lost, so the next syncfs(),
fsync() or close() of the file fails.  This is how the issue was
discovered: a build tool writing outputs via mmap() failed intermittently
within a fuse sandbox.

Send the times with nocreds, as writeback already sends WRITEs.

Fixes: c9582eb0ff7d ("fuse: Fail all requests with invalid uids or gids")
Signed-off-by: Ambrose Feinstein <ambrose.feinstein@gmail.com>
---
The script below demonstrates a lost mtime update, using libfuse's
example/passthrough_ll as the server.  It creates a file, waits
briefly, writes, sleeps again, and calls sync(), which will flush
the inode from a kworker.  It prints the file's mtime as seen through
the fuse mount, then the backing file's mtime, and the requests the
server received.

Without the fix, there is no SETATTR, and the backing file's mtime
is about two seconds later.  With it, a SETATTR follows the WRITE,
and the mtimes match.

    #!/bin/sh
    # Usage: repro.sh PASSTHROUGH_LL
    # PASSTHROUGH_LL should be a build of libfuse's example/passthrough_ll.
    d=$(mktemp -d)
    mkdir "$d/src" "$d/mnt"
    unshare -Urm sh -c '
    "$1" -d -s -o source="$2/src",writeback "$2/mnt" 2>&1 | grep -o "opcode: [A-Z]*" &
    until mountpoint -q "$2/mnt"; do sleep 0.1; done
    # One process, so that no close flushes the times before sync() does.
    python3 -c "import os, sys, time; fd = os.open(sys.argv[1], os.O_WRONLY|os.O_CREAT); time.sleep(0.1); os.write(fd, bytes(1)); time.sleep(2); os.sync()" "$2/mnt/f"
    stat -c "%y %n" "$2/mnt/f" "$2/src/f"
    umount "$2/mnt"
    wait
    ' sh "$1" "$d"

Tested on fuse/for-next in an arm64 VM, with and without the fix.
---
 fs/fuse/dir.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index 1caf4e6b2f8e..fe73af10c697 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -2148,6 +2148,7 @@ int fuse_flush_times(struct inode *inode, struct fuse_file *ff)
 		inarg.fh = ff->fh;
 	}
 	fuse_setattr_fill(fm->fc, &args, inode, &inarg, &outarg);
+	args.nocreds = true;
 
 	return fuse_simple_request(fm, &args);
 }

---
base-commit: a316cba8eb36442d3a7a9d077cae2ff0d23d5942
change-id: 20261212-fuse-flush-times-nocreds-7147f6f31f21


