Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414733;
	b=4W9eweM3sg99aoNMU/OfSdhlBKZFUN9sQMzl4sEj2mwBGFFh6OYPdKxTdXMKMc01UyXh
	 EaCh9eNTLZ/gFDfLB4OjpjBvPyyK7WnkHh/j1afnTKwLaLyIxJrm4OKBlybujwIiLIdS6
	 hHTfsRztEJsY22MaZbdztoWYNlv1esaSjjGDgoO0mK0nuoIfhPwGAMmMo218Gn2blSB7H
	 lNr7NDxw1Z79vDGVNXfuNJ6STeS8+egkBVBKP0LNyngQ9BdgT1VoWGy4rDz77VQ4Z0S6K
	 QKZhguLodXlIQChMDMNmTQPY9A3dh/3WYgDmJXa7bQn+uXVTQ0GaVdJImNiVq0licdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
	b=yNp9v5G6eIdOCXc1iHj+oIEEkTxed/AEJtstmLx2WQJO4SiHbcURFRH2YmUpd9J8fw2D
	 SWoIuJv8CROa9eVey9+5KLOoHCmWZt5bOT9hypylhuaTIxmMUq4HT+xe8G383Fp0nRqok
	 OFUuKhEBtja7WtJWoS+/Rz/3hqv/ehAscUsB57NPZVlWe3ZRyOUhfNPkozh3rE6/dmlEI
	 Xdm/Tl4Rot+Ci8tA+fCO4WBy8TM9X2qeWPZ7zXsHkvWzs3v7Y8tyhoHJRoBfp4wm4KUXG
	 1atOEmy7bKDQJTTiPaYuhaT5KrfqgadHjjKrBRwxXfveuaDAxwWjfxVUWdhVDFldfdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uLlohWCa;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204C4606A320
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uLlohWCa
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1371479f8f.0
        for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797414731; x=1798019531; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
        b=uLlohWCauRm52bNfcp/TSwSyXWrShd+pWWRItoRZT/o/k+qeEh3pcBjdkse4c8iXjI
         FNFQyRJvMpJAC4Wj0Mz0nK8Qy96hSXmqdg1U54zAtFjK6HfuUB4hzDrznxUk73RFDYXa
         LsZ35T1S14ABaOr/74FW8C+Jm2VunkwhK9AvQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414731; x=1798019531;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
        b=Xw4NK0+JhvwgLtZVk5Ml38cQBSEParsOSudpKa35QyiOwcvRDs99I55iiNCVV1xjb7
         iY3DoxMT09meXA2CqF4CxfAGehKEbQx8rf+deaySlb5myPD6KUzpGgU65lq2TZs0QnUh
         yt4cfUerNTIOIJLxkQTK3EvcJ54Sy1ZZeBBlqLjThKO9KLgiJTQ665hRpQxKGj3xGGdt
         fpaYCk+Yf7ymyonG4WIiJejQGm7TjlVL4o1tffgP6DjgBiQEdR30IaaDZAlj5UbzRWkK
         eZpAw4RxwzeWDXsFeEuSPkK6cskZ5GT4PIpb6wxDiqY+39hGnXGF5U2KVo2DLsJwkqMY
         B6Wg==
X-Forwarded-Encrypted: i=1; AL+hErHTJNXGp3L9VjDv4hDi/jjZpNM+aJEL13L3TxhtOsnLPvBzvSN0BMGNOmxdpMW3svX7l4J5dTGOboy9@lists.linux.dev
X-Gm-Message-State: AB4q+uFepfSlKflwiQTlovTDKmpH7NUdGA5q2kas3b/7w7W7oOodzF1P
	vAbgWaCrQ6JZFHtjqc7Ap6cVpMNMJVXvQaWxfxeUR6rWip9MeKuLslHM9RFyXATds+w=
