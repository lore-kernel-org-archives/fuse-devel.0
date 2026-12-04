Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375572;
	b=0AyzwiLty0A0vIRwLrf0nrH9wzmql8k+PADEmO3wfP0sxnDBNUhvyuWopta1j4wEpR+D
	 avIU3HPAa8ZQgqCOG5uN/J1ht7g4QuL0gXbKrNcjds5/L74pwABNzyBINS1qOvv2eOMfL
	 ZdBaJp7fkU3c/mu7VIh/qTAw+XmLHtiuTZQ/s+RdFEZwwiNHXW9tokUAihGXyhe/TscVn
	 DIhunjxm+K5FZk5gWkFXIJAMDMS8j/uB4jKVRSnbke6n5BGI3lFra0RIdYeT5qVk+8DYo
	 5gfwx+FyJMYCU2EFBARQVpV3mkZyz2sFZFS+Db/j34bBerPuri+/obSjFbksMOSsLew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=HfsEMdOfx6MjYlBjsRX3BO8mvGOWY0FOUj7R4kTuWRg=;
	b=z84gkmzAM7I8ba/ArNUfyPJCkTRR6daYqO5og0afPkjfPCJ6npODcG+F5aGCTSPkP2+T
	 NQbXvBOkBzdZDlRY+N4D5z33p3FKhIWyiJOHL9Y5sMBF/N6JK/YSWPQ+8KGGgtsjXjnkh
	 J6ujePk2fW4idscXp0yQCsIiRwLU6AABZDuH1sp34S87WpXYaBkrlbbY2NL05WmVYPQwg
	 R1RCIFJrpMEOsXs2taymn+gOxXudfdo/epdbe+EsyiUpCQoufWxyb85VxmWbsNhqXqqpV
	 kL5WqIz5CcpNfX3mDtH4928aSO99dstIV5YcmprwRmU2s4pF1qyNg1uzWsBjGZgmIOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpzLQ2MA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE58606A32C
	for <fuse-devel@lists.linux.dev>; Fri,  4 Dec 2026 09:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE58606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YpzLQ2MA
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71af372c22cso90149eaf.1
        for <fuse-devel@lists.linux.dev>; Fri, 04 Dec 2026 01:12:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375571; cv=none;
        d=google.com; s=arc-20260327;
        b=j5lbQ+ymLTaW9+4LgJcPCkR9jKDIcCkX3OKpSbXHP/bFpTofeY0WFoex69iom6AhKV
         dgLPVc1cau95szF+flxYKnwt6/njRE9fr+lNbKqDGRWv3Ndzwju/C7GyJ5io9sZuPmNX
         ESiF/GZgI/S/ZvByOsqPo/VR7aRTz4UChv8x5iL6FTbTbQHy0z+SU4hIFA5JCjAOfC0M
         4wImHjgLw8EFZRkpPcc+PyelvCCcredo9ZJsbQWxNbUjWa21KrEoZlkvDsIr5+SFcxQK
         CgKm1BnraG+QTteoVYOhM2aWKAIsPzO3I9E88sg7wX04ZSz1P1voWb1PA0iJtuDYDqH0
         lH4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HfsEMdOfx6MjYlBjsRX3BO8mvGOWY0FOUj7R4kTuWRg=;
        fh=z4oyqITZJAhQ9doEQ3FEGFJucMaaDZO8xVpWDDoG/nQ=;
        b=d4ib+xmjjjkx4qDHPa7WNU+a1OF+nFXgCeGfSnoZ/KezOVZyas+WrJw3CMYRBkrfTy
         dnKx5HLVqTixLKmgc+rpEDcjZBTjshcpqPipAJKEBOKCdbszU7ett1EA9L/NixxTZwq+
         JxQMZvlPjs48EPc3nVmk37W3MOY0D0ZkE2+FRWXmBS45d9PqENihOkGGDJ/NcmZRssLa
         KudlyG3wAp0DTHJRQa1AKuoFKMZVygFs7oVa7NtMYdtOu0jNcqLaPckWijTQa25j6qjz
         QMLWIgQaXl442iB39fC4/k0pfTfg6PfTwt7tO2ZWpHSPs8zcVMdLCiR4wZ2vaOkgNBs8
         btxQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375571; x=1796980371; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HfsEMdOfx6MjYlBjsRX3BO8mvGOWY0FOUj7R4kTuWRg=;
        b=YpzLQ2MAteHkwGkdMa1NYm8hnO5f/NUGjF3JSeqe5yODUYXP7GVrmWP/S0hxdjvenB
         KJBA+1v2rlT68nnr9lbSr0VSpisI1Ky5A3dH6OxUji1Gnqu5p4Vx/aF3etuxZ0yd0IEM
         ijyvwPj2HOqVOGkl7q2ryx+WUdhWXLAePkMCKPPBrxAAZzuGauER0de0ZOMqD4sXvv3x
         esu663VuNch2tCpB+LHFTJpH0J04S8oWEL3WStn7VrAVr51TIbdV35s7EjQDN0OJqpq2
         SCdzntX1KpHx1RzkpUMcUJLlxmq8B4cIXghhcP4llnxaTa7iAzUirCC9Cjax9k9YFS8T
         WccQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375571; x=1796980371;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HfsEMdOfx6MjYlBjsRX3BO8mvGOWY0FOUj7R4kTuWRg=;
        b=iHl+VsQ7JlouEDatTAIW9T3mXE5B784BYK6u1fBUoBfcjJTG8JbGbFqK9+ev6q+ozE
         jZDhcmS96935CDbTVSblq3skvojV+pPC1P0zaEjBhB1sFsKFfdwhefhyWlKrN33MgI87
         RqFw8FYoixjzz2KXB/0ksYDSowPAuT2EdVtzDg5GWuayxj1TcfLRV37iG0IMwBmJ169/
         Gud9BzdpEVy5B1LVmEjzkN6gcfik1svR3SLE6FHnaGfl6NicEIItKwiXc9pv3q5Lwqnp
         PavQxjXnrl0QBl5X7/mpit+dybrDv7DGKEBil194PTheL4sg+673MfP8I5bG7aYWaSkm
         bSxg==
