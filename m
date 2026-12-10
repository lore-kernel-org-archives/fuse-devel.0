Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899621;
	b=GEj1OujVcQyiYjlen9zruj8OY1ttdXIBJt6mg3elFrof6bW6r4Idqqcy12NDbGRF/6TD
	 T9t04WXI34TH+ybadhArDIk7Io9tZv16Hcx6Tn0eEBgtbUcqcURrsLlwM2GEetDmwFLX1
	 Jgc5TuU9aHuPqyYj88nSLZ7LMxk8VxVvXYrEjU/zQzkruqyLJQP/cwPDJWwY6In2UbMu6
	 oVkDJ2TaADs7hDPUMABI3O1cLw04wDUz60M7zb5e1ojePUpobZkI5gi/VnK8yY7Qwv+Bi
	 Zn0mazsqBIZo+L4Q/5pQ4U0iknCN2libLtnVl5MwNHN9w458EcXLFWQZhwnP3BVvvxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
	b=dIc4Mzin6mLlOAn9oE5tZT9WXJcyqiHWfh1SkMG3YN7k9Qg+fcz1b05UW8vk9P6aU1rV
	 YccOmLritPWS8YMrcMer5V+HW0Ogss1odVD5rrORUiW8syNZSDGLLNsXktFO+997nQAsl
	 LLL8w8wP81PtQ6lwC5hXoNRlRGvN2EDiZe26YtLICjjxnoxwtP+YPh8uG1krcXpD4rfa6
	 y5U5NmKhNJPtdS1bp+Efcfg+nvS3TDeMnQgK7L/zJ0HD5BcARQGnQm/bAt3iWAEeaYgUA
	 2VD4E+6ytKTb1t7BVrV0Rqd4iJ7EcRbF+ajSpkdgUr8sRWDu1rdAg09I4450Ie/040Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxuTSkQw;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F35F606A325
	for <fuse-devel@lists.linux.dev>; Thu, 10 Dec 2026 10:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F35F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxuTSkQw
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdece95eca4so908814a12.1
        for <fuse-devel@lists.linux.dev>; Thu, 10 Dec 2026 02:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899620; x=1797504420; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=LxuTSkQwsNL3p0LF4nMFpLrrMCO+b36YycLwLNx5WNFx8KZg7LFeNPh/ICKDnQ2TnO
         iczoAauKoZu6MhaxBxEImOJBEI3NVWN/gg0j/KOpx/5H51M7tGQa0rgusRSiR/Ziw5xy
         GywooBtATPwE6UBpUQtD8adi//pOig62ChcfBSNZQcvHazO9maXJmQb/SCF/FJ5E4+yu
         BTN9Id0vf/5qbV5BDiMYFjsJ3Ahy17nMUxdHEfSMpyZLlzDevSvvPUeZtIVCpIIH73f1
         KLfDjuyBcatq5hlD3phxzT+3VMrBw4Tig87DdKVkrZ7WFBVPjmUl34XtkrfihWvEd7kv
         mBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899620; x=1797504420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=bsd6YhB1Bjbj+uueXC2I62ylXd0alIEb+182988o7QLkS3fU8LclalYFRsWEsUbpKl
         FgPPQazsdLUoWFMgeVn0fB1m0wvmWR070kfPwK0vHBFUogfMzgJeYFUyTiknYgzTgKCE
         T5I/0MlIXdnU3SaQHSq22nuYFHZwdvwjAxSoXKEchfE8jp1m+30cEtbEqlYsrAGSPuXn
         agb6Eiy0SG/yPcDyapICdi8IqZ+eVnyHxVZ3BFtjbTKKTc5+Y9tSkkxjsOtlwXzn/yZB
         Ycl8CCTIHDhS/gea4DknZ5BzNLs29iOtnFGP0lqylXjyB1Sl+pcG5vMCcwq/RlC1tg/y
         UmeQ==
X-Forwarded-Encrypted: i=1; AL+hErEVxvtrB7wPaCnal0t8HO8vTIYJY2oLYAYwjXg+urgZu9Pd7OeagrHXYGhRce1juvVvn7Ksnoiq/TXy@lists.linux.dev
X-Gm-Message-State: AB4q+uH/W4uWOZIG/cfbfU7OKXl/uFM9q+XGYPiglxtXOEDkhT/f7bCx
	II9B74SFWWOIFjfb4eW9GFgMQX2kDvhTmbhG6pKGIWCUafBOppVGwgigeYnoHA6g
X-Gm-Gg: AZFdTZdHvumch4sKDp8UKdjzworiCY/r428Lo/O7KD9yJFNwzbBO2U4e8uZcBwc2/7Q
	NuZ000b1imw4CPWxoaOQF7DIY45xGrmM36Wo3Yh2ukz4cIC9Os2jnLcYnQVxZ2HlKEqJ7ShytIS
	UtjLj6sMkVXYedSkqeIkl09Ndu/tgACLXUCxf+3YUs4JXVWJrWshrH/OcPxBkoXe0dg8kUl5kI+
	9rCGDHGWotHlkd3u43Olp3pqoxJUynu3fUB0Pr4eD+J+XwFw7A+yQo/BBG0qAOeXd4fEYwd/bnK
	PbMUbijktb12fDMOVA1kTGxCzaFT2k+a67N9BacQ3SkQ9WQuNLnGU9ThPJcQeB4lEO65eTM0Ezp
	IKgXtZlF7VEcv471E4ZwCfpciIuR5Qtg90PPFgHvCPKxmxFlYqQ9lJLFJPiNfebx+1yM45SAiUU
	HCzJ3vnZHXWMFW79cI8LYgUoUtCB0+P2jQ47siwvf8MXqbcd0yZh8YXNtYE9WSGxRiB+PsWWfOi
	7uN4ZrXFo6ONS3BC2a/mJTy5M/SLvRLZF3H189sw36O4blIC+FqOI+dnDnd2ikEd/1IzeFY/Ju6
	nQMxZ8a1d9SlqGGCT7De1jQKbklU+ssvdfGreUPl2XHWpZzjCeS7jFNW6MrHlF275fwTn0D27XQ
	cWYfWpaR21p0HJEhD
X-Received: by 2002:a17:90b:562f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b86f596ff6mr5094674a91.19.1796899620027;
        Thu, 10 Dec 2026 02:47:00 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a055f9casm2932479a91.14.2026.12.10.02.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:46:59 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: David Crawshaw <david@exe.dev>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 18:46:20 +0800
Message-ID: <20261210104620.2316004-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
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

I ran v2 on v7.4-rc6 in QEMU (TCG, 2 CPUs) on x86_64 (q35) and ARM32
(ast2600-evb, Cortex-A7), with the same kernel config as for v1.

Passes out of 50 runs of write_extend_eof_test (v2 version) per kernel,
"base" being v7.4-rc6 without the series:

                                       x86_64          ARM32
                                       base   v2       base   v2
  extend_beside_writeback              0      50       0      50
  extend_beside_writeback_multipage    50     50       50     50
  each of the five older cases         50     50       50     50

None of these 200 runs hung. On the v1 kernel (not in the table),
extend_beside_writeback_multipage is terminated by the harness
timeout on both architectures (one run each) while the other cases
pass, so the new case does catch the v1 deadlock.

The big_writes reproducer from my v1 reply (two dirty pages, EOF in
page 1, sync_file_range() against pwrite() past EOF) now runs 5 of 5
runs of 15 s to the end on v2 on both architectures (about 10,400
writes per run on x86_64, 4,600 on ARM32); v1 hung there.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU

--
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
