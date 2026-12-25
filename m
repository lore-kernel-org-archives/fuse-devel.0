Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192535;
	b=ZGSHwtx6SEfgt2U3tPThW0MKJ3p5dqvhfkgqfygcJRT7WkmB7LBTI5mUVj5+19VaFjZ6
	 mSjobZczH4lDmaEHhNm97Rljx1XFEpEI3JpOqtfv6QacKuI5RQjRz+ClY7AUKY0/akMrD
	 P10zdnNtYnzp5kRIJCgISdSoGP4k+FIpsy5UFUyGFN+r1rpUcUdoYL47i/jM9Prq5ZkFj
	 mC2vKAzvNe+Ch1KOF+OPMJUGfTTQVb6XWZ1XE7FJ1O8jvM7RHwFxlE8O4fpeo5+0SHucL
	 JMSWyzq4a/+bkyginUv4YMLg5U8myXaq6mb+4nvm9jTiZtOnzR2HsZQltiHawn1jsVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WCpTVPOHPwHoZcyiPrkjmK5e7eBhbBdtt+V4in/Dv2E=;
	b=011vqrhqWQWmOS7sp2/okPt8Q1iBfdu74A9bb9KQ/M43yWqdrPHu86n2bJq89/JSZXe2
	 T4lFaPY5KUVKmXnAKeNoU0ajoHfH+S/k49l2PH2J6nVu+J2cnwuXC7p/IpGMhtgtPYG1p
	 5ToXyZ45xiTAcEflNvXaWt6Nj7kOl5uaC/2pfCILy/emDQjJdZLdQmHLTINeE966MBY2i
	 Rve3nMLyiT5LDlDv8NI3I/0ATm2QtFFCEuxLP4OPfBcBLlFEicwjmaZ7ZGamElBLfaAPY
	 02giL1eAGrEKGVdBJ7T2+g3QFcfHdSX1w3LGQqWEN2gUBzWIS8R42uzF1fXfVV4R5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgCSj+CD;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFE0606A320
	for <fuse-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFE0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GgCSj+CD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5806687eec.1
        for <fuse-devel@lists.linux.dev>; Fri, 25 Dec 2026 01:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798192533; x=1798797333; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WCpTVPOHPwHoZcyiPrkjmK5e7eBhbBdtt+V4in/Dv2E=;
        b=GgCSj+CDQGFW5YuxHzDjg0sRQFHOc0WBl2NPPaeXME7PC8hOSDpWpLQol0yWLqKyvf
         a3r99QVB4V8QXX8cBR+NuvVPjS1ZRoigVpcV+mMVScE1iOC+3hKijevuE8ma29M6z3IU
         wdsyAIyBO1yP1vZ3GqJTS2v7KER60oACNQn0ospyNk1wJ2IiubnUqQi09hxKSWYZtk7n
         OIkgSEPc/Al9pnOfIsJFLHWJ1+fIOVYav54SvfJKuyGIuJAu1kOV9F0qO+6HHAMOfODE
         A7gad01yHDqtRysMfZJ2ZMt3AuUan6n4aZq2OKh7WpfdA+UVJlzgr+qelbZyNy112wJg
         bnGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192533; x=1798797333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCpTVPOHPwHoZcyiPrkjmK5e7eBhbBdtt+V4in/Dv2E=;
        b=A2wShP1W8cf2YlC8ZhkLa+N6GURZ6smDD6WQnBMBjbCHn41aXjh0enZSF7OEuZmjxW
         DVjGU0ZyiihTIWOMoF9ME5lDOEVtucbzqtZaA+Tue5JNa58fqyNWazlZKaZRVBbp4A2O
         /2d2nrD02wOIrAqMOQzc6lzgflitTHT3k5bnSUq5KhMckbekH6L1KHTfHusnZ9+rd0nX
         tLLW097wMXpiqBKG6Mxt4JM+hbKPhr13xU+jGgkievX00fSyDk4HINCJav3iaazVdWCf
         cawIJLMSAHJZJZi0dQbhiZLUNx24u2DpG1eT4mIAHrxCzM5z07jcBimqYX/XviWRi5Q+
         6adA==
X-Gm-Message-State: AB4q+uF704xhEElMiovg3lEw1Pc4Ef+gDuUig77v0mZbTs9/cdyqsm7O
	g9S2HrM/t2ACJTuwFbDQdI21y0ub8nmFl07RAwvLxFRmWurZaSbfCtc3