X-Gm-Message-State: APuU4Z9KTpLHk2Zi2IQ6TCNngNJAGjw7wMHjT2bSQjwpDvDSGfmjmU55
	tf5tW6slFbhLtXVHz+v1d3C1mpKyRhwn8+nwwhYap5zZWCb/mDrfWXqRU3B231TNEBn0B4dMvsN
	3cjUShq7Lw8PKR5+R1+BKw6qlyiIgxuo=
X-Gm-Gg: AZFdTZdmZVC0y5wSjkUWNX82UfpAQ36R3tFPUVPmMXkwGYIkkkpAKnwQ83xg/aselnp
	OeOTFvtHmOc7yOb1Y8MDPgzYjkdPdImmDYxSQAQCr6oe703FCx4tsLVHgByRHmAmt6tVJgi3zre
	a2+SFcK74KvMkV/OOnRevF227q0VpvjSeoksH0ARMWYpnXhQM1/RRey6z62NtdA29pSPN5bAMx2
	kHa2lWSQpHhHv1IVvXCL2pF/QH61avpYlpzIlP6g+XmpX11bSBycWBTWA+BYycQN+1J9SkXxioG
	g46uXlCFktNCxFHf7hIuS0FvOA3/CapohA9BJrgeR1c5KNMcB3jgO/czucmQ7nSgn+ZmBMvcfX9
	vD0jyYrFhZHPx0BXPvICY9CbtyKSeWmTv5oa2Ym8gHt5DYPzLO/C0Bv5Yinq/lW1q9OcsjrzPwP
	esHRAlg3B5mo17Il461xwa1YnQset/hwPcX8u0OfPyLPng5ODY8nda
X-Received: by 2002:a05:6820:c5d3:10b0:6f8:2e98:cfe3 with SMTP id
 006d021491bc7-71bf1ad12e4mr786559eaf.10.1796375571183; Fri, 04 Dec 2026
 01:12:51 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261103080846.55656-1-dennylin0707@gmail.com>
In-Reply-To: <20261103080846.55656-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 01:12:40 -0800
X-Gm-Features: Aa3M54rErx7txE_Frm8Jfhy7SgDZvJxl8I2wouIC9O9q8K4AwXdQH-mpyn-VqwA
Message-ID: <CAGEkeHdJRE7i2vkZ-TVZWuaX58D7k0BN7UnFN_EeDEfZr6O0-w@mail.gmail.com>
Subject: Re: [PATCH] fuse: clear the old EOF tail when copying past EOF
To: miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, shawnq1@163.com, 
	jamz@amazon.com
Content-Type: text/plain; charset="UTF-8"

On Tue, Nov 3, 2026 at 12:08 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> __fuse_copy_file_range() invalidates the copied range before updating the
> destination size, but does not clear the tail of the old EOF page.

This was fixed in mainline by 9b82a8aed794 ("fuse: zero the partial EOF
page in copy_file_range()"), so this patch can be dropped.

Thanks,
Hungyu
