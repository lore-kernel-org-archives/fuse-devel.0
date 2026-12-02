Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241097;
	b=2qtJC6/T1F3h0WiYOE/qmZEm4Rl2iUxrIXI0BAFL3lLeT7XJem8VeeUWljm1g+QUeOQN
	 sMHUtb1Y9pJLIqhxQGPL5CIAP0Qba0OILxa5l32dtkV5MhX7bFGIQGMA8psKGOrrHhP+f
	 tmEmNgdKLXwpzf60sl7d5I8Sr6kxRgxtT+ObN8q5micxcI1/pgHfdYRe7a8uPho2bb2PQ
	 jFcbyzAFfLLPM540JOsRyRI2K4Z+26WcT9uc4XWhxjIaJn9FL/6pYyfkdxw6x5QDxfqQN
	 zmTXqh0MN+Hvmh/2IjpzKr0OZqIeI5ky8iqu1wJzlCVZf9dl4KtK255bj/lyQXdbXhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241097;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ek5rd38t9KZ7/R1sbIIUQ8skhzto5j91HwqaL+Z1OW8=;
	b=BdfOq4M3KhkZTGL9u/6v0qhOcQvBbf6gSAeC1uChVyiFam3hUyebNZMNShLtolOE/UC3
	 VU228tYmH+CNi6NzeyW99kF+/hIBUqie2tPhkE0LOZlte8zCVFoT84dLHgfWEfikIEdmF
	 V95iROvse1TA0itwSQ0pVspq4/umMbK5XD5eNdGuoBhlAjd9uevK/YMx193G1E910Yq9u
	 OOvICOtF0uAazXloLa5Lo2Fx+D8UFkmEqBgschf4qQB39c/LGYQvYg7HcxfrW4VtrLyKn
	 nl1Yw4WXetvcy+WhahuN23DiGYAf4sXEPHJZwCBnTjHBX99sNqpokUkM7P8RFD32B/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3wFXNcU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07993606A322
	for <fuse-devel@lists.linux.dev>; Wed,  2 Dec 2026 19:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3wFXNcU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796241096;
	b=YxGTz+MkveENTj4Y57isopUsxooDC+L5XDe+9wMwUqYkN6Cm5Fpo66PbSGghQHQ1CuUV
	 zHTP7diwscDzgSSGn+GJicvHRPqGFbHlvw2T+kJfERhRtHeEYQxo2Tc9nHX33SiEq7ktJ
	 BVaenxjccyaU9eQ2zZ53zZbTF9T820hrG4DFataRuZRIuuO3ryOUQ8GL9+cM0fiVTcsJq
	 8yRcRaQeu782+swUrKAK2s++285gzt9T9jqrkxsVlcEoYp8yU6+uwNZhSRdjIynYdROXJ
	 t1FuHDZylezapu3K41Tm7i0U9AJCJMhaC2gr3GWFbvspoXK1987A1kRDQzDhSCyGWmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796241096;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ek5rd38t9KZ7/R1sbIIUQ8skhzto5j91HwqaL+Z1OW8=;
	b=EdA/XhX/1P8V2wBXx607P3TyZJq55J90aUwYLDfr9rhzLgYiHQAntn/IJFenVU+/Ms0E
	 nu+k8zosESyVbsudpM4O+HvhTLEMnl+xypWEy4w1JNuCEZzoYojUzsA8thpcQnDzerL5c
	 RQH2M8bJcc5ccF1CoTePcmidOHqFZLOIbJLEgKT6yU8oLLJ9/PRZvwCdpYY7NKzWbIAfN
	 rdE+EVtQYbHrlTh/3WyEzrbiITaUVONRre+gwnp/d3pvpeqMC6MxP3HNVt5s9/zn1a056
	 9sShVyAK3OuW4mQlLGihKp8ndbm7i5/S8V/C4VSYQ1yKUGbdTOGzE76Ihlx9jjc2/dQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9703A1F00896;
	Wed,  2 Dec 2026 19:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241096;
	bh=Ek5rd38t9KZ7/R1sbIIUQ8skhzto5j91HwqaL+Z1OW8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f3wFXNcUeVzagjFRXmTqsLGCZS1kdXIbB72o00gxNyB90LTLo9ZOQlIBqnfmfD8TL
	 mp9olJK0kN7oUxxJ8zNL1a6CB0c2Oj/NgBW2N1mZiB8+i4n/L5d7K5JxYqs/nT70gJ
	 DRfEt16Juu4sE7VHmEnQmikKJQZAlPEcjnlN+t9LOttZaN1A0SL0hU0gZ+Q13E24uU
	 tRfsvS8VyqvJpkpwqopBYjpAhy/gIa2C7IIMt6O8PCvb7vUvx+xV01JsvZi9rZNGxT
	 wHdmgaeKS7O9wz4SIWmszXMmQKWcFIldQ5MXxxJzRVCAnVGsK2lQL+o+c8L6phtKb3
	 B+osIj7J97gaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBC934F60A;
	Wed,  2 Dec 2026 19:51:32 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:21:25 +0530