X-Gm-Gg: AZFdTZdO/Qa0Nt4eyz34FeHHe2rT5H5Cm+hdQE/vZ2iWh/zkXiToSjXtGJFsr3WZRVU
	WyCtY0zFcRijlGdbEfW9S/AA6vW/8KCZjrJkOq09xsajWHzdOg+XlEgwDdx4JdrZNL4kxqjtDma
	ZRSdzGmZ/Xv6R/HsjFmfYVD4c18fhQP4fFwqd/k6NO6xMEeB9pf5jB4+jgmQNh+7dOMucHcgXhx
	hZZwboqduibs3QOaI8X3CaMpKo73/1NZr6lCR9aVM4ME8f55+Sf1RzUjkfUQKA9F9lsosCwygjO
	P01npSvUL8fLVOEM4YroAieh82ljYC4Vg9qxgl9tQCDm497m9CkleBXE0nmLFuaUB1GdrUbOfUc
	hD3CcgtdCh1R2EUJNlWFI0k+DvSgd4y3PixfejqBdG+Ozyy1zOIfTGxLOAqlE2IHyilOuTVhY6z
	txoWVKt54e6jlOhV9l+5FWljXSN4fxN+o6D7neqGWyFYxEeq29u5f1gwLwyBDCQcp8eiKg0uaUS
	IiNY/VpvkuEoRrhSbyBbaiADDHOSR2nGi6u7hpLI+QWEY3I+Hwj21zG5C69sU322NqVKn/drHDa
	k1sxYZNmcbmDTVVjUlDdIHp77+f2yCuzZodsJKGD3XdcyvMR5BlWGBHBtitepSgzPprocvcLAH3
	bzVSTKD1jVhtAjBrPdCcoqiM3rHmDDOT2scGXfm7xFQSwrqV0M4HKs1kKi3j6MMjpmotaVvs0y7
	mkV+jY2nf+ssFLWJsR3weYbtyDK8eJUi03elU7aq6e92hJHLCJ4SqMwj/CoriNBqPwuQ14esUOJ
	2S+GrtoYnlH3BfgBhSkGR8dtLPGqLb/ETAOK3P8FCEMzD3AnBS5NuWeylm/lEhGdA==
X-Received: by 2002:a05:6000:388:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4ea7e8f82e5mr3061084f8f.27.1797414731482;
        Wed, 16 Dec 2026 01:52:11 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4654905f8f.40.2026.12.16.01.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:52:10 -0800 (PST)
Date: Wed, 16 Dec 2026 09:52:09 +0000
Message-ID: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim sends
 a FORGET
To: Miklos Szeredi <miklos@szeredi.hu>,
    German Maglione <gmaglione@redhat.com>,
    Vivek Goyal <vgoyal@redhat.com>,
    Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
    fuse-devel@lists.linux.dev,
    virtualization@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    liwang@kylinos.cn,
    kernel-team@meta.com
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

While running memory pressure tests in VMs with a virtiofs root for
another series, I saw this warning from both kswapd and direct reclaim:

    WARNING: mm/page_alloc.c:4837 at __alloc_frozen_pages_noprof+0x1766/0x1900, CPU#1: sh/3712
    Call Trace:
     new_slab+0x1e7/0x2d0
     refill_objects+0xdf/0x2f0
     __pcs_replace_empty_main+0x215/0x430
     __kmalloc_cache_noprof+0x330/0x380
     virtio_fs_send_forget+0x39/0x90
     evict+0x133/0x2e0
     dentry_kill+0x99/0x330
     shrink_dentry_list+0x87/0xf0
     prune_dcache_sb+0x59/0x80
     super_cache_scan+0x17b/0x200
     shrink_slab+0x209/0x4a0
     shrink_node+0x29a/0x6b0
     do_try_to_free_pages+0xc0/0x3f0
     try_to_free_pages+0xe5/0x200

I reproduced this in a guest by looking up about 200k files on the
virtiofs root, then growing a SCHED_FIFO task's anonymous memory with a
SCHED_FIFO spinner on another CPU, so that the hiprio completion work
runs late and FORGETs pile up.

The reason is that virtio_fs_send_forget() allocates the FORGET request
with GFP_NOFS | __GFP_NOFAIL, and the dcache shrinker gets there through
fuse_evict_inode(). Reclaim runs with PF_MEMALLOC, so once the reserves
are empty that allocation can't reclaim anything itself and can only
loop until someone else frees memory.

