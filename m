Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431325;
	b=LGfs3GmLnkH8tUukkLx1OfkPiZSdSlgv/jnGtmYAIB47DwatBadAcqqHC8Nk7yJ/HrtL
	 368U7NkqhuqeZSRvoTG/UsIi3c2Yv0MWRoCVTyoDjhW4s8cA3q+WTZ1fIuoj/LMs7d2ik
	 G7Zo5nNoIHwfF5c/Vcx3/cqglWSOOzayVE417D3U6oScaLqrzlEIkqQI0oCv+86XySrGa
	 YIQC83hy5aetACPBMffvHXeTpfGXpigItkDUGwYo051EBKfztH8MAH8HqGydZkRvlu46o
	 vdwyLyph/nxGsO4u48OhgqeSA5x6ctJcsDk8IVcJSKQV6/k0bLmbGFk91LijZ0QUxDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
	b=ctUetT1XlBNRwWpETbGpjAzXljpLGl0ShxjmzHEgzNOkB0QE5DQi/6rHs5fOPg+XTPLk
	 XFRGw8cf3ZCNRNO+jGUiIce3LNxP7MtwIy45BEMUXIGUvNrLgrXvaBUqZ7T8i8HLQ9koL
	 0BGuLEEFbFrFrBkbyh8MLtHIm8Rf5r1LQoLDtJOfqTR9gTuTQQXiaKjqeFl7rO8IhJP9G
	 2KrGjZGEU7tKYDw75r2crQB6vA6Dzg3+W1BlqRL9gzg2jO8xeT79KOFgCwmnRQ9HJLhAo
	 uR9TmYzfH+RKY2YFdixT3SezOzmdz4fK3VNUGPmApfXFm1woINoZnQBC5E3QS5qUwTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEnzo2k1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1AC606A31D
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 14:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEnzo2k1
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso3664856eec.0
        for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431325; cv=none;
        d=google.com; s=arc-20260327;
        b=CK0BZT5IxqSP/csO63FcVw0WBlrCwaRBrrY9Rlt0ajL97zRXH0Z3vaAIjRYX8FQXSE
         MbCOYtriJYiR8TtvgLnVF6xbeMMuqb9YjHYI2YZP5Z/+IL7dyHVSWxytHSf/nLcdUtwh
         27a4lWU+uy/A6zkcM3z4HLyElBcroDHPjr4T4vQsz1cntSuU372834V12HsuPRxduPxK
         LCcAeNsdcsYGHqztrBRSSxQgdCZiGCe3MfzvASBH15BZjyRlHNIHZ/hJ4pAXdLRNY+TH
         QUvJFCSxfaiPiSTjpVHZUIP8zPB+yXnRU9KXmbjK2NrhYDaI1QbxptBtdZPEDXD2aWpr
         F2Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        fh=0zW0sBaG9LAZEOZT6J8B51DGMwo06+17rxghojHYWLk=;
        b=Z60B/FR9jcZ5tClbwjBNZDscLXFVCH32l4rzS6g6y1hzYw9aOgP2z5pU6CrR507lbn
         AshhcI1n9SnYbBpSBhjEo5wGGM+XCBc8BnjRgfq9cd0g+dTAGf8qOHOr9vmn1Jt2FF/j
         mFC30VjYjtfH6IyRLQxZT3/rnXZhfJsCD/D/2nzFnIOaQMLGx2LaCO6f3UKc+7aOzHYv
         ui1twCl01Hm5SpDiAgYSbVpHv547nuqO4rhF8Xj7zmsjbwDv1098YtDrL1TBrsOw1EIr
         z19c+r8Jr4aycYNl6AdZlaCVDoA1W5dVF406PSgUmljazPQY6MABRkg1mOdmy2g/kS/Y
         zK6A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431325; x=1798036125; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        b=CEnzo2k126t0G1Q8gU0CZKn8J7GZlqsU1pH8JDPA/MEMjATycCKV/Ty3TJsyScQmnT
         NYd7M6Fhal936WIUmdCSO+BjruyU5KzQv3evPvblV8igzdVFP+qHJ2B8sUHOfXMrzhb9
         ZLTHpZpKRsE234oiVeC3PpDwVgK7Z0fhgjRFJZcYqaFXdNrdJnNBqON4zJkcFhrbHN8o
         NOrMQck6Pn+YPKMtyrhX4y8vI/0JLgwXecFJxGMwNZf+yUBSZ0DSlJbkLIs8Lc2CltBL
         zzZqyPKsM7RohQU1k7tqGaT/LrMTE9uVtVQRAeUK957iPcFq+7i2RWbfapVms4m2jtJ0
         yd/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431325; x=1798036125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        b=iaVJv+mnVFs5IVClYFr2bv1/078ZJW6wDPxp+PH4YIjL9nGzMWen02hvC6+VBAqSec
         9OgKMurWqF08tUZUX82T7XKPLthZBhhXB1Ub6Gzs7Eo0Ku3GD9ccrHC889i6FSzzMNMa
         2d6XCeTnh3pCnucayd+TiFXjjtob5P30B9jlETN/qmwMBTD8frl7HS23/AoaYLNSvYIR
         8nWneuWr/EVv5/UVgPocmnb9702vmdaoWz/pUbbjyVt//SQXGs/yW4TalJPqmMXF3tAS
         sT22eH5Gecn9Z+ycCXlW2mRrImr8WlNANYNlbauXYX/5gGaJlpMTabhJxMumG1cCKO3u
         b1Hw==
