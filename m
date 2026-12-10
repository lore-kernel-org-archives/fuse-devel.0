Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873661;
	b=V2vdt6wwAVk2jRdia2hTRYVnf/8sSbY7yfopxloHKh9JGZ8wDtt6fCEDrvCdyeK5ONLp
	 OJybIC52IHpOlXBPj3yXFB9ynuR/CHFHDyWEWbv0Wi5iqQNYDHi6lRkJyz0eeO0odzOT+
	 1BdtlJHH/389diRLHvVl53cIRORFpIDZ/55x9ewgFFInLD5nOAsQVJ1kzlTXPjJiXNzHq
	 DDiqMWcO08CbTswaarVRPP+ZklPkCfUZ0ERED4Mrs1h8EvEe7r+Gi6gaYzelA/vHAYb7J
	 CA2eMptYo7Yd7xRbgYOiqlp/uMEoY5J6ugxY/YhHKL21zRIkaTXE9nUp57FfYJDv+kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
	b=cIpdMFkPpKqUvljcTJ9JpJXqZzNk6c77akPw0QWIErW39bJO4SF4YMTO9+/j04XEgmqm
	 TkNPMBQK1t8ekT9kbRMRx0f5xfiPa6tL2RJncXclZCH9Q7uBi4ScMMZrT7sExNRo/cNlY
	 a50Vgoa/ljZiyLoYXBN/AQubCBW+PdmdXPLPdOZwLBYb7egvJUaFu9/z6Fod9hcbR8hT9
	 iLmDA7uNUnQU6kReqYCscjWadcMVn7b5SoefZx/KCpPCmfxRrpx74wRFSSs5GKWOS29Rn
	 xyhQcunrv52K+AvzwiGKLNIjbUvaEvduOV4EYcZvuADAYk1RsveJEZXnVIsKc41W5Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+rqaJwh;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF33C606A31A
	for <fuse-devel@lists.linux.dev>; Thu, 10 Dec 2026 03:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF33C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+rqaJwh
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0634667aaso2741385ad.0
        for <fuse-devel@lists.linux.dev>; Wed, 09 Dec 2026 19:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873660; x=1797478460; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=r+rqaJwhq3YVRiBXW11mihatnYqnAQRzNygTAxO0K0xc5z0+9EPcYlHbQJ0Ju8KlM2
         krrNmxHBwLCXHS/Y2Z8mRghFdlEVl3iBHoB/jErWEebu7g2TXYwrm59OJpMzZ3Mi8N3D
         WSnMNFtH0YxaxONqzQiVX7ttvcmb1HyNgOxlU6dgqBg/NfIhktroWPPP2bdcEDTgYAaC
         BWKXz2CB8owBb8yJRPKpWxeIIpB2sycz8UGo1h8gPXz9mDjs4Ud/Pq+2x5gye/u8+3hp
         yzCBEqpElaBgsn1HY1VPVfB+eMPkI2FJj53DMGW6TaHCIGECvbcGfDgepys0NrKJMQ2i
         4XBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873660; x=1797478460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=q34E1PjyEVij5wjgSDNPUK6eazjzbevdXAJA0fQeQ4Za6MAAAbaFQAWzGn4ujZzTxF
         GtSYlhQxnPWP5KmjcQ5O2jlWrsAE7+PuWJx83etP/j6yq5avz83Tst6xv3TAZs2eKhkU
         AUqcr6fhMgVreQd4spTCnvOJFVsDs8ahGQOANYrrWWsBGbWgoP/0h1V1MiP3XDHSterL
         xs6TY2lldvR3IISn3lmnJ7wCxxq9RKGiM3CdfwhkMJieGyhaRbCCqubu1Z78EghSYA5t
         VBzv99Ba15YFejF9ZCesks77h8kpThPlSp0mgIkA6UB0ywawE/fw7lJ4BJ0mrzLwg0q6
         QNog==
