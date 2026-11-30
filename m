Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027240;
	b=KhU4F1UtKm8EnfcuVecFEsk/p/lTN9nDVyC7M2VuTTW8IfxxB9+YcQrJX9txLbDPrYtQ
	 xhm5Z0AkwEv5GP4B2jpMVf6YbCt+xCp3Qz4gjnV82D0WiYA6P9Kq0i5m7Ssx54wIXK96U
	 FA3ccbT6mOznQLd4nDK2LmslpLzVUmLEVIyzyUBL4qxO87Y8OuOCo/mSWS60zqDRMWKxv
	 U+0oIW+bpju9n32ia4i0OcpB5zUe6T5OR3lpo6nOOOEguQ+lVE+AKhcLg66fJ1jLJi1Fx
	 J5U5q40ZbagnFeUXOJXjIW1qywxf0Hqcxp+BJXXpCDsu9th2ta4JJ5gdrTUgRYZ8C+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NsGCpQBFoSXRA1Q2zjOug1wpwdX64nT/9tBCgPp0IeI=;
	b=pWcpX0IjqJXlKHh7EpmxyChQSTVYFON3O8OqeiBMXimGRkvVBN/q1eHzgp1hCMB2hnpT
	 nQmcKjeeL5d/ZObKiVUBbvfBL93iVhyyu327unURu9ClULsDwnwCq8LI/pRTROTW3hmYF
	 shrxmH4kb9dKXr/YI5Ip44z9MO5neA5cCl9MNHDCrnkyeBlv0saDhALyF5tvhZGshqo7z
	 ll1uMXvnlokV2ZI9ZUhm+8JRI/O0kUMGAPxZv3qihGdISP15rXoBcDxELX5jFZg6Dacl4
	 GE52aMErkZTtak/G8W/PIXJ0wXs6HwZPrhgrdmZBJpPB/43aH1HuVkFY9DPN84e+ejA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgoWamee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46999606A32F;
	Mon, 30 Nov 2026 08:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgoWamee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446511F00898;
	Mon, 30 Nov 2026 08:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027239;
	bh=NsGCpQBFoSXRA1Q2zjOug1wpwdX64nT/9tBCgPp0IeI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VgoWamee4fFGCKKz9C+X0ldahEupvJZND+dyTpn0UDNF3Ih343po6OW0O3Rh6lK7z
	 uOL+PP8YJktUBnxJRzthO/N/SAHfmD1k7ce4i+O0Gl2UUcLHUUA2fg3+UYNX4x2rxQ
	 5S8dOuNs4ekBzKfJI3HhU4yMJAVhIpPJJ/CSY6Be8e3sAplUzed14qn8PaVY09lSCu
	 edSay2NWI/iorGiTRZS8pUTPIDvveBna59muYvn0j1bTFr0CKr1RUkhf2XnuBOL4se
	 uR29YwlmZz25bK+k4KBydcnjCN1SknFQ7FLKijzG1/rWn3HdHz57MSO4Qv8+2newOK
	 kXtGQvgoL/blA==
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
Subject: [PATCH 07/10] mtd: Add MTD_MUSE flag
Date: Mon, 30 Nov 2026 09:26:30 +0100
Message-ID: <20261130082634.2750846-8-rw@kernel.org>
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

This flag is set if an MTD is implemented in userspace using MUSE.

Signed-off-by: Richard Weinberger <richard@nod.at>
---
 include/uapi/mtd/mtd-abi.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/mtd/mtd-abi.h b/include/uapi/mtd/mtd-abi.h
index 714d55b49d2a..f72d07387b5e 100644
--- a/include/uapi/mtd/mtd-abi.h
+++ b/include/uapi/mtd/mtd-abi.h
@@ -152,6 +152,7 @@ struct mtd_read_req {
 #define MTD_NO_ERASE		0x1000	/* No erase necessary */
 #define MTD_POWERUP_LOCK	0x2000	/* Always locked after reset */
 #define MTD_SLC_ON_MLC_EMULATION 0x4000	/* Emulate SLC behavior on MLC NANDs */
+#define MTD_MUSE		0x8000	/* This MTD is implemented in userspace */
 
 /* Some common devices / combinations of capabilities */
 #define MTD_CAP_ROM		0
-- 
2.55.0

