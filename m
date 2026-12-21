Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864522;
	b=bV7dQRylSlGLcYLTz5lYl/PXVQY7d7FPGd5ec5bmVflUgGA/k6HmblnlUIbXsSWW5iGL
	 LzPswrt4nh+NVFEDl5NZLnZ8ds1ayE0R5BPemM+/lmcovzj9moQ3Pi8uw/13B7rUGrwNz
	 0UffGUskL/9cH/l9levtOZpCnoa2TYJKwHG1T2aOezhmyTkWVUsv7hRs8rA0sInAEJ7IW
	 9QiK1ioP9ltzKowlMNfkW5nOa6WnXfjAWsOFF/IBBOpPIXzjA5mrdZmGdSktHAttrtodP
	 mHnDnaKJn5y1OkvGwEnLtvDTcRnO72sJGZmLZx0yFWViA2mwIfHViXUxVujZCkM8elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
	b=uMHpkaeRfe+DGa6NwDwVmqiZh5GCJDaqCCLqOe+g7o1DKjFGyvx3Hja+TzJIGT959tsj
	 J+ApJS1EpjShojUGUzZ6gKsA/jFAKfzXyad1irXMMmL6jv7/dPaiXf63hfmYyLj84jvbq
	 dKi+l/VNXdmUNkI9z8ZKSsrmebB5nWHGun5dZmt7+nRpSNbef5uHdj3Jrlsx33pViexET
	 I9Mn+tMQxlMwl4ifcSEHuzqj2NUMRcCXjM/k3jS8lAYEWMU2gV4pa/8ScGQgpYVlkpk63
	 ws3lP0iAL1mJDtHdcP5p55qfN6nKkTDtPmVqyFBE055ZePwwqDn/hvda1k1337+VY+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CwQSIfL2;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36697606A681
	for <fuse-devel@lists.linux.dev>; Mon, 21 Dec 2026 14:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36697606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CwQSIfL2
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso40897805e9.1
        for <fuse-devel@lists.linux.dev>; Mon, 21 Dec 2026 06:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864521; x=1798469321; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
        b=CwQSIfL2SoM45RorWvV/xdWcmZZv344I3IGAp5XVlU68AW3ki3B+1pk3VXE9wTCuPs
         WojqYFp5PE8sSDyT3LJuGTh4+22PbWogu9y/Gs7S4mmDigzgS8m6suQ4+JzfUvnUQpCZ
         Grt/iBCI6AjEJ7CftGArTiKu+nqHGXZQjAHuU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864521; x=1798469321;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
        b=dzlMp5dtFL0HZa4uIbWI8PD2gQMBCTu3pHFQCGEuycPDHK72YAuNJbMFGY3qrqeslJ
         q92ds+tkhum2XK7541dWZ+VpBgGJhMRh+fCm1POzbATGSuyosCR6oOa7KjkPWkOKUy2N
         Vmzoo8Tkkr7EKwFwQEu2kebVdVxdp/HwH3HvIUu1nHV7SvCiz9VMdIFm67y3/aVQgbj2
         +Ypl2oj2IR8QvWfSYxDQOJIGr2njA4wBNNPIGGWJ3v00fRyXfG2ubuH1UWVCAGhsz55U
         dw7UcMXinvPsUkXwMBoB4LqLRLvBOkKO1363+GVFp1rLsyz7wnwRihY/etzcngpfSPwX
         VkfA==
X-Forwarded-Encrypted: i=1; AL+hErH79kBZLNC6d52vcEV/H8x1InbdQeX4b+PqKGp6qip6AYnoP5afnpdv2TipZdoptsSggPzJjeDCNLL8@lists.linux.dev
X-Gm-Message-State: AB4q+uEGjVMMl0ScVoOIY6sxhKO9CMqvWZ8SonkbsETZFMct1QPzfWsK
	eRwdsgWcPnb8kHNHh7abpH3zbn50iS8gekVMQzSqCiOCIOX671QuDZkTueUXC4upIwQ=
X-Gm-Gg: AZFdTZdIy1i1MVVEVBp2qrb9ogvj8TTxAKsGzWJKk9/9hfNsXaVlOuNPuTlQcBmGLyM
	kpveXGuy7p0zT/5+1SnwntcTKZH5ajO4WDzo+MY8tY4zhyabmUca00hCRuHQazkSFCoqvbL9s9x
	wGQbFIsbdPocZuY2da79+TJD3KNI55i0Ov9NTyBzNIbJ67CffPBdg+sNkAtkLK6j8RYB6W7tI2T
	qqYroKMnQnoGu7GCgPR+fN4IMzAUHPLK6sjKhWaVmiAlu48iQCwK05ml4KxdSYSfXl3ytEyBzY6
	0gRhR/JwcmtN0c+yalZDodTWtWJPzMtyhZZacd/Ip+Ksy2OYc1zL2f3hm3+HIB+FjPNzrM/tSQ/
	KNkrLI3XSAM4niIrt4UVX/vDvpNgRUYjqlWHNeO+cxFVA9ghT1t1lmsJAIewBaAcrWG0bvELDm2
	1wtIExYybTxC5iF9r55TYqg32/M6QDgqvPuz6wZDEDzoUSXz6x7eD0y+/znherk61qGcXYFh1l0
	1igM56yyca5Bkp5s7fhhAWH5023BysnLu7b9QEtJ4jxx9hV4uwTFG2CaaCVeGDVJx7gVdcE7P4n
	bS5uBO8fcK4VpYWYaImymNFW1hSYvyWGah/qnoOBHLl8UI+B/7O70415oWe7Sg3wD7dglvyut/U
	05wpGfPu50irXp2eTpW1sa9A8jjmojPl/nXRutqiDbLyOwLA0MY4O0CTJEND2/K7Wm5SQzx/+Xl
	VRz8F5xXExR3ATuGdMLVhAGN4gjK2ivVFZ9060cucXDBbfg1scovw0KRfizi3wi6bPeeeohtcdT
	yPi9c0CF21F8Up0Z4UkpYm5+O3kYCM=
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr105881735e9.26.1797864520602;
        Mon, 21 Dec 2026 06:48:40 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm260144255e9.2.2026.12.21.06.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:39 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:37 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: miklos@szeredi.hu, gmaglione@redhat.com, vgoyal@redhat.com,
	stefanha@redhat.com, eperezma@redhat.com,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	liwang@kylinos.cn, kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8RbuDZdUL012q@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <ayLhBzc-b5uZvNlj@chrisdown.name>
 <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Jiaming,

Jiaming Fan writes:
>How about splitting this into two patches?
>
>Keep the minimal fix for stable backports, and then unify the two paths in a follow-up patch.

Sure, that sounds good to me. I'll do it that way in v2.

Thanks!

Chris