X-Forwarded-Encrypted: i=1; AL+hErHlOdQ5TSTL20m9Jumo+OYpQg4mCVYD+/vp+D66QOnDi16a6AxDpzjgXyC0S7OGp3z+JNErYZygpJxv@lists.linux.dev
X-Gm-Message-State: AB4q+uGSDZpcDwNETCshxs2P3QZXhIszZ25xgOBVNafDcpkPZWClcseD
	hoTbU0oYLcffBl+yO8UIpzPn2O4IGP0QXn7nVTWIdYv/vc6BQVdHG3D+
X-Gm-Gg: AZFdTZcm1EoiyPoR2wW2CtBFpX//RjM9MgygcWrD/mGa5MVnAaTbRgsw/mM69DGxRwu
	cIBY4JzDmYT+nI8/endUwnwDmeU5zm/nrW+Ls3uDkiRKs8dXnrncFhn81yUoveJY7Brm5/+XDnz
	7xD3w0BNmcaOT6CiRPwtbzU9RCKwWm4Yh35JnvobglrWIFZkhQZTMWCPV/54b+4b7MawOu9Sl8v
	NfENXNWXgouotANRZG3v+bzKgE6AiOU6/m8fXkCquZAsZGg9oCPHbbDtpxlNoe2TkYcXj1qqPTq
	BkPCSGX9F4dtp0FEgwdMCLAc7ldvE4JQ0Ysg5ngc1QFbuD2IMOj4qqxqU+WMXIsiRSDuY5QrfVi
	ujSPiqd0EtE9y1LqUecZ30Y0a6aAXrOdOLIUM22BSqxfTmDZbJjmImj2YwMfcFNU4Fe16QsjpuM
	QatAdMtKUGdKqiFKBQqnpGNrhD7F5gvFrOHTYpys++SwHv9iv05LOST/OcbtPpDvAEhPBEQtt9j
	TdM8+z25UhF1ylgFUyOY5lf2LW+Te5gSNM6njiamGAPV3mCL9jtAAOdHDmEfIq7p/eJ8cqsT9q7
	redwUkhBmwS7XiVIIv9KBbr1Uwx0LSNLLFwYSUa+4ZOHuVlRfV265thEl68wQtenV880rw==
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr9808395ad.42.1796873660071;
        Wed, 09 Dec 2026 19:34:20 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm28479055ad.1.2026.12.09.19.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: david@exe.dev,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 11:33:39 +0800
Message-ID: <20261210033339.501928-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev> <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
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

The deadlock sashiko describes is real: I can reproduce it on v1, on
x86_64 and on ARM32, but not with the selftest. Its server does not
answer FUSE_INIT with FUSE_BIG_WRITES, so fuse_fill_write_pages() never
builds a multi-folio write.

The reproducer is the selftest's own server with FUSE_BIG_WRITES added
to its INIT reply, nothing else changed (no delays). The file is 5120
bytes (4 KiB pages, so EOF inside page 1). One thread loops: store to
both pages through a shared mmap, then
sync_file_range(fd, 0, 8192, SYNC_FILE_RANGE_WRITE). The other loops:
store to both pages, pwrite() of 5120 bytes at offset 100 (page 0 to
past EOF, still inside page 1), ftruncate() back to 5120. In QEMU (TCG,
2 CPUs) v1 hangs: on x86_64 (q35) none of 5 runs of 15 s finished, on
ARM32 (ast2600-evb, Cortex-A7) the one run I made hung. The stuck tasks,
from sysrq-w on a later x86_64 run and the hung task detector on ARM32,
are the two in the report:

  pwrite:          folio_wait_writeback <- fuse_perform_write
  sync_file_range: folio_wait_bit_common <- writeback_iter <-
                   iomap_writepages <- fuse_writepages

On v7.4-rc6 without the patches, the same test ran 5 of 5 runs to the
end on both architectures (about 11,000 writes per run on x86_64).

For the data loss itself, passes out of 50 runs of
write_extend_eof_test per kernel:

                                  x86_64          ARM32
                                  base   v1       base   v1
  extend_beside_writeback         0      50       0      50
  each of the five older cases    50     50       50     50

So it reproduces on ARM32 as well, and v1 fixes it there. I can send
the deadlock test as a selftest case if it is useful for v2.

-- 
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
