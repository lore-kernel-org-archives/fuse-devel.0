Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687126;
	b=hpa3F7p7AU671hh2hFdVWuhDlFgjlnGcWc/bVUU7lMqjdYkSqGgSPWUqfbOx54HapSEY
	 QuvXHQrnPrmRL8wUEqXAS4kdMVbyj7gs2wYPz2EsQCh1gxwpgqYxX3w+7ZqoIuxScRpfD
	 gPAYcKam8NWDHl9hHsJTg5vegTCZ202i0VIJKUaoXXPiDH4zL9mtYPaM/ieRz02FBCux9
	 0cxf228NI8ubsE5avPijnVNVlJA8AxGG9zDzLURrSl4boPaLrO8bnpCPEjpJKm6FhtgQT
	 GV+JFSbiiRZCLt9J/ly0iZ/qFtBWpUEpq3ycIX9F2OQB9Hb6VQLA+3g9Lhu0poOwsKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687126;
	h=DMARC-Filter:Received:Received:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Message-Id:In-Reply-To:References:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Session-Marker:
	 X-Session-ID:X-HE-Tag:X-HE-Meta;
	bh=hwVI7h4IhejcRkfUg+G4q5v0WFzfZJA8bcu5ynFT1hc=;
	b=yJDKC4qJvKrb1gyvNu/MXvxucrWI9CPrLcwVZ8bi0q+tNdg4rA0LRRu8j5jnTvCN8XlM
	 Hrks6JzssbGAlWvRaClJauKd4OqGvAmYFi7NWt2IIaiM4lfqUOjbOlDknyCYKQ7orGKh3
	 mac4w9KeOP00Z9Xte4kZAEi/mBTxMILoOGyNvmnXCHM0guA7djeouGjlbb5mBlZj4A0JQ
	 wdDJZl9IkOAJqihQ/qMedlp+4KM8cq+lvwxT0RrPzMsMuluV6glXrCjPp5K85wOLExiyX
	 JCIYdX3VSx9+f+eI3tIA69kpRrvwlvjyjT/mn9U/cG6isb0DKkN8+sLsjoBi3Q2PRFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=groves.net;
	spf=pass smtp.mailfrom=groves.net;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E30B606A32D
	for <fuse-devel@lists.linux.dev>; Mon,  7 Dec 2026 23:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E30B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=groves.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=groves.net
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 64A98C054F;
	Mon,  7 Dec 2026 23:45:24 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: john@groves.net) by omf05.hostedemail.com (Postfix) with ESMTPA id CD3CC2000E;
	Mon,  7 Dec 2026 23:45:22 +0000 (UTC)
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfauth.phl.internal (Postfix) with ESMTP id 5DE8AF4006B;
	Mon,  7 Dec 2026 18:45:22 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-09.internal (MEProxy); Mon, 07 Dec 2026 18:45:22 -0500
X-ME-Sender: <xms:EkUXa_46TfNjptOD9fbuoTwG6XyVTPKyzfdCxxEklwv3eM3RO-_7Dg>
    <xme:EkUXa_slmXzfkAIkXACFUGpIxx1K0BTdKar0LJbG7wIZp68Wpl6nt4YfA-oJW9fvc
    coQpeWvClH8Z2en8fU0sxw-H_CXKTpz_0Nd-f9OEKghZhwqUmfmF1s>