X-Gm-Gg: AZFdTZcSGDUm+b5qc+yFW0nzL4WLKZ607FWkem2gNMpannMMLIujYF/c/t8bY4yl8eo
	SoLPvQTHLJz+PLVzCI/Mgnr3ScgtRofOVe4Dft1+SdFVKXhiAzJV03kHkg/8aod0GUKlewRxphL
	uL31f86x/Z7gyn5yRUA7jMUXoH6kTRbjHz+SeKT0l+LBGg8Ebd2GEkzQD3nE5roS85CEnj2HMbT
	ThR/4spVgpOv+kt/J02B4OgNYtQ93VZHFBInWU+FYt9xNfpBZ15HZ/1mYuNxxHp5vXzC3QtYM0V
	1spJLzwnPyPl3gyevbY8TjXwrKk8600vFpXILBKYWml35r2CaPHSGCKjZZUfn9Q+VhmqM3XsWEN
	A02Qgpb+1Xec9FSxwI8Lc5a9ZGsfKnFZn2tpX5Pr+QULFRL7ugXXll8FWkwKwZjcqeFSvB4FBum
	ToEmQc1owiIMFNjQTPVM9gdsINIXLsKM2k1Spnq++cGHXsZ/ZcDF8FSn6pgnv4rGh4lQpt+Id9G
	usqrugErGyHqwtyRCRlCqMxoFTgXMavLFGCBWWkXL1ANqKPBAkZuw7d5CfIdT4kGgoV4IP75yk6
	TWFPrn0nRfN2W6159tJeql8bFMw1jOuz7OZOd2vPwD6niLLoF2lA+igS6n5U+g==
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr16538859eec.5.1798192533409;
        Fri, 25 Dec 2026 01:55:33 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm57370622c88.6.2026.12.25.01.55.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:55:33 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH 5/5] fuse: fix missed writable upgrade when racing dax mapping setup
Date: Fri, 25 Dec 2026 09:55:13 +0000
Message-ID: <20261225095513.241131-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

fuse_setup_new_dax_mapping() looks up an existing DAX mapping for the
faulting range twice: once under fi->vdax->sem held for reading, and
again under the semaphore held for writing, in case another fault set
one up in between. The read-side lookup, on finding an existing
mapping, upgrades it to writable with fuse_setup_one_mapping() when
the caller needs write access but the mapping is read-only. The
write-side re-check, taken only when two faults raced and the second
one lost, does not: it hands the existing mapping straight to
fuse_fill_iomap() regardless of the writable flag the caller asked
for and the mapping's own dmap->writable state.

A read fault and a write fault (or a non-extending buffered write) on
the same, still-unmapped 2 MiB DAX window can race this way: the read
fault wins the write-side race, installs a read-only SETUPMAPPING, and
the write fault then reuses that same mapping as if it were writable,
because this path never compares the two. The result is a writable
iomap, and for an mmap fault a writable PTE, over a window the host
only exported for reading.

Apply the same upgrade fuse_setup_new_dax_mapping() already performs
on the read-side lookup to this one, and propagate a failed upgrade to
the caller instead of silently handing out a mismatched mapping.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 fs/fuse/dax.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
index e60665bb597e9..ee1a8a03b3308 100644
--- a/fs/fuse/dax.c
+++ b/fs/fuse/dax.c
@@ -490,10 +490,15 @@ static int fuse_setup_new_dax_mapping(struct inode *inode, loff_t pos,
 	node = interval_tree_iter_first(&fi->vdax->tree, start_idx, start_idx);
 	if (node) {
 		dmap = node_to_dmap(node);
-		fuse_fill_iomap(inode, pos, length, iomap, dmap, flags);
+		ret = 0;
+		if (writable && !dmap->writable)
+			ret = fuse_setup_one_mapping(inode, start_idx, dmap,
+						     true, true);
+		if (!ret)
+			fuse_fill_iomap(inode, pos, length, iomap, dmap, flags);
 		dmap_add_to_free_pool(fcd, alloc_dmap);
 		up_write(&fi->vdax->sem);
-		return 0;
+		return ret;
 	}
 
 	/* Setup one mapping */
-- 
2.43.0

