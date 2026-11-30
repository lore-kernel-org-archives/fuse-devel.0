Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022023;
	b=WMvQL3kSi5Z5Jk3sHDJcrQbidE557QnbIRFvzpnHUuuNndVILPpvHS/j4R0y99Ajtf8e
	 dDDzmfqQJtEHN7wGzvladOVr8kB1RwD3B21ru3VV5o7Iqw5gBSoEAUZkwNY1fVZsw70Nf
	 9gvDbVPyz+2Gj4jslipje87m4+pWerYc6Eaxk5qXV98DJaUy2FJPLrONdPPVP/Or8zhp6
	 uoa27VihEBY/HThlVzsLIfGZ8NHga7iH1wgfbeOgvJYXTqw+OxGboS9zw+zK5DW7l1mgP
	 BklrBrVB/1Ll0//EynetfnMYsPxLFGfQ5PAyR9StbiUlcP+tqzL8uyabvZE+iq64d2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022023;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=R7ldHWrGxX0twi9wHdgUhSonXziSGMUWcod57Qi3Drs=;
	b=QcJ+N2fWSpiYd89qh+4s2T6kXGNX9SKYPjaeaLWLcBkbRRu+Ux1ywTpKPZ3rwzBPIrea
	 SMVW82aJD6ZSxItcy01M/e3dmDrg4vk8UYa9f7wJXDue1qpJnQo336D9uyvecQMNiTuw6
	 CkXPWLTjblKZzG1FKvDAxlZRPlh3jwm978P/nofjcqEzqvnVduH4C7rCYdexDxt1tw5Ip
	 H9/W2O9AjL3kVuQOX5m1tR5PZ7oiKIUWNyqko0bBwICtPW6qMjNJOYb+AF2WmSDSQdHh9
	 rKY6K3M9wLWGq6hmXzaaskWsry77T9GIdgHQA+AsxhEKFhPsssxhAMwlFM9wBCGseeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Ma6ubo5l;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D6A606A320
	for <fuse-devel@lists.linux.dev>; Mon, 30 Nov 2026 07:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D6A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Ma6ubo5l
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=R7ldHWrGxX0twi9wHdgUhSonXziSGMUWcod57Qi3Drs=;
	b=Ma6ubo5ly2913LKd5W5Vx61zl36tvp9FVLMl/uRcGbRiGfQWES4oHF/V8VSFaaMRfaIvs6GhB
	DSNsKKOFu2s+NU8L7GjTK5pFB0GaAHEqjxtqo/m4B9JpbvEzo7S/wr1Nahio9e5Zi81y85Wt2wo
	AF3DFRo9KjV37K/ZZLZqut0=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jdFJ56Fs4z12LGG;
	Mon, 30 Nov 2026 14:59:33 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 28F4840575;
	Mon, 30 Nov 2026 15:00:19 +0800 (CST)
Received: from [10.173.98.163] (10.173.98.163) by
 whupemk100004.china.huawei.com (7.152.185.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 15:00:18 +0800
Subject: Re: [PATCH] fuse: let memory-failure remove poisoned page-cache
 folios
To: Kurt Lin <lylin1023@gmail.com>, Andrew Morton <akpm@linux-foundation.org>
CC: Naoya Horiguchi <nao.horiguchi@gmail.com>, <fuse-devel@lists.linux.dev>,
	Miklos Szeredi <miklos@szeredi.hu>
References: <82801b542ac4481a85ec2c869294ca28.1@linux-foundation.org>
 <20261128183622.2993355-1-lylin1023@gmail.com>
From: Miaohe Lin <linmiaohe@huawei.com>
Message-ID: <98c1634a-5fa9-c1a9-628d-fc8f4d316eaa@huawei.com>
Date: Mon, 30 Nov 2026 15:00:17 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.0
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261128183622.2993355-1-lylin1023@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100004.china.huawei.com (7.152.185.74)

On 2026/11/29 2:36, Kurt Lin wrote:
> On Fri, 27 Nov 2026 22:30:14 -0800, Andrew Morton wrote:
>> Tested on x86_64 under QEMU with a minimal /dev/fuse server and simulated
>> poison (MADV_HWPOISON), with and without the writeback cache and with
>> FOPEN_NOFLUSH.  The memory-failure selftest then passes 40 of 40 runs on
>> FUSE.  Not tested: virtiofs, DAX, a real memory error.
> 
> Tested on virtiofs, without DAX, in a virtme-ng guest, using the
> memory-failure selftest's hard dirty_pagecache case (MADV_HWPOISON).
> Both kernels are mm-new 87cdbd9bd631, one with only this patch
> reverted, 21 runs each:
> 
>   kernel                     recovery action for dirty LRU page
>   87cdbd9bd631 + revert      Failed (after "Failed to invalidate")
>   87cdbd9bd631               Recovered
> 
> On ext4 both kernels report Recovered. With the patch, the
> memory-failure selftest from mm-unstable also passes 50 of 50 runs
> from virtiofs. DAX and a real memory error are still not tested.
> 
> Tested with the help of an AI coding assistant.
> 
> Tested-by: Kurt Lin <lylin1023@gmail.com>

Thanks both. This patch looks good to me.

Reviewed-by: Miaohe Lin <linmiaohe@huawei.com>

Thanks.
.
