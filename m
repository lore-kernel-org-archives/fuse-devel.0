Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536932;
	b=HDqa3Ygv/eUD7o4A0EOE3YbGjHcakJtfZTY3lB1W8kGyYDULwA9+wDoBh3hosJxQxFHP
	 5UVdOiI1eAqlEP7GU73VqI4OhhMC/dKF0g0r15upD9xPNGEMS92FvWlUMy75duTywtc0O
	 oL7m3xpdqwQk8entR2SDidS03HjJQIt974igFQdsM3WCBjA052FVCJc5mN9/dvdBDuek7
	 dZdnkH7sRcv9gRTS9Kke0i9qT72eTu0GrlvM1NnhH4ZuqPSwLqoZzIO0m/6s+9dBD0cwr
	 lBB2NGD/uPgKo+g6uOGGp5gD+2B367rSp9xmhDnnoTiMyc86XjqQUD5hn9FuxCtEYEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536932;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=qkEvogRNXVP4lYB0xR5JYhR6N3hiERk3llFfmcN3crI=;
	b=cpr22HGbBLZE7FFh32037BP7sAYyHDVdwcGMPNc6xej0S5wHTZ/QZG+yDL0NMYpT9L1G
	 MCKn8smJjBRlIPYFHIc+2o+IZhOyaNwSoDxvOwc0nBNh/+HwLueFYc7/kTiMbL0d7CTzS
	 K6bctPRdtq0/sMlpjrnlq+oFQt0VNlNCneyUA+AFZkk0/HDi5LbaBYIsVhCvFu4UxyY7D
	 eY8s0bmCWRTp6E9XLNcE8tgnzrUMk57f4c2ebHfAc8PS9AJ86M6K24F1i2s9FkijSZwo6
	 zmaoWlHnfAc0rCa6yBLASgFutceI4CHiYCQU9hKVpmtAXAP2yuKH+KhupG1RyLKlDRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=jI60qf4x;
	arc=none smtp.remote-ip=57.103.78.141
