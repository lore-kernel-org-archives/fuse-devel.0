Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143362;
	b=Z58VMb3Wb8+Bkwt7/mME1qtzfj0Sq199ppQz+BITODbtSeSiRJndJXZvXjd7/t9aa0bn
	 oiBES3GcBAha8DuCTCfXwgJGZkDMG6Be8njbWRzuJKRMb4jUkOjHW809DZAG4Bn0ZkuGY
	 62+VIr63602WO4iyB1a1oaT/VvE/aVi+R4ak2X/tBdA7x29F2qpC5H8Kavq1YkfJ5Jf9K
	 +56m2z+m0xAuT4YkwHig1/8ota7T5C/+zwFWUpXvY82QzeMp+KRFkU08tGOfFum3cUVhf
	 TKLRy74rsgN3jrcDTp4GFwJjvhzl/Kgd1Ha5lB6JbE0iPm+uZ79ZlD9qm+tyCW8SyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
	b=YGafkkpb7MHPdb9Xu9qKR4yU8w3KmAt4bxJTIsGyioeHH/gdNShJ67sdaUdqoYyw4UTc
	 Q/Gl7mxUZWuxEPvoTrsNVpql/2ToAkCGBqmU03rGQ7Lj48hpddQTXN5ln1FHwqprsNrX1
	 626fert2tieatPNHXkH38DmAZthHdZJEzcVG2t638f3OJk+zm6thJSsnwM5mNwSabBQ6K
	 U+Sc0/HUV1hMyD9hPESFX8RyC2zv7vJeDhqpi5M9Errz+6WcKxZG0cDhbj2zkZ16omcYI
	 x9RCVAbK479wV9gIttD9V2STgL8dtx1/HSCpc1FleFSfcSbrqYdscngAYj2rxCnduXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtwcT+Qh;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190AA606A330
	for <fuse-devel@lists.linux.dev>; Sun, 13 Dec 2026 06:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtwcT+Qh
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71c590bc244so661659eaf.3
        for <fuse-devel@lists.linux.dev>; Sat, 12 Dec 2026 22:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143361; x=1797748161; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
        b=UtwcT+QhNFhPCOtjDFiXzeYGz6QB0lVEb5XmemvWhR02uqoPmlkkORs6y37R2NvG4m
         PpRkXpq2PbD9eSsl5uLRkNZ/WqlQOkkYUz/4Telid53LB79h+fr1RCQR5doWUV15RRP5
         3REMfaUrjJ61bkN5ZxYE6cbL6hURK+ZcqrHJjW/rfAizCrXDx5NnNdq/TehKahk7CQ3W
         H/o4v1BnyXtrvGlufCXFiDMTtTUqllqejk1IuKu8zHENf/cbEYSy7ZBqh0HS+Up8boiV
         Npp1Fcb6mIIN67DgalVd/Kg90QjZI8xLVq4u00y0YOcQXywzj0mdHwXcLba06jI0yn2m
         EdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143361; x=1797748161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
        b=pQDH8mGDRUGoN8ECor+JV19WhBdPB6+Gt4eB5HzSID2BAC5iwov1BfC4XAd2CcizR7
         oA1JbVK/HDfBLxE54t8gBLOMR3YZcBt+u7sVr3XiDCO5tej76AU4eRPP+H6Ksb+lFnvr
         BS3Wu/QfBL+KjfNAUWNkUuD1umyX1LwFsd6XpV8IJr4GNS0z25V5c8yvLXndcUl5ggjt
         iUmtLe77zz824TydznDCVi0knYHtoPJYFAH++z+PADptlOydSwK7sk2XrLOJ/YJvwMDt
         kFKHhM7zeZ6SeaS145DJb2DM4+1F50EPkkHocv2x1wdTpKHJDt9sQ4ga1ujYv+PJjiXg
         AFog==
X-Forwarded-Encrypted: i=1; AL+hErEAr4GGJ4xoSzOFOhDGbfzB23QKIJsUdwmTn3xl8to16pURBBMIf+RvHXoFenS87izLH3fD3yHjckLB@lists.linux.dev
X-Gm-Message-State: APuU4Z8lLWb5MApNkU5i7AG9B/+amyfSj5wtrPgpvrIFGYddruB83yES
	thQdlHDOm8zM1SZaQdeCZm1xokv+Ss3UOtCStzI1S+95C9vsUeqrPPYM
