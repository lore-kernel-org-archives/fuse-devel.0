Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550862;
	b=M2kXJSlPvMBn5G1kySY2jkuwXF797P0wjVEkKDvtiXUKd3GKeRFKJmf3hl7jmcPRoKxM
	 Ue+otsjzHv5kThUX6bhNRvhAbvsz+G5zpox41YKVSOMqfSzSXvUQStQZy5k1pqt3r3RZ9
	 czfdJgxlkRiLUKQPeEXbStFPgrHNxtiku553E5W83eWC3X+LvjAY9P+XtyBRuSyHnVPtP
	 i/vGcpfOgLohI4bJtVodyHwk4+Sm6N3tWDvlKrKggkOWTDsG3qXer/TfbaRUQvoFu6xeJ
	 cFvmK6lGj0YPu3+RBBMSq1JQ8rnqNtMCRey1wXWZsjkKhKjhdhqNq+Hb/uxUfrBaUeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
	b=0p0DmzFKWhVuUEiLSyZisA4daHMvc33haSKf8zijRSGhoITHRNLVhI3JJ5sJ3gbwejJ3
	 fo/EJFr95q2oy6XLndSTGqQ4sfg3/RLr0AxcnwSWDWikAR2jw3CSfvbEUlGX+ZfIUM/N1
	 HSiBZueySPpC9GuIogCQ3zRJsXB0hH4caA8tUE/jIBxLeiTl3clBwG+Vvn3CaCbEJUGKB
	 lbpVT5tIVOLtFuuCLI3QgEtJ7rV0qmhL/BYA/mB2+YFz6in1KufCiP11UDqunjIw2dRnd
	 hQIsyYPORN30hosWs3ci6uqUijMgivcTQOFlmEcMzh7qj5RXqv3QGAtBlaZD7d7j1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIVifJKS;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C9E606A329
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 23:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C9E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIVifJKS
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so2230291eec.1
        for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 15:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550861; x=1798155661; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
        b=sIVifJKSjQxV5sIb9T74wrrypebrnkOArEMkEVjzHQMniP5K2nBVa91mY5ba8iNMCk
         rzBmtFp1cG7dnJtper3p+5WvWmgGMnWc7fl7HSV0Sc5EYC2K5zufCd1FRa+6RRgptO/+
         zsoACJSTjHBlOiY5LzIkDYFk5iYzvE7NIXqbWkH/A0JB3a2Me4EiWmJvaROnqiaVTA6o
         azUDBg+8iqOV4MDHxNcvf1390jLgWoSNJm//zyI1sDZjc4mrjZNbP56LdiIJJdOELspt
         RYMj29XIiKN6mVlIEpnIOy0i7yqvbFnNWvyO9ieNkM+O+BdUkSHjLqBwFbZ86BjPksTk
         cmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550861; x=1798155661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Bukt1SInp9vx61KAebML6uc5KuuPuTD0XkjYFuIF3g=;
        b=vopE5THZ2ubas4VW8PDkspd0+VowHKRBoH4iUA5qEgcfOmbkNChzXlyTfjl8UtwLc5
         S/h60PJbuo378HCKcKIcOAuVapdPxObycNmVIV65bNk27GzsFfwUXn8USPDYPdSp68gp
         HMVs8etbH8VFQ8cItV2AHwtmO6D4z/PKD3Bg1gFN9+cLlBu6yMNDowC8B88YZ6Jdh72L
         sxeQaKya4t76pMN3j2eMRaLL9tG9yZR4y5lyfiToOKETEAHMkBSHUlAVE5Vy4rJOwC7O
         OWfwLdrQUAVQK1SXalDt+hDJlxA1sNn+oWvePdnW2ejSQYnLt1fMBC06UL1PCOB93rj7
         FOlQ==
X-Gm-Message-State: AB4q+uEELuRCzu6g9+Y6xPbgw7jrIOs1LPlgAGMNEhWBO7rUF5zqSaD9
	hhzjVv4XgJyXCMs7ZmhdJFJFpHG44Pwh2+gp7Qz/dzrCDDqi7ATyGw2j
