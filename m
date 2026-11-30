Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074197;
	b=tUn8/2uZ7jbGBg2Hs+WUGZxOht7exka3A/EQH7amPfb14zTs00yHEpclLDb+IJve4vbh
	 MdOY9gitggwLrQMtHzxkM9kNux6rGvI6IG/G9yeL5jSdvB/62kt5NcsLkamX9/DlEAZP6
	 NvvX3GbD2lLbh0cCrphRbC2Yc/dcOTLW0qoGqFkTB3tpGxBTYvfQDfp3SqKxHGGnH3C7Q
	 Lf4XO3gThwiVwJhlsvO9GbEOhKjCQC6v/d/3N7hSW2Y4TXbIS5r3pqaWgoFmo66xOZ9V8
	 vyBxPt5p5M5Df4phaf3YU6upyeZ7cXU4iOi5oriGZeiigKYWMjRuEs82zBpjDbAtSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074197;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=ZaVXsg+nculDUG/IfzPH9bbdZyUOZ+5hZSPdROlcFUM=;
	b=hiDX7tRO1d1Y11g4g7Nna5OLfp9ZCkoFBfW4zExJyb/3GW6qwUPG+hW4MoneV7Jw0Cr8
	 B/vQFzxYEMW2P+riMLtTdIIAoQhtNaGoNU2oqs9OloTIxAYdll5vK0+41vRi5FfEQ0XQN
	 ZIRJzCqrykolvboOnfQxGsh0qD/mMYjIgTsowSMt7mwYYsOcERs5mmeUCPXpRsL6WF3v3
	 ShFkFTN0VmH5vyZUZu/8GkjfOH4jirGbiJyQe2DYj+Dd2+wqWAB5LHkF53G6QCt7xUSEg
	 YQ2baGagK+cIQLNMXAWAaNtGlg2wYtHiwweCKKgpH8PzzCdlFItCR2sf0fpGYGe8LTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=u4Z8Y8oy;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=LFQDPAd+;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A125606A333
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 21:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A125606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=u4Z8Y8oy;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=LFQDPAd+
DKIM-Signature: a=rsa-sha256; b=u4Z8Y8oyqX6LBsWflg2CQXR8Rx26xLmJxqCVSWB+qWgNMFe7ezeA24vzBogQfzmbUOIzo1thsSkipGfMimD4A/hxxsc3JK/Yne8KHI12GtsE1k1/zdgzVLWnH1tpracxr8LO6KzjcbgwDQPCxjdauF2kAwq7yG1V2pjNVHljS6ZyyHzL48PLjqBbC99zWeXNHf29iLgYYHyZXgMTCt5NX40f6bJGkVS0cnUZSgjIuwvtETsqodC9nLJ7YlnRhrStFSBNCd3Wp6yeEhKI2PMaC9XJbwvVtUNR2mzg4m3/965fNFTJYseYvFyT7xD1jbV96Fu3QxMhrlogsyyjbziwJA==; s=purelymail3; d=atomlin.com; v=1; bh=ZaVXsg+nculDUG/IfzPH9bbdZyUOZ+5hZSPdROlcFUM=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=LFQDPAd+M1fZYZHjt4xRmGZzc4TUmFdLdv6H2XDf1l6WChaRVzcG9AH+sPaojAwF1oUAO2J0iym54/RKujx+4Jw5YSYsMkmCmNtldd+OHBU1ehgrh3xn32Ot53xDcYL3oM3IaQIUtfKq6a7GQLj44MMgV4GI2k1RrFMEWzE7t9RcPmFvxhF2XqbSQMPpszN+A1fTrre8mChc31UBTJslhvAvpRYHG83jFdjwH+13AwpuedwMrQ9czgGmFazqt27mwUD33rm3klAbZwUXQaOYCKzr0oGhSSLWAiNgpCXsI6W9iZlWCuZYh1LCv8VhyiygU1/20XW/FBT1Kuu2pSwOcw==; s=purelymail3; d=purelymail.com; v=1; bh=ZaVXsg+nculDUG/IfzPH9bbdZyUOZ+5hZSPdROlcFUM=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: fuse-devel@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -419163551;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 21:28:31 +0000 (UTC)
From: Aaron Tomlin <atomlin@atomlin.com>
To: axboe@kernel.dk,
	tglx@kernel.org,
	aacraid@microsemi.com,
	James.Bottomley@HansenPartnership.com,
	mkp@kernel.org,
	frederic@kernel.org,
	bigeasy@linutronix.de,
	gmaglione@redhat.com,
	vgoyal@redhat.com,
	stefanha@redhat.com,
	miklos@szeredi.hu
Cc: atomlin@atomlin.com,
	dwagner@suse.de,
	eperezma@redhat.com,
	tom.leiming@gmail.com,
	ionut.nechita@windriver.com,
	corbet@lwn.net,
	vincent.guittot@linaro.org,
	mingo@redhat.com,
	peterz@infradead.org,
	radu@rendec.net,
	akpm@linux-foundation.org,
	steve@abita.co,
	sean@ashe.io,
	chjohnst@gmail.com,
	neelx@suse.com,
	mproche@gmail.com,
	nick.lange@gmail.com,
	marco.crivellari@suse.com,
	rishil1999@outlook.com,
	linux-doc@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v18 1/9] scsi: aacraid: use block layer helpers to calculate num of queues
Date: Mon, 30 Nov 2026 16:28:04 -0500
Message-ID: <20261130212830.373057-2-atomlin@atomlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130212830.373057-1-atomlin@atomlin.com>
References: <20261130212830.373057-1-atomlin@atomlin.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

From: Daniel Wagner <wagi@kernel.org>

The calculation of the upper limit for queues does not depend solely on
the number of online CPUs; for example, the isolcpus kernel
command-line option must also be considered.

To account for this, the block layer provides a helper function to
retrieve the maximum number of queues. Use it to set an appropriate
upper queue number limit.

This patch brings aacraid in line with the API migration initiated for
other SCSI drivers in commit 94970cfb5f10 ("scsi: use block layer
helpers to calculate num of queues").

Signed-off-by: Daniel Wagner <wagi@kernel.org>
Reviewed-by: Martin K. Petersen <martin.petersen@oracle.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Acked-by: Frederic Weisbecker <frederic@kernel.org>
Acked-by: Marco Crivellari <marco.crivellari@suse.com>
Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
---
 drivers/scsi/aacraid/comminit.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/scsi/aacraid/comminit.c b/drivers/scsi/aacraid/commini=
t.c
index 9bd3f5b868bc..ec165b57182d 100644
--- a/drivers/scsi/aacraid/comminit.c
+++ b/drivers/scsi/aacraid/comminit.c
@@ -469,8 +469,7 @@ void aac_define_int_mode(struct aac_dev *dev)
 =09}
=20
 =09/* Don't bother allocating more MSI-X vectors than cpus */
-=09msi_count =3D min(dev->max_msix,
-=09=09(unsigned int)num_online_cpus());
+=09msi_count =3D blk_mq_num_online_queues(dev->max_msix);
=20
 =09dev->max_msix =3D msi_count;
=20
--=20
2.55.0