Received: from outbound.st.icloud.com (st-2004c-snip4-11.eps.apple.com [57.103.78.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A045606A31F
	for <fuse-devel@lists.linux.dev>; Tue, 29 Dec 2026 09:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A045606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=jI60qf4x
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-6 (Postfix) with ESMTPS id D646F1800114;
	Tue, 29 Dec 2026 09:35:29 +0000 (UTC)
X-ICL-RepId: 01a2c127-a19e-74de-97b1-01252c4afd4d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798536931; x=1830072931; bh=qkEvogRNXVP4lYB0xR5JYhR6N3hiERk3llFfmcN3crI=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=jI60qf4xQO+AeUrK7amriFTp7NHybcOcXsKkefis6ayCVAPLgbyFbz2VhADtnNoA1bHH4KHxxPynH7O8RfAwaOSvC0Bmpd9B0AYactkm89uT82eFdCXYTthenoirWGBDoHeHrMB40kAFdb/m2qJdFI+th185zBRk8WlzAhgpjToLSg49CHbP0MEmz7Hnncx3wn7iZo+RMBRxNKpcqwhyHiNRhWh79QONY0uYmYuj03AqxPKaPnb13Uf7pnBVEyMemJXHaKrYQ3MR9vKJXFOJ35o+VWBfZE4705azAJ/klKpli39HfJ4BLhuLATmcKwHRj8WkBDNlwbn8GBAry09Wqg==
Received: from fedora (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-6 (Postfix) with ESMTPSA id B4FE618000B0;
	Tue, 29 Dec 2026 09:35:27 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: miklos@szeredi.hu
Cc: fuse-devel@lists.linux.dev
Subject: Re: [PATCH] fuse: report a short write-back reply as an error
Date: Tue, 29 Dec 2026 17:35:15 +0800
Message-ID: <20261229093515.871684-1-kurath0307@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261201101728.3004780-1-kurath0307@icloud.com>
References: <20261201101728.3004780-1-kurath0307@icloud.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzOCBTYWx0ZWRfXzJDaa0shNDoN
 BHtydiPl5ZkapukN9CRfYdgJkoJXjBzdi5DAMCfr8aIbQr8Qtg9jkVXe6z/uOj9kBehjdk/H6yZ
 FbU1KPsiQmLIIgRRYKWVeui3YeeknWo=
X-Authority-Info-Out: v=2.4 cv=KvvYSmWN c=1 sm=1 tr=0 ts=6b337ee2
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=1-P0SRgB0hgiDeu8hSP7:22 a=nV8AVg_eHb8aC2z5aKUA:9
X-Proofpoint-ORIG-GUID: -VyICTR-xdoebsFDNi0vxAierkoHExMw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzOCBTYWx0ZWRfX50xE4J+TTcYY
 zpypADU0kqHR7M9nvzBJU9eq3Dd9tmb6t+LcBXdrr0VyBXZHpRO75mfQHszTtIyyPJGUtsoSNYX
 Kvj8s9WFopfXAuGdxXcJlG9kZwouz68Z9gIpUw5cbNQUNKQJt0h+RzNFOtaXZg+gYtfzt994LEo
 b8/t7zKypTxlAfjAvpKnDPeh5nTBbOehW+1BW9ulN34atsPpjnG3xuDGdjckFAGbDMv+O5Rn98P
 6vTMozRz2hxosHezjmfh779L6MA3mBb37SphB5zCsKvi/2ISD0nhgVrNE06Zji/3V7cCmoFHFKh
 SksjY58SQtmzdZGun7MCwex9juRSSl6LSyucZauDaqtlCBbK9+XybOXvWVuK7E=
X-Proofpoint-GUID: -VyICTR-xdoebsFDNi0vxAierkoHExMw
X-JNJ: AAAAAAABl97dI8yOCEeLRDOGrDyHGYmrxCgeGrhPSfyivpkvc/zCLZcSBShUZFRcsj+8m5
 sYA+uufk8JATOgkZe2X0gTASzqEXzjS1GlvOTdNxbhJGzM8HdjlnZ5msr7eo5+5GuBckOg
 6jmpMfagPbXg43H1xbffN0LQC+JTbxElZgk/+gZ2eEUjfAoEdY6Yu6IhlZHMvTv01fE5be
 wMMqdfiWS391sxiF3dxCf6VqhfoXvX/d6qhlB0S+uBp/R7SE7VD1YcumwLLqF342fngbbB
 OGz6PCXavD2XUGjci4xFCdXJlnJloyiww4uLYOvqQLQYtAm0ASn1O2k9ABwRBH467LCUo1
 VbLAipOhLhefBD5AAa247wUT6P6kXVPC2y684EbsrXBGjHSYb1BLbldV+rLird/wZLTjHo
 1iOZr5PpTCVKkNLGcsWMbxkITIPVDMU2tIdvNvsqBHXH0BRGmZyJha39aCAnKV4q1lXHaJ
 ATC8vHAqry6HSYQH+plvoiS8NW+5xu3DUXw43wgjqSiY4E6MMica3t5mImL/i8xAOLBroH
 NYvSxbo+BR0BlqQCjzAFOzHlbFXbGs4WehUI2ctc6uKl69HF/nRixupYvGWBWHszeS87ZI
 voOM4x3hx8LuIw3CofMCQiLwKaVyCIwHO5873sUwhwCUunpdUy7UHIQzCWLbxhcQhirZAM
 wA4i9s+YyyodgV6czjgtmTrnomR0MECCOgcNa1lNxgVC28kUp7vZiLesTIcGuSw1xZmk+X
 jsNcHpWJzE05xXM/2/qUott8Na7Gv9DX8DwQfIl3IX6oMnJ2r3hA1dknlFQJ9tLPipknBi
 bVXyqjm/NI0xXyo0eWgPSrc5q/+ZPEvq8/qrUxsmiIgeLNCdZqYuGb5DY34ipgABRNwkE3
 74p2D6rkNsrJ/bHJUCkkKJKMuMWdIOqx3gSnJva/j2djoNep7avfAYxctj6acREBLYSumx
 b8LmVWrJNyetlHBAII9TQGMweYiBUKnLz+UFpD/vq/MMxEFQ867dkn9gDIV5npT74fqWRt
 IN5kgrfb72rWmhuSzF5UpZ57EGuQyayVunBikkB+g1Bkks4liv1FIHH1LAdaP73T28PnD6
 D701nuDyhfw3me4zVX1JQSsgifl8YnoSyO6hSuZq6TZOM4XAkiT20JQBRXbwtnTar4tXOU
 ixUGJr5homKn3UOnGLlgE1iNnG8aYeS7hWn1BlqRUeaLs3qA==

This is fixed in mainline now by 7eb8743b0639 ("fuse: report short
FUSE_WRITE replies from the writeback path"), so please ignore this
patch.

Yuxiang
