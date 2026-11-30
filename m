Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049466;
	b=qnAbLOLxiClR4x8NYJMoTk9wgos79mFkggEl/VYQwLcTK3PJ2Wn+jz9JbkrsXaj6do4p
	 8aUdGTXlHS/1Copbck1ufSt4Y8/qViLI5wRB9FM6oPBx8+KighKmVgcJYByQDpsBheezV
	 aa+ULeGbrwvwepQvDpz0+Lnhgd7tIEVvsFTqaYpUlbm3iMnqUTzOjaTK8MN8ruebsIluk
	 lGiV6ZqAyFrgrE8sWYhcXl0ZjIDEQXhbrPrRGNUj8Yo5KSX9xQ+gwRMz+dJZ2zPriNzc7
	 wQHe3YE602/Yp2JTqtt+mI6npCm4cvKcCODP87aKFUBD1tRkvF8S2dcxumBNjngkCOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049466;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=YMtn23cPSjwohaR+qdTwIVB0MrBuoBWTZnklOfs8KQw=;
	b=qCuSB1vh5z+PvrFnL5wvG0LoImps3p2C0fYduQBPS0JuSdkmqUQdTmGJL518bFmHjb0A
	 rVeSZnMdkmlf9sEIRtxZZRb1+7EMVVoEYu9+PrVRrRX2qet0Zs43j/dy4RUKsLjnlvQVB
	 p6CbOpuFppyNm5VbnQCNlf+rckJYn7DTHHjMCSKHHjwbydIDLfkxZVQUZT+2KQi9sPEn9
	 PLMB/hT16xYCK75M8pqjuTgGQkOHcubp04KRjBPjnwEoVTtoADopA7mMayQX5n4B02fXy
	 rZVQjYtPnqg2chHpwlBWsNjNfEp8fASxNXMCI/NKYu5jbrD4a+8YDB8awDe8QNhLIzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YzwYpPps;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCAA606A33F
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCAA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YzwYpPps
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796049461;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YMtn23cPSjwohaR+qdTwIVB0MrBuoBWTZnklOfs8KQw=;
	b=YzwYpPps14ZNVmcnKYAxJDDyQCrUj+4qPvkNF2ddhQrV6MCxYpPq6eJ2vuyvh2q42TkW4A
	FlTD+zABHhzAy5rOBTi8i6JuquqA78Jt3SoS0b88jy9OxigF50sl0mGbX9mqmtLVW7ULXL
	4S8g8UPIUjhSdYrkslwivwmIank9yfM=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-43-KImID3E3N4u5sBfxESrd5w-1; Mon, 30 Nov 2026 14:37:35 +0000
X-MC-Unique: KImID3E3N4u5sBfxESrd5w-1
X-Mimecast-MFC-AGG-ID: KImID3E3N4u5sBfxESrd5w_1796049454
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4923b9fdd43so7052833f8f.3
        for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 06:37:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049454; x=1796654254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YMtn23cPSjwohaR+qdTwIVB0MrBuoBWTZnklOfs8KQw=;
        b=iNM70iXmizBciBrgBFlZC4i8cuunJPIg9z8H3CkE7WhlZ56rKaPz4zf+oeRrCrTqBt
         PRW7kA7GEnWRTZv4WUVwYGOXSdyyBh3259Owvq/rk80XE/KlHOBvn555aSEtNaJjMx8z
         /nOqNNbJDVBXDI+Kzp9z7kPxD1Rhb2UVi8uB3Ska5YMw3qmEFUvWuacAqvRsgx8vkcuf
         AEPDtS/KcvAraGRlmCf0NM2xdUap41w4V9oY8J4zjmuz3t6JFCR6jXVLX7BTUUw6PuSh
         GrDJ6n922N5zKvnmeiUyrOuTlnf2BDmoimZHZNdPE/gffkdsuGisU7aZhOjSUUTuK4mh
         +jIA==
X-Gm-Message-State: APuU4Z8oj6r4zBt94NjtpD8KeRJyTiu3YFWRgoFN4Ea6TO5O861Ik9Sw
	JDHIAh08AIJBU26sjPLrN6iw4Q7hR9kqMPc7QsxfQBJaJDglEmVZiDgcYUpgLAHQKpHylLpktrs
	yztypUtOxqtGh1vOsc8oUsNArG/vsjLdFgZb1cVZkf7aQDnYMjso3066g87NY/DrMEzjZVtATlA
	osUTVmX8jhuPl6MGzDNkiLNGWQ4Vwr/rnMCfhAof4vImJdCak=
