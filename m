Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613487;
	b=OT7xnp6MAnDLcU/zAHDQDR1PEe5P59+J2wxFaxWpCsVHzeCiaCUtN9VgI+JYnvEXEUke
	 zmeCFHNXIRjGdJpqOb5gL2lFFehbd79bi0+avcnVRzKG6FBOmFUcoWeG2PRmW+xvm9Tfx
	 D2HwsucdetFQRgV40pCjCjXL/2VcGvAsve7Iv0PHnl7i3mlU4GMn1lah8oYbjJ1T73S0t
	 0U+W/viSWpbhwd0UkA05BHGvaFRwvqMpWvJuf6LtBtBryLZKUQ5AxSrSkIXGWT00KnvE1
	 B6nUNpFx7kPlBnCLS2rxN+YMwP7nG4G13YM4rsdSiRnY9szIyLmIUXaDjSYb/Zr9BuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613487;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=dr9b+sc9UfRrskWnEG/ULASu4qkV3HZRMJGQ4AaHZaQ=;
	b=bceiRrIABk3rtd4kX1hWfVeI6sHlSO+5X2MKacOjH/e0DCG3psHZAQ+BKWPVavk1cWnf
	 WFFnCgfVxxyJ5nEqv1iB/h6daarLEP3MFdHSRK7etuESVsll7t/Msy0AYsfM8rvfLr0BT
	 gBqu29mqAGVlUA7XsHqfhrbWhbgUfvNtoOjBU6GLUJ6l+oF0vaELHFN0XkdG2wPiIzKev
	 CHkP6M0ZZ+wRZpc6m7bLsTIWqbgTPkXh7MEP/8pFhQW8TZ2N9CEH9L89JXSSHV8v+l1T7
	 nrJrQTOTvJ6W+2ooeKDGrob9hj8NJ6tMeSP0W54PS0ZP4tCzh0imeL18vmxVvBq5lGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="jCagFI/l";
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEE9606A339
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 17:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEE9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jCagFI/l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797613486; x=1829149486;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=dr9b+sc9UfRrskWnEG/ULASu4qkV3HZRMJGQ4AaHZaQ=;
  b=jCagFI/levCjeUSguBxnPsvagZ+dq1kPLNHeBCxSpPfAxEG/J6QlVGHh
   OWIkSI0YA9Lr16ueJueHn+ZpxG/5+eISOtf9Pwzd+32jGk6gf5uoGehmj
   CIvtfR7NIyVJUQcmRVaCU7OZRcLSvMkCW46sGnlmBTdpCAXAxbOMnA/dv
   QZqN6K90YNPaZO/A9SiqYx1pm2VYzyU0+YphUDCaUFcPCso2WdTIiWNNV
   4RI3NK0s//KRqYhMf+BWqQBA7noVkVKtSjwuLmr5mIOdJ7hjtev+yjYIi
   jMIWKBDCRWfx3HVoWFdd6NaOrzAryHmY2Ex8wV6MpnXChb6wlET/PMLgW
   Q==;
X-CSE-ConnectionGUID: OUduFnJ9QISa9gMubHYm+g==
X-CSE-MsgGUID: +37yMjUzTo6QDGTCjB7AwA==
X-IronPort-AV: E=Sophos;i="6.29,113,1794873600"; 
   d="scan'208";a="36902899"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 17:04:46 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:8270]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id 720674aa-41f6-4b1c-a2b2-cfe8b8e7de7c; Fri, 18 Dec 2026 17:04:45 +0000 (UTC)
X-Farcaster-Flow-ID: 720674aa-41f6-4b1c-a2b2-cfe8b8e7de7c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 17:04:45 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 17:04:45 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>
Subject: [PATCH 0/2] selftests/fuse: fix the FUSE_OPEN_ATOMIC selftests
Date: Fri, 18 Dec 2026 17:04:33 +0000
Message-ID: <20261218170435.901059-1-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Two small fixes for the fuse selftests in for-next after the
FUSE_OPEN_ATOMIC series:

1. atomic_open_test.c was missing from the applied selftest commit, so
   the fuse selftests do not build. Add it as posted in v9.
2. write_extend_eof_test and writeback_short_write_test answer unknown
   requests with -EOPNOTSUPP. The kernel falls back from
   FUSE_OPEN_ATOMIC on -ENOSYS only, so all their tests fail. Answer
   with -ENOSYS.

Jimmy Zuber (2):
  selftests/fuse: add the missing FUSE_OPEN_ATOMIC test
  selftests/fuse: answer unhandled requests with -ENOSYS

 .../filesystems/fuse/atomic_open_test.c       | 920 ++++++++++++++++++
 .../filesystems/fuse/write_extend_eof_test.c  |   2 +-
 .../fuse/writeback_short_write_test.c         |   2 +-
 3 files changed, 922 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/fuse/atomic_open_test.c

-- 
2.50.1