X-ME-Proxy-Cause: dmFkZTELlYyvNbRGWB5B5liCZoxpNqA/+udsJX5ODDAwPkOW+o7W1KIgKYQ1WizTctmKlm
    F0KEDAOWtilIkrir0vMlzlcAxhS3uOwbynNL8fPQKIzwkpgyLRPDoEiRHW5tLWaUnitYVF
    DOsH14oYlki4LqVAkGlbv/XtyWAg/owptzw9dpuS51Nqc3By759QXH04JOi1Vx3+db8+7A
    Bokk9fXta1jgKkXs2rtqVixnsMZgnqHHm/UWPSCxwX1MyJCi6OlDE5zH3Lc1d9shlf6DWz
    LmuXIVDxTK1l6r+htkV6MGAzEQtPd7m8mXI4P3EjrC3A0rHfreouWRluS3Z3SBc4jt0AZZ
    RRwzecci3SPvlWJkOEDgaxJAzSz6xrOJVzXdoNMKAmF4cEq6nygV42igiUC+0jbMjBxZbS
    0zonS6qMSazlbH3H+LhR5eNbQL9bLjkTpCd2mB3D+IsgXxFKlY4rREZhNKP5xIWrDWdxkJ
    B/b9IooWehoyxtOuSECEDytDhlfcWzbzYX6tyCFKYPtqPEqNARdtymAJt3Dfyll396hUfx
    OrR/u32PKFj5TFiv31BOW2JEe1uxxNiY9Z3FtS3/NLpf7fCiAVx+Lg3yD/EB5lbezh+3/o
    VsR0QUV5HlyVmmRSKL/zYTmYAZdWPoEi4mWQ379Mmp3+C7MD8JUBFiKjvvpg
X-ME-Proxy: <xmx:EkUXa6lddFcORgOxkTNNBaYos-AhIMucgTHjK_f2yD2jyUz0FBwA9g>
    <xmx:EkUXa_z_V9bl2hN8UqRgza0wf1SPbGbMtOCanIo4OJbKdporrysHXg>
    <xmx:EkUXawPkisGCvdpSx8y9c73-y6O9H9kRrt2Q6EGurq5JxhT1Sj6EKQ>
    <xmx:EkUXa7SyWZsRD5q9EJkngePjPy2IP46RdxZ6oETghRZhgKP9qKDD7w>
    <xmx:EkUXa2aBQ22_KucYHMN7rWOUMA1KnewxdGOSwZfUCVNWbJ-5hOBPCyKI>
Feedback-ID: i3a164872:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4172B700069; Mon,  7 Dec 2026 18:45:22 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 17:45:02 -0600
From: "John Groves" <john@groves.net>
To: "Miklos Szeredi" <mszeredi@redhat.com>,
 "fuse-devel@lists.linux.dev" <fuse-devel@lists.linux.dev>
Message-Id: <5308cb2c-3bc0-4001-a8f7-d05053b6ce5e@app.fastmail.com>
In-Reply-To: <20261207143846.1151497-1-mszeredi@redhat.com>
References: <20261207143846.1151497-1-mszeredi@redhat.com>
Subject: Re: [PATCH 0/4] fixes for dax/ext-map
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: CD3CC2000E
X-Stat-Signature: tj31xs4dr93sutxuorxgc59anxioxmb7
X-Session-Marker: 6A6F686E4067726F7665732E6E6574
X-Session-ID: U2FsdGVkX1+2+Pu35HM6U/EVbtBzBq26SgNc5uDaHxM=
X-HE-Tag: 1796687122-838364
X-HE-Meta: U2FsdGVkX18hI9GcGZ/KiHT0qqz6KCCGHbxfZ08XgxTHwV3g9ZMGoswnCOTvXOceQ3eyOcqs1ZUQuZPenKqBXLHLlZRrKruhBJRiCunOzf/po4VCA8DnmSpSyJordC2N9m7KWdlNTV66EV1fMNFSW50hyvkGIagu30O0Jbh9irqkfL6eDzZXjh5uoBlYUY0VqJZNtmD9ZFj8oPPkxvNvD1+DjdBOIcNwCyJencE53vbpxvSyPD1ojzdbW2+p2eh0LkFPQ+IjQMAUVH4dpsoB4IdBAleamxZaUrj3Vipy/Z+9SaN8sAPbqqjrgjtI5cfj



On Mon, Dec 7, 2026, at 8:38 AM, Miklos Szeredi wrote:
> The biggest change here is to reject any size changes for DAX based inodes,
> which could cause kernel warnings.
> 
> I think this is okay, but would be good to have it tested with famfs and I
> don't have the test setup anymore.

Famfs tests passed.

I added your for-next branch to nightly famfs regression test automation. Would 
you like an email notification if that fails famfs tests?

Also tested are all kernel releases, rc's, stable releases, and the kernel master 
branch on days when none of that is new.

John