X-Gm-Gg: AZFdTZfTBJP0fMp+RGAYaXaZbf957h0bUMWTTqbQK8EvKYBA0c9WP4sYe3fncn2q7RJ
	z9hCSE1eUGbv2refc9bjxS14ZiAu3caoUfNpXWKrlBYVEX4p5SjSzn5YOWHlcBLyCz7h45Gl2ga
	BVmeMxn8hAG1L/6ZTcdtECERqV4j0AotyWjAlIbMi6Ch/uLDSPtxaBtbmL8S9f5EsU0tMNOQ09c
	E9ZiiMx43WnfQRsFo/IR7kV5dILS8TBX/8hcaqpXXi9amKiFUi1CxQG2T+eDuKXGIuaTfQfAdKT
	9sIPLGliHHHfYeKKIFb6It1XembPdU5FJrVEIQeRFjdvfEZf65Or6agzSRlxVSuqPIo1abkRgiw
	yoRVCPuEt2DC4VJf+zaeVlSHWXUPwf7DO/sMku6gBAA4r38K9ApLc6GedslHLaUwYyRHY7QFWYw
	bLvDjfB17eb8N+bVlbY3arBWfsEg==
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr75304758f8f.53.1796049453925;
        Mon, 30 Nov 2026 06:37:33 -0800 (PST)
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr75304713f8f.53.1796049453471;
        Mon, 30 Nov 2026 06:37:33 -0800 (PST)
Received: from mszeredi-thinkpadt14gen6.redhat.corp (193-226-214-34.pool.digikabel.hu. [193.226.214.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm62452044f8f.36.2026.11.30.06.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:37:32 -0800 (PST)
From: Miklos Szeredi <mszeredi@redhat.com>
To: fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev
Cc: Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Subject: [PATCH v2 4/4] virtiofs: fix forget leak on submount unmount
Date: Mon, 30 Nov 2026 15:37:20 +0100
Message-ID: <20261130143728.326871-4-mszeredi@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130143728.326871-1-mszeredi@redhat.com>
References: <20261130143728.326871-1-mszeredi@redhat.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: FYnJ-6U3fxQOklP83jRAK8HpaAmnkP8X-4cbkGN-R1s_1796049454
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
so fuse_evict_inode() skipped both the FUSE_FORGET for fi->nlookup and
fuse_cleanup_submount_lookup() for every remaining inode.

For a full unmount that is mostly fine: FUSE_DESTROY has already told the
server to drop everything.  But a submount unmount takes the same path
with the connection still alive: fuse_mount_remove() returns false, so
fuse_conn_destroy() is not called and no FUSE_DESTROY is sent.  The
server then keeps the lookup count of every inode of the submount for the
lifetime of the connection, which can be arbitrarily long if the parent
mount stays around and submounts come and go.

fuse_submount_lookup is worse, because it is freed nowhere else: the
object and its embedded forget are leaked on any unmount, including a
full one, for every inode that has one.

Queue both regardless of SB_ACTIVE.  This is safe on the paths where the
connection is already gone: both fuse_dev_queue_forget() and
virtio_fs_send_forget() just free the link when the queue is
disconnected, and fc->chan stays valid until fuse_free_conn(), well after
evict_inodes().

Fixes: c4d361f66ac9 ("fuse: share lookup state between submount and its parent")
Cc: <stable@vger.kernel.org>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
---
 fs/fuse/inode.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 344fcb55a64b..81ee6c96203c 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -141,6 +141,7 @@ static void fuse_cleanup_submount_lookup(struct fuse_conn *fc,
 static void fuse_evict_inode(struct inode *inode)
 {
 	struct fuse_inode *fi = get_fuse_inode(inode);
+	struct fuse_conn *fc = get_fuse_conn(inode);
 
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
@@ -157,19 +158,27 @@ static void fuse_evict_inode(struct inode *inode)
 	 */
 	if (FUSE_IS_VDAX(inode))
 		fuse_vdax_inode_cleanup(inode);
-	if (inode->i_sb->s_flags & SB_ACTIVE) {
-		struct fuse_conn *fc = get_fuse_conn(inode);
+	/*
+	 * Must be done unconditionally as well: on a submount unmount the
+	 * connection stays alive and no FUSE_DESTROY is sent, so without
+	 * this the server keeps the lookup counts of every inode in the
+	 * submount for the lifetime of the connection.  The
+	 * fuse_submount_lookup object is freed nowhere else, so skipping it
+	 * leaks that too.  If the connection is already gone (full unmount,
+	 * failed mount) fuse_chan_queue_forget() just frees the forget.
+	 */
+	if (fi->nlookup) {
+		fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
+				       fi->nlookup);
+		fi->forget = NULL;
+	}
 
-		if (fi->nlookup) {
-			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
-					       fi->nlookup);
-			fi->forget = NULL;
-		}
+	if (fi->submount_lookup) {
+		fuse_cleanup_submount_lookup(fc, fi->submount_lookup);
+		fi->submount_lookup = NULL;
+	}
 
-		if (fi->submount_lookup) {
-			fuse_cleanup_submount_lookup(fc, fi->submount_lookup);
-			fi->submount_lookup = NULL;
-		}
+	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		/*
 		 * Evict of non-deleted inode may race with outstanding
 		 * LOOKUP/READDIRPLUS requests and result in inconsistency when
-- 
2.56.1