X-Gm-Gg: AZFdTZcWbhTafHhnfRiue8/3KrzHGVbnj11inSCnb+t3ciWCWGEN8ihpviWZOO9rcSl
	gA1lAX2gZpiRkx3gGrqtib4PJoOZxagX/FMSTn+cmo+1xn06iOW8r6bv+aJxAmM3EJIYQrZRWYl
	J6Rl3hG/oaG0yPOMFO4HkMPX7/0dYFChQzeo3as6WpgJkJPCuWJsRdVu4PolU/p4ARKTyvJosgz
	MP3FuFj0jjP6fbdGMqTrp0pwds2TTQCgL98TDGX2R7FkiKLO+IEcE0Dy+44mG99a/D3N1+uW0uR
	fpWBDTUITDYiU7VAkzowfsUvuELgc7dJovhK87VSeXvJWk/LTLQ1ukiRbNdELK5TXbSe+0SFMtL
	hM0eC3LXqO8hxHWGxl5OVrkCT/Cvh1B9Oy3hM9UCwTg+56dWb60Q7vIqlAaEK8hlQemBRLCjWOP
	aXxhb2jciSG/3FzaWs5897fckflZGwapyW84ALSL3Qz/RGeJOF7Hj46d9rq7qytOg0/GEWyHO8z
	kC1i6I57YzPtQmNSCeCA9xjQCDUp32gAsmZMg26OBsQ0V/4jrmOA3kNR1l0I4VoFIsD/UXa/zuL
	6b00x9f8A1obdjl1RM6iNlRMToXXgZ9g9lsxpGCZiIKTMIO2n7n5baJ+ZGVZ5HLi98h452jCC4f
	bM+ah5fEPP7idLeVvkqSlsi/cHcE=
X-Received: by 2002:a05:7300:7309:b0:386:c666:ec45 with SMTP id 5a478bee46e88-38a72629f15mr3685797eec.12.1797550860567;
        Thu, 17 Dec 2026 15:41:00 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.40.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:40:59 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 0/2] fuse-uring: fix reply validation and REGISTER error handling
Date: Fri, 18 Dec 2026 07:40:47 +0800
Message-Id: <20261217234049.29580-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

This 2-patch series fixes two independent bugs in FUSE-over-io-uring
(fs/fuse/dev_uring.c):

1. fuse_uring_commit_fetch() looks up the request by commit_id before
   fuse_uring_out_header_has_err() validates the userspace-supplied
   reply header. For a reply with oh->error == 0, masking
   FUSE_INT_REQ_BIT out of oh->unique lets an otherwise matching ID
   with bit 0 set reach WARN_ON_ONCE() and pass validation. For a
   nonzero reply ID, a valid negative oh->error bypasses the ID
   comparison and completes the request with oh->error. Reject
   FUSE_INT_REQ_BIT explicitly before checking oh->error, log once with
   pr_warn_once(), and complete the selected FUSE request with -EINVAL
   while COMMIT_AND_FETCH continues fetching the next request as usual.

2. On an error returned by fuse_uring_register(), fuse_uring_cmd()
   unconditionally clears fch->io_uring without locking or checking
   ring->ready. Once the ring is active, subsequent COMMIT_AND_FETCH
   commands fail with -EOPNOTSUPP (since commit 1f59015e9581 in v7.3)
   and VFS requests can stall until abort. Checking ring->ready without
   synchronization also races with a concurrent fuse_uring_do_register()
   activating the ring. Serialize startup fallback and ring activation
   under fch->lock so whichever transition wins prevents the other,
   preserving /dev/fuse fallback on pre-ready REGISTER failures.
   Accepted registrations remain cancelable and are drained on channel
   abort.

Tested on public mainline commit db76e4b3b62c (v7.4-rc7+) with
CONFIG_FUSE_IO_URING=y, CONFIG_KASAN=y, and CONFIG_UBSAN=y in 2-vCPU
QEMU/KVM (fuse.enable_uring=1, panic_on_warn=1 on the patched kernel):
- Patch 1: both malformed interrupt-bit replies (error=0 and
  error=-EAGAIN) completed the FUSE request with -EINVAL without a
  kernel WARN. A subsequent lookup on qid=0 completed normally.
- Patch 2 (live ring): a failed REGISTER on an active ring no longer
  prevented subsequent COMMIT_AND_FETCH commands and lookups from
  completing.
- Patch 2 (pre-ready fallback & teardown): in a fallback test closing
  the io_uring fd before classic /dev/fuse lookup, the lookup and clean
  unmount succeeded. In a separate partial-registration teardown test
  where an ordinary lookup remained outstanding before fallback and the
  daemon kept its io_uring fd open through clean unmount, classic
  /dev/fuse served the lookup, unmount completed without stalling, and
  the open io_uring fd drained one -ENOTCONN CQE for the idle qid=0
  registration.
- Patch 2 (concurrent startup): across 12 concurrent startup trials
  after the changes, 5 used io_uring and 7 fell back to /dev/fuse with
  0 stalls or inconsistent outcomes (compared with 8 failures before).
- Control: a normal lookup/open/read/release file I/O workload and
  clean unmount passed with no KASAN, UBSAN, or kernel warnings.

The patches and tests were drafted with LLM assistance; I reviewed and
verified all changes.

Jingbo Fan (2):
  fuse-uring: reject interrupt-bit replies to COMMIT_AND_FETCH
  fuse-uring: keep active rings enabled after REGISTER errors

 fs/fuse/dev.c        |  3 +-
 fs/fuse/dev_uring.c  | 73 +++++++++++++++++++++++++++-----------------
 fs/fuse/fuse_dev_i.h |  2 ++
 3 files changed, 46 insertions(+), 32 deletions(-)

-- 
2.53.0
