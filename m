Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564211;
	b=yMyrtBkLq9z5IWYVGdHAj5+WLtraHnrS4gwIsaLhtFFVEjX3aaeyMw0X/SnaAHrV4PdA
	 IYfjffQUJIm+1egIitnMrmRMcQ7iJIXW09vZholGP9+CAENUAVb3bEB4Jub7iakkxoy66
	 jeNTsi79T8yNHH6exM4aUgZ4RZsc4tnnbCIhNNwle4xA35kWkdMo3AV5kETB2RvZ7RggJ
	 REr7j+0MKBeE6D1XGJyVk6RQwsk9JVL0U152p/uKqcYYieDVxPGtmzJWRsIwN/SC1TLxs
	 i4W7iqxniwlICZG6s89XdyD5xqzddf2J+zVeVxD72khmearwUWzEM7TByrM3OCJ75rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=KzrLzG++z/pm4GaUtxTCIZDCKbviCLSAGogsfTWY6OE=;
	b=3DN3x/KS4WvYOEQgS34ecWUi+9PVEBPUYqO+xxskanSYksR+dGs+kVO93qeWuNBMIJsA
	 klAtRAwlf1WaqpOq0La2ZrSRGGnFtv4/OpmT+6PFdCPGtar/acHChzfD2QJ+KLU6Ddmoy
	 EolZ/erqxxWGvkLdsoYltqEhLjf8dH6Yp1pgRszKv/sv46kVeD/hE/zeewFCDuZrG8VL6
	 RaLzswC+fpNrg+Ns+vB/yVLdxGO/wr4jS1cd+4LWrDAX8NzzdPoC/FnP9G2jVLFmfWCef
	 L3Q3yfie5vL0LqVbXTDUW1kzyGrVS6dkHwY61ANB+sp3R+OmXXzFcLq2rfGxCBZT6Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qGRyEYs+;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D74606A31D
	for <fuse-devel@lists.linux.dev>; Fri, 18 Dec 2026 03:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qGRyEYs+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797564210; x=1829100210;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KzrLzG++z/pm4GaUtxTCIZDCKbviCLSAGogsfTWY6OE=;
  b=qGRyEYs+SBluOn6jt+Nr9Zm3EsC1+iT285XkEiV6p+MYQam517XDtGZ3
   tk8F2MZbeJ9LP4fGve+ZUNAK8fG4gyWyXWZvRtYpqEWlxkJl3v6hSyPAS
   8T9wt0f+tNFm39V+jW3RqI/PCppKjDk9wl8xQRevisLCKENiCKA9/tfRV
   VsjnhwKYShSe7sb54jkyndYAhSkogZCmtokbOkiekSrmNogtRheSegsH6
   CJcl6rVE0x0R8/PEpq5jh5d5y/thf9Qxzcgv8LRiRbjnX90tSYSrg/jX5
   sFBFAXg1KVYO+zFsFctaZBwAPISpMo+zWTmOMYlp2dA7GpOgclvFukVvp
   g==;
X-CSE-ConnectionGUID: Szp1etgnQwqbb0+jBLWiVg==
X-CSE-MsgGUID: cty05UyiSpKhNnhMt5hDvA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37057599"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:23:13 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:25229]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id dd986d78-8f82-448d-b1e8-0c94c448ff09; Fri, 18 Dec 2026 03:23:13 +0000 (UTC)
X-Farcaster-Flow-ID: dd986d78-8f82-448d-b1e8-0c94c448ff09
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 03:23:12 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 03:23:11 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Jim Harris
	<jiharris@nvidia.com>, Horst Birthelmer <horst@birthelmer.de>, Luis Henriques
	<luis@igalia.com>, NeilBrown <neil@brown.name>, Joanne Koong
	<joannelkoong@gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
Date: Fri, 18 Dec 2026 03:23:02 +0000
Message-ID: <20261218032302.1339779-1-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAJfpegs3VUTFMsARxOWCpoD2+RZjL9=SNerKnLCCkPBod5D9-g@mail.gmail.com>
References: <CAJfpegs3VUTFMsARxOWCpoD2+RZjL9=SNerKnLCCkPBod5D9-g@mail.gmail.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Miklos,

I prototyped FUSE_OPEN_ATOMIC on a network file system server (about
1.2 ms per round trip) and measured v9 on a 32-CPU client (Xeon
Sapphire Rapids), with the server's support switched off and on:

- Uncached open+close, 1 thread: 511 -> 616 ops/s, median latency
  1.94 -> 1.59 ms.
- Uncached open+close, 16 threads: 5598 -> 7089 ops/s, median latency
  2.69 -> 1.89 ms.
- O_CREAT open of an existing file, 16 threads: 5783 -> 8477 ops/s,
  median latency 2.68 -> 1.76 ms.
- O_CREAT|O_EXCL create, 1 thread: 168 -> 207 ops/s, median latency
  5.81 -> 4.57 ms.

Happy to share the harness and full results.

Thanks,
Jimmy
