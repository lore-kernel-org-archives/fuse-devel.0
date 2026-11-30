Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027256;
	b=qFCOh3/WbuOYZt4SZ4APykxvS1NStvL8HbEsN4BDOygQdcqhpYhlkZfNXUrOaXQA0d5S
	 aA4Zv7VRqsGCqXLAXtjfPuNaKSnSPrNRS7UvlUBwf3pQnW6hR9Y201cWR3nQqLSNwX/vk
	 dE0C2v0KtVURIrpSu1SnMZ47mXxtmZGsz/Mrq8iTIlnAKn9aR5pWe32hvUobJFlmQUcBz
	 ABbdmOta4JoT4bEbji2gLHiNRvULQRr9pql4urxku9joNiC5d5+WkNe61ZmdR5atQTP71
	 iRVwAVYc9djCtlSpyMbm4HTizslZZdsmWky2kZpTAMaz3FRYmyMZn7zMNkx5Pp7nngQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aPMJi+3bUfmU3er0ckuuS3nuy6gl5/tJ40f6LyAurHE=;
	b=VCt1oI2MkY9XVtPGxoq5mzclhQaFATwHIBiV3gCtabpJXTlQVbxAuvQlZoXhLFs58o/O
	 QsRr+o3PQT5qxiIoCGFyvrvtyRzcUaZwwOcGUx3dCRnNjZA6wvFveAewfua+gX4ewmfPk
	 wbq/J0/eTv9j6cS/eLOzvum6E0Ji020hfXs3nRM1tIKvGLpuE4RG0ptL7uxh8GxXGdehO
	 qq62luQeGbP4E3nQT325VxhiKpOOa4AEC5EWE69sjeMNykFAiDnBeXF4dTuQxZe3ZWbEq
	 DU/Gy2EFnjlaMIGUBZxpXsod5bIojt4ov8/N9zbYo2pybK28+srgVxuzy1Aqfobi7cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cOY/tHMB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9F9606A327;
	Mon, 30 Nov 2026 08:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOY/tHMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4D91F008A0;
	Mon, 30 Nov 2026 08:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027255;
	bh=aPMJi+3bUfmU3er0ckuuS3nuy6gl5/tJ40f6LyAurHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cOY/tHMBLtoIceCJYZBUoWcp3XpmwpwKGLwvkvfYhbQyxTPZ4y1z6uQ7he5lkwGnT
	 DvMlkUCPOeRjC5fNJBL578pJh9k6uT7+cAQLiYXG9gjf/wUsMt022Kp1sVJvLwin7+
	 SnMU0HJumaa4/ViWwG9UxHwLzGa7m/D99it975EqUkfq2r+wNKZc8PvfCbMovgSF2s
	 yGbvzjXjZuNoWhTStlw7wql6eg423Eay4Hr+u4sWWMTsCwnP170vMhA1G8BkM8yYKW
	 9ZcrWmjFWDLhXJxHNaCSRYQLxjrEA/nVTfNw2bB2q+iOUO+SaP3uqbQbxecDem8bmu
	 K7vUUigz/y2mw==
From: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
To: linux-mtd@lists.infradead.org
Cc: fuse-devel@lists.linux.dev,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pabeni@redhat.com,
	kuba@kernel.org,
	edumazet@google.com,
	davem@davemloft.net,
	miklos@szeredi.hu,
	vigneshr@ti.com,
	miquel.raynal@bootlin.com,
	david.oberhollenzer@sigma-star.at,
	upstream+linux@sigma-star.at,
	Richard Weinberger <richard@nod.at>
Subject: [PATCH 10/10] MAINTAINERS: Add entry for MUSE
Date: Mon, 30 Nov 2026 09:26:33 +0100
Message-ID: <20261130082634.2750846-11-rw@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130082634.2750846-1-rw@kernel.org>
References: <20261130082634.2750846-1-rw@kernel.org>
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

From: Richard Weinberger <richard@nod.at>

MUSE is an MTD driver which sits on top of the FUSE transport. Make
sure that both linux-mtd@ and linux-fsdevel@ are CC'ed on patches such
that MTD and FUSE related aspects of changes can be reviewed.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6626e026deea..1bb8c7e90f99 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19186,6 +19186,13 @@ L:	linux-usb@vger.kernel.org
 S:	Maintained
 F:	drivers/usb/musb/
 
+MUSE: MTD IN USERSPACE DRIVER
+M:	Richard Weinberger <richard@nod.at>
+L:	linux-mtd@lists.infradead.org
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	drivers/mtd/muse.c
+
 MXL301RF MEDIA DRIVER
 M:	Akihiro Tsukada <tskd08@gmail.com>
 L:	linux-media@vger.kernel.org
-- 
2.55.0