X-Gm-Gg: AZFdTZcRv2aO9cpb6CcLOx/N7i3acuiMutiBGJJ/Wqrg4YbzSFvfyv0fIidihGlzi2Y
	oxjM95jDytO54Oktl/oReZIbQAVsDRYKRCo9RJjLj7y5AmS0BQ4TCyWagPg/kgYKV6j8VtSz3st
	+d3Y45gh65bVj1H0tMmhegXT8hPTetLhbbeqCgIAs/I4TWd1DJKIsFUqtKMSKE+FCzA9ZHpZSfp
	JyE+p5blibuQy65d/wtSgWe9MUP45Vnk25aCGrnwkshGHOCGOOoqe0LcZeAh/CL5efVD0E4HGmE
	ezUyuPKdeOC6tDbUDrcJ2gf92joET7mFq37xjTKhZvlPL/a9LfMzwpHus1vxuxFlJldhGtua3Lk
	gWIPDTjqyxgiqWxb87Mttnl2Mv3xsBeb8tNHSaCjSun8KFTt4S8ek9ivuaZGs9Zu/V37a6rM9mU
	iFYbJ4n5RZ7FjyW6JVIMD975pAFjO7s9NHZp4PdL5ezBISnJgv/Xc3I3+8B76jMjS4Cd0UzlM/n
	owWaS/RCEkM+w2g1u4M895ox40LjF3YwbqorrGYHq/I1JhxcQsjVzp5kP2PI/tTQ8Yo9wvSRnCO
	tULkMty2AXreH8eVFn2YOuBz7W0+swdSeOKHtRrf6zXKG2aUEQUJaFlDlfLslpyMGF9PyTwMt3N
	9a2dxWKbrV1K/owS65cwze0egrXqipzQrFS6x7URkGHKny8bt/hOnVaz4vTKKF+Eh1WwAEnO3fm
	8s+YpsVdNTi1dD
X-Received: by 2002:a05:6820:4def:b0:71b:416d:eb26 with SMTP id 006d021491bc7-71c6236241amr2868902eaf.24.1797143360934;
        Sat, 12 Dec 2026 22:29:20 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3943337eaf.3.2026.12.12.22.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:29:20 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtiofs: flush the done works again after resetting the device
Date: Sun, 13 Dec 2026 06:29:02 +0000
Message-ID: <20261213062917.1520799-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtio_fs_remove() flushes each queue's done_work while draining, and
only then resets the device.  A broken or malicious device can interrupt
in between, so done_work is queued again and can run after the
virtqueues, and with nothing mounted fs itself, have been freed.

Flush the done works again after virtio_reset_device(), before the
virtqueues are deleted.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with
vhost-user-fs-pci. Test-only parts: a fake vhost-user backend that answers
every kick with a used entry for a buffer it never got; a hook that kicks
the hiprio queue just before virtio_reset_device() and waits until the
callback has queued done_work; and an RT task on the CPU that takes the
interrupt, so the kworker runs only after the remove is done. Unbinding
the device (nothing mounted) without this patch (3/3):

  BUG: KASAN: slab-use-after-free in __queue_work+0x12e8/0x1580
  Freed by task 1:
   kfree+0x129/0x3c0
   virtio_fs_ktype_release+0x74/0xa0
   kobject_put+0x101/0x1e0
   virtio_fs_remove+0x395/0x5c0
  Last potentially related work creation:
   queue_work_on+0x6e/0x80
   vring_interrupt+0x204/0x560

followed by more reports from virtio_fs_hiprio_done_work. With it, the
work runs before the virtqueues are deleted and nothing is reported (3/3).
I did not test the mounted case.

 fs/fuse/virtio_fs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 6ddb2f181a16..e28aa6defb7c 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1242,6 +1242,7 @@ static void virtio_fs_stop_all_queues(struct virtio_fs *fs)
 static void virtio_fs_remove(struct virtio_device *vdev)
 {
 	struct virtio_fs *fs = vdev->priv;
+	int i;
 
 	mutex_lock(&virtio_fs_mutex);
 	/* This device is going away. No one should get new reference */
@@ -1253,6 +1254,9 @@ static void virtio_fs_remove(struct virtio_device *vdev)
 	virtio_fs_stop_all_queues(fs);
 	virtio_fs_drain_all_queues_locked(fs);
 	virtio_reset_device(vdev);
+	/* Callbacks before the reset may have queued done_work again */
+	for (i = 0; i < fs->nvqs; i++)
+		flush_work(&fs->vqs[i].done_work);
 	virtio_fs_cleanup_vqs(vdev);
 
 	vdev->priv = NULL;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.56.1