Subject: [PATCH] fuse: fix stale @dax kernel-doc for struct fuse_conn::vdax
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
Message-Id: <20261203-fix-h1-fuse-vdax-doc-v1-1-266ddef82cf0@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDQAyF4atI1g2YVCx6ldKFZjI1LrRMqgji3
 TvW5Qfv/Tu4JlOHttgh6Wpu85RBtwJk6Ka3ooVs4JJr4vKO0TYcCOPiimvoNgyzIDNFkUdsqKk
 gXz9J8+6ffb4u+9KPKt+zBcfxA9Kvf7l4AAAA
X-Change-ID: 20261203-fix-h1-fuse-vdax-doc-221fcc7f9194
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <mszeredi@redhat.com>, fuse-devel@lists.linux.dev, 
 bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796241092; l=1730;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=ctNCiw3VswF0Wwc/h3re6TjSP2B3VE3FZqziZHdgmIU=;
 b=t9GQ9dr6JBLkEjFCRfV5tnkWozBJsZrfHfhRDT4SGL0ZiSv45+c1YGVWyTTaF2T0j2kBmW85d
 b9XUF4cXMipAx4FARCW9grZU3cZWsZaPnh/ap4f1Swg1Flgf+F9+BTU
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with
 auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
Reply-To: bobmcd@tuta.io
Content-Transfer-Encoding: 7bit

From: bob <bobmcd@tuta.io>

Commit b6397651e5ef ("fuse: use "vdax" naming for virtiofs DAX")
renamed the member 'dax' of struct fuse_conn to 'vdax', but the
kernel-doc comment above it still documents '@dax'. scripts/kernel-doc
therefore warns:

  fs/fuse/fuse_i.h:824 struct member 'vdax' not described in 'fuse_conn'
  fs/fuse/fuse_i.h:824 Excess struct member 'dax' description in 'fuse_conn'

Update the comment to name the member @vdax. Documentation only, no
functional change.

This issue was found with scripts/kernel-doc by an AI coding assistant
(Claude Opus 5.5), which also drafted this patch. It has been checked
with scripts/kernel-doc -none -Wall (the two warnings above are gone),
and fs/fuse/dev.o, which includes the header, was compile-tested with
W=1 and smatch on x86_64 allmodconfig without new warnings. Not
runtime-tested (documentation-only change).

Fixes: b6397651e5ef ("fuse: use "vdax" naming for virtiofs DAX")
Signed-off-by: bob <bobmcd@tuta.io>
---
fuse: fix stale @dax kernel-doc for struct fuse_conn::vdax
---
 fs/fuse/fuse_i.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index e0992fcbcc55..1f32c7a26a95 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -802,7 +802,7 @@ struct fuse_conn {
 	/** @vdax_mode: Virtiofs DAX mode */
 	enum fuse_vdax_mode vdax_mode;
 
-	/** @dax: Dax specific conn data, non-NULL if virtiofs DAX is enabled */
+	/** @vdax: Dax specific conn data, non-NULL if virtiofs DAX is enabled */
 	struct fuse_conn_vdax *vdax;
 #endif
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-h1-fuse-vdax-doc-221fcc7f9194

Best regards,
--  
bob <bobmcd@tuta.io>


