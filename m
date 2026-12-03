Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312033;
	b=3AMRD6OOF0HDdgeKEzsgzkuNhkXbhPSbHGji3PJG0ZtZf9uMKQKr2Y5rstWlqJJ4OV40
	 AqZ9BL5Epc5jaHLtjOdHIpUY/shni7N1Mq/hXQaPnC6GAqrlfzsg79LGYKAYw6GuZmNf7
	 EBHL9SftNYMGYbg3y7BWAOEOB4PdANycbrAxakhgEpQ7zZTwQLP6HtWy4T6iUMIITMRvE
	 f6v4kSQqTLCQ96ECXSoy+NCv3Lu3aBFF9HprNrivPx/wAUMGh+YDfUlAkkSR+iTNqWVa9
	 Mow1a1qX0jk4hH93rVwx2QnFEY72oXXD84q3vvuK6To38/f0AKuI26xCpOyVlXaslJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ei3PmKLAGiJ6MfQg8RVc1XzK3qbnXofQ3vkkDwa8lc8=;
	b=xnB22W2NOc4KHD7Ncw2op1zCdoh36o4cNePgxuPV4qci+nPfXOXevFVkqqF5bXGW+NM0
	 6KgxtaRyUXyEjDXztXaWWm/Xt9obSB1Wfy0N7PHNz41HHGh7rIUTFLk/R6RfSTqVT+/fh
	 Ff1x3cf7nGfwE9/a8xJ7kEF4sSemvdcMvvycrp2I4VGTWcSwGt3cS0HB0XtBm4pNiKTCF
	 lZ9sK0kdKji2BmcZTUsKfQ+oRVUhcruJH8/BwULGnTEk8shADpe4UXUVO7ffQTPD57jKf
	 VS936efjNQA96YyrP8Vj9XU1NlTf5lcH7i52GY9j0zT50rB4gjHbRl55DjyiubVugZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=E12AJKt0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=heiwUvYi;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5098606A32C
	for <fuse-devel@lists.linux.dev>; Thu,  3 Dec 2026 15:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5098606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=E12AJKt0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=heiwUvYi
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 00CF01D00149
	for <fuse-devel@lists.linux.dev>; Thu,  3 Dec 2026 10:33:51 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 10:33:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796312031;
	 x=1796398431; bh=Ei3PmKLAGiJ6MfQg8RVc1XzK3qbnXofQ3vkkDwa8lc8=; b=
	E12AJKt08311tGtHHe1Wtav471FBi8hJ1Njq9KfmYM1JNL+F4bZ7o35T4AsSDbzB
	nmVzonI9wXkQ5emnxEejI/ClR23MxQtrcUibGEqERbu1uapFNHSqvmQleeykvbsw
	8xdKkhnMPteR/lGa3nihvXncYukE2w8YOM3AX1wBUJU5vuRTgsgEMPXRV7kWFvvO
	cnQIvp+mEQVOPBnb+mARpey93wNV9WnArbScPWTo0OBdyP3UXuEr96CZ6ynMEsaR
	msV0kBpHi0Gt+c6fHNOuFwUwsLWtgy4T8j7lQx3kgyY489+DFXab1kLcEwmU90jg
	d9lDMe3j+wghVQJ/wz+FXg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796312031; x=
	1796398431; bh=Ei3PmKLAGiJ6MfQg8RVc1XzK3qbnXofQ3vkkDwa8lc8=; b=h
	eiwUvYifn0Tk0hLwsVw0mng3CYoAa5Gg9NiNGJSESzYc4f6g9xTHK/XmiiyOYhTE
	7+bx/702C63rttwTfjwAfCwtPMsegUfy6y06CZ5h7J5qW31uOxfEwmt1lWddElBq
	AAJ09W8POaWOIkPW9BW38a1BX59kmB2iO+QEQc4EGfLRFFn48sUD76MBhuQzZB+A
	MzIw5NxHVqOJSxpuk8k4oUCh9Y+R6aW1zmgzPGpOqzFnOfmMR8qRATQPs9NSYZ3e
	k0pgcOJJwmbNA+QcVlolm1KGXTFPxotwkrbdRqyHnP4r5s9Cyrnn5JtmmZVCC+nS
	gykc9v4opl0a3vhzditSQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312031; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:AMpIU+Q7Sg6m/95YTXlQutIYVFNVI7O1FixPLJ6ZH9/Revq
	uuQn/fSQvKHrWOwuwyUqR3DgXvenC/8fdRI4gVqHH9lpgU4+t10Um8T7FpLLkcnF
	d/DMS2cZAUNSL3S8Ym8qMrlWD1r1n23iI6aQUFwbliTWJHrHpCRJYxA7shZ9fEx3
	RrdkI8DgV+0mQ+8PFOk+Ad6w1T2CNV0aSEFknElpvX6t//gALomMi2f24o1Ahn1h
	MNo/enVTSJQyveqanrKUB+zLbyEanWZWMqXGFCmm0KARb/pdVTowMV6BLAsrY99x
	Xgks9fKdVjsxA8tWxMqR/upRuJ24JALCaS7LKEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:JN+GFoflmpGmkRGdItETzhpoNnovTamJ1/6mK9yQjLI=:nFEEBtlvfrYXM3SkBaveLNL33XLyXhHHNOs5oPZznTA=;