Let's allocate the request without __GFP_NOFAIL, and if that fails, hand
the link to the hiprio dispatch worker.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/fuse/virtio_fs.c | 66 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 15 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 6ddb2f181a16..f6d5d6914224 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -52,6 +52,7 @@ struct virtio_fs_vq {
 	struct work_struct done_work;
 	struct list_head queued_reqs;
 	struct list_head end_reqs;	/* End these requests */
+	struct fuse_forget_link *deferred_forgets; /* Left to dispatch_work */
 	struct work_struct dispatch_work;
 	struct fuse_dev *fud;
 	bool connected;
@@ -609,6 +610,22 @@ static void virtio_fs_request_dispatch_work(struct work_struct *work)
 	}
 }
 
+static void virtio_fs_init_forget(struct virtio_fs_forget *forget,
+				  struct fuse_forget_link *link, u64 unique)
+{
+	struct virtio_fs_forget_req *req = &forget->req;
+
+	req->ih = (struct fuse_in_header){
+		.opcode = FUSE_FORGET,
+		.nodeid = link->forget_one.nodeid,
+		.unique = unique,
+		.len = sizeof(*req),
+	};
+	req->arg = (struct fuse_forget_in){
+		.nlookup = link->forget_one.nlookup,
+	};
+}
+
 /*
  * Returns 1 if queue is full and sender should wait a bit before sending
  * next request, 0 otherwise.
@@ -673,9 +690,27 @@ out:
 static void virtio_fs_hiprio_dispatch_work(struct work_struct *work)
 {
 	struct virtio_fs_forget *forget;
+	struct fuse_forget_link *link, *next;
 	struct virtio_fs_vq *fsvq = container_of(work, struct virtio_fs_vq,
 						 dispatch_work);
 	pr_debug("virtio-fs: worker %s called.\n", __func__);
+
+	spin_lock(&fsvq->lock);
+	link = fsvq->deferred_forgets;
+	fsvq->deferred_forgets = NULL;
+	spin_unlock(&fsvq->lock);
+
+	for (; link; link = next) {
+		next = link->next;
+		forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
+		virtio_fs_init_forget(forget, link,
+				      fuse_get_unique(&fsvq->fud->chan->iq));
+		kfree(link);
+		spin_lock(&fsvq->lock);
+		list_add_tail(&forget->list, &fsvq->queued_reqs);
+		spin_unlock(&fsvq->lock);
+	}
+
 	while (1) {
 		spin_lock(&fsvq->lock);
 		forget = list_first_entry_or_null(&fsvq->queued_reqs,
@@ -1299,25 +1334,26 @@ static struct virtio_driver virtio_fs_driver = {
 static void virtio_fs_send_forget(struct fuse_iqueue *fiq, struct fuse_forget_link *link)
 {
 	struct virtio_fs_forget *forget;
-	struct virtio_fs_forget_req *req;
 	struct virtio_fs *fs = fiq->priv;
 	struct virtio_fs_vq *fsvq = &fs->vqs[VQ_HIPRIO];
-	u64 unique = fuse_get_unique(fiq);
-
-	/* Allocate a buffer for the request */
-	forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
-	req = &forget->req;
 
-	req->ih = (struct fuse_in_header){
-		.opcode = FUSE_FORGET,
-		.nodeid = link->forget_one.nodeid,
-		.unique = unique,
-		.len = sizeof(*req),
-	};
-	req->arg = (struct fuse_forget_in){
-		.nlookup = link->forget_one.nlookup,
-	};
+	forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOWARN);
+	if (!forget) {
+		spin_lock(&fsvq->lock);
+		if (!fsvq->connected) {
+			spin_unlock(&fsvq->lock);
+			kfree(link);
+			return;
+		}
+		link->next = fsvq->deferred_forgets;
+		fsvq->deferred_forgets = link;
+		inc_in_flight_req(fsvq);
+		schedule_work(&fsvq->dispatch_work);
+		spin_unlock(&fsvq->lock);
+		return;
+	}
 
+	virtio_fs_init_forget(forget, link, fuse_get_unique(fiq));
 	send_forget_request(fsvq, forget, false);
 	kfree(link);
 }

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

