Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825251;
	b=hWXRMQna7470EsGlpstHpbVQaAUmfDhEj5mn99hB9tCmFMeXWCRFMTY6I7GGlD0RgnJq
	 i9d49+GqFwpHmXQQXFYh4UGcO8Iy+9BtIDd2+7o3DjFGNcMFk1CjtxcL+yObkqoMuvOJV
	 yo+ncyOv6oZY7FfDdnZbLMcLtH/ESm1P7ZHW1QElJXQBd3bHix91VP/hBbraDLfzC9Xxd
	 5ntFd0r3pP9X3wOkuctlXuU9e6CKJau/imLJhnylJ8bt7Bxju/yapZba3v4Ocg7rhfzOp
	 C9PPEJWo3KsYd+c2OQQA8Stqu5PVjZzZqZe+lyD4HF1vqkJOmgWsPvM70H6Hu8suaDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825251;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=e0E3YJdhVhMRGhaJVCovUf0WuYyRGcWVMAkicnT3Sjs=;
	b=cMbfa5dfmgs1+Hht79eDyN/sMqV3zT1P2ypAKRPhtQkDqZsebAa1DFylvBFqHxNRk/bb
	 LwLH9lTV7oXN8U6VtuxeGJewPVjhOESHEEr8NWFdt5QENrKDOD9zuY/AcBIFLXLRmWRtH
	 ZSPDYCGQObr3VMOtiWHdBIMP7Ln7HgpkT1MWzMlG3N7wSIw8drqdWdefWXh5DV0y10g/s
	 UiXdm50jD0YpGTzrm3m5PVGkFZSogL1fXrI91ndgqVO8VIxEmePQYTwpSnblHhWRB236l
	 ZS3sTs8L8mBBX7kpDVGjylArb3TkZMqAXbvStMg/YBvmoOmsHfwQZR096yHZFw36+/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=RNYzHnWM;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69347606A689
	for <fuse-devel@lists.linux.dev>; Wed,  9 Dec 2026 14:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69347606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=RNYzHnWM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796825251; x=1828361251;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=e0E3YJdhVhMRGhaJVCovUf0WuYyRGcWVMAkicnT3Sjs=;
  b=RNYzHnWMGwFEkuCAi3el2jcOIWzOVWPOD6EGEtDKCnx+BLd8Zhv7BGLp
   Ju862oU/H2RqdErCX+7zD/hblHfwlgBm55IHUAxG2twq8sPDYKjBY0pq+
   iT6nX5AT8Zem7FxpdJLGC2LJJRb96n6gAfhc+oNv/hK++g3Sak/pA62l4
   X2vDKJ5uJ06gzDoQNKAdLlOwwfV27Nq+x2+5kyGKqJKjr3w+IOA4h/dGI
   UpOasHvT1GkhJ3ZIWDFKLxMNZwGZAVQBunkOqHEzwz9SJbLdZAqEYBZZv
   tFITM4S3gGBNIw/D60bKPEreTUuqtecSI+wC4kUx9ckLZTpu942vxG22N
   Q==;
X-CSE-ConnectionGUID: fASG0sXETROC8wZPuCdz3Q==
X-CSE-MsgGUID: CsROaMArSJupQgOeq75LXg==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36454583"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:07:31 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:3559]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id edede4ca-521b-45f0-afd5-f15477044a4b; Wed, 9 Dec 2026 14:07:30 +0000 (UTC)
X-Farcaster-Flow-ID: edede4ca-521b-45f0-afd5-f15477044a4b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 14:07:30 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 14:07:29 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Jim Harris
	<jiharris@nvidia.com>, Horst Birthelmer <horst@birthelmer.de>, Luis Henriques
	<luis@igalia.com>, NeilBrown <neil@brown.name>, Joanne Koong
	<joannelkoong@gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
Date: Wed, 9 Dec 2026 14:07:18 +0000
Message-ID: <20261209140718.726721-1-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261121001608.996811-1-jamz@amazon.com>
References: <20261121001608.996811-1-jamz@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Miklos,

Bernd has reviewed all three patches. Would you like me to post a
rebased v10 with his feedback folded in? Let me know if there's anything
I can do.

Thank you!
Jimmy