X-Forwarded-Encrypted: i=1; AL+hErFwMujcYTmL3oAKS0QuY75ijRdCp+ENNl1zmr5QUSgbdKuv1zdGqQwygnyt30SBh7RgONTzuV+I6fKR@lists.linux.dev
X-Gm-Message-State: AB4q+uFWv1Rk0O8qQiHgVSLoV/0xxFyNKNe+IF6KzLnTMchg88kSCGMy
	p1lbCc0Q19sVVgJPcsWFa51GRTlHt9tNfET59eZsvcaS90zfTA8OLq7YfJJHISeKlMyx7pEYvnQ
	yn8VTHLye6PIq18jr7UbTvJLP1t9S09c=
X-Gm-Gg: AZFdTZd++oUM1DOyfS5WrNsy1IpPqbVvJuKXVZcQdp3NzIRZWyVn3lr0kO6fkWF/nWQ
	tGH3T4Dg3kVXtNmnJU5CbeuRm01cikc1nWzmbdo8rmP+Zas9PQWDnTNrGhVneBuOm+/Yu9Uim0J
	eSLD6SWuEleH7NaYHKSayyDtnRJNvRsNcC8FLxoXgPgCoY4qK/5w9cpnpOIPkBCGzQg86RhwYA8
	z6yad+BvOHcM2FOXinquSCF2/rSO0tisq28qjyjMedIY28Ev9oi/y/+SvAONKOAmUodxngPK7BK
	ZCHrkvKDJdiu9lQJd565IozUIHpKEoLnbP5fr8DBLtyjGWdsXHsk4+2U9Yu9Dl5YBvUK7KPVIyk
	11pp/JocPi8NfcEK5irM5ehNjXH0jachR7IUAQx+zM/dJ8nfAe81aflYQrQ==
X-Received: by 2002:a05:7300:2201:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38a542fb013mr4543872eec.20.1797431324593; Wed, 16 Dec 2026
 06:28:44 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213062917.1520799-2-oss.patchbox@gmail.com> <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
In-Reply-To: <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Wed, 16 Dec 2026 09:28:33 -0500
X-Gm-Features: Aa3M54qH5NAIwpxXdKIJtKianOcK-bQT7h1TLYBIxgJFgeFRfr0mZ22FUKnSZe4
Message-ID: <CAGG=RgCvT=xNPQKvJ3voWStxpRY8USx2Y0iZB4azRoJYfTguMw@mail.gmail.com>
Subject: Re: [PATCH] virtiofs: flush the done works again after resetting the device
To: Li Wang <liwang@kylinos.cn>
Cc: German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 06:01, Li Wang <liwang@kylinos.cn> wrote:
>
> So I suggest rephrasing this to: between the end of drain and reset,
> the device can still raise interrupts for completed requests and queue
> done_work again.

Thank you for the review. I will send a v2 incorporating your suggestion.