X-ME-Sender: <xms:3osRa4Y_7TV49NPZoIl2-bzEBZ89RNuMet0MtN9rF6u4uNeI-p2E_g>
    <xme:3osRa2dxExFcQzEjLTieV4E917NpJ00Z1gtMWt1odVz3RwghXBtrXSLcZLDfkPHTl
    zWFAAkbT0sK4w6eiSqhhuA82iWbaeY0sOFz6F9kN75J9VTF4nVF7Q>
X-ME-Received: <xmr:3osRa9mqO_ag68sDHH_BJNN0zpps0pi5aFuo5rvDqifRr8p8bYSiCw23XM4Ds65i-gUPKv1rjeqpyBMZex8wBRqvOIYC8zolyu3e4bEYw2QOtpPP0A>
X-ME-Proxy-Cause: dmFkZTGmdBQ6WnSVSpyLa/BWXS7gZB44Kb1Ljd8JZeI3SHqbQp6yLHMnRSAZCt/3HjvMGm
    x4Rq8+g91gwJCxztTqmdOnJndsCizuu6R00uYZxSN9o+1LYYOqddRnUUoMxz7v2kKbQgKb
    nQKe+5+a4hUYgUh3utmqUFyzok044WPoS8R0VblMbtg6MIVEBuBiIK4vDds7j6c50S9tKH
    nF2GW2vCe4RYAtVu0d57FV3PiqUng8T8XgWt2f6U/28r4M6FfQgQRiLc+rSbZSUEblCzyB
    zCo1DqXAfiPHs0B2oHsel+Nie8WOCaTXmucsC0PE+jCG6x81MNWjgVYWKEzit6nQs4Y3i3
    +6zYdjQZl8byHLle8yu4UzKLiwtaTMc5d6AUPy+ltaiMKeex6+E4BPYvFs8YRvPsKnNI6O
    XJubPwJ25Q5QIFzRV2QSaZAjXm2hehpXPigwQ9uKNaQ9jmhGPRJTGx1shGi/hW8GjAQV4c
    S0r8Jw/rqrP56iBXY+lRXJZqJRS5iW/RZoKMz/dNAbrF0jUxJzm6xPBVPkBzOZCspnJyLv
    zN4aGzMi2qyghKgpzHFJq5DGImBVALAOtqDz5bH3NJTxEbEhWy67owoIyVT06ij7dNWw5V
    xWKM0HsVFO6u5N2iaIWX2QuB1QPPQ7TrUDGsi3EIMz1Q8hvlriXwjx9ypfwQ
X-ME-Proxy: <xmx:3osRa-0r9fkISHb4ItM4iDQPtzQC7h5nSNYwb-8tO350mUFNt3Gccg>
    <xmx:3osRa-cKF0vJZcBejnIlNYiJTcHU6L114U12PjMe0gsGG0AJcpkbGQ>
    <xmx:3osRawY_Ac7oDJBXLVTdLW-XTeTZn4RDTCwz-VhEKRyi7WL9wRLpaA>
    <xmx:3osRa7H7Kaz84V-shi0t2N5BF_dYayVx_ndVq8VKZgyYiO-chEDJcw>
    <xmx:34sRa7R7Ye42q458YQs6k4gTte9xlXlYmtedsLbARcV88MOxiGZhUzcl>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:33:49 -0500 (EST)
Message-ID: <ac4c08e9-f348-47d5-966a-af84a381391c@bsbernd.com>
Date: Thu, 3 Dec 2026 16:33:47 +0100
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 0/3] fuse: atomic open
To: Jimmy Zuber <jamz@amazon.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org,
 Shuah Khan <shuah@kernel.org>, Jim Harris <jiharris@nvidia.com>,
 Horst Birthelmer <horst@birthelmer.de>, Luis Henriques <luis@igalia.com>,
 NeilBrown <neil@brown.name>, Joanne Koong <joannelkoong@gmail.com>
References: <20261121001608.996811-1-jamz@amazon.com>
 <20261203152711.4058852-1-jamz@amazon.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261203152711.4058852-1-jamz@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/3/26 16:27, Jimmy Zuber wrote:
> Hi Miklos,
> 
> Friendly ping on this series. I've iterated based on Bernd's feedback to
> add dedicated types and a more extensible reply format. I'm hoping this
> shape can enable a richer create/open capability without depending on
> full compounds. We ought to be able to extend this operation rather than
> adding many new operations or flags in the future. Also happy to rebase
> if desired.

Review comes today, sorry for the delay. Do you happen to have a libfuse
patch?


Thanks,
Bernd
