Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.216.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798309622;
	b=q5Sry8R9Y+JpZXXqzQ/dL0X2ttpn2f/Z3xYoRa1SXHm4k9LLDzIb8dYGa+hVRunInixi
	 CBRhi3/e+COH4/QPCK8eDVzuLiwEnPNu5kmYauMqcbosmBB6kP74h7GQrLjftllQBa77V
	 xQ5UwsESLrXT8HS+Lrcmf0D7Ok7WeDEvbP2l4rVrD9Ax6OKO0MPi5EMQKEuxj2F85of5z
	 xT70ts6lWx59myDYgLtMmliT88EUT+Psob8YlLu7lODynDV6Z9osQnxqc2SA3lUiqXnA2
	 Zk7RVd5eU5xcWaYlcafdhE+GqY8R6RcrjriXJYd3gRC+Kx6CELLNjIgem9jE0IC/Q5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=j+d0G8JiMnck7LZwulgWksH30K/yUYQqGois5rU4J/k=;
	b=q0ktOa238PH3kYZGnPMjnamT/Bm3vibIZGKZ3Dh6f2ctwiFekh1BulxiGapZeWp0/Zms
	 VKGloCCxS/VIDVXbOFmA3+7IC2KICGqlQl+E/agYFJD/y+nbnCvuf0srSy5HWJ4t4oCWm
	 CYKvP3vUbyGthOu92lBBjmWMEP2AeJJVMD0hlud1EVexQ68FcpzvOYTB2WAcf3UKIYIVj
	 4enqzCyAqJ1MbP0ou8zYJyHWVXN4BAoQaU4fS7YV0orG8tj/DiObqx7VbcY2tJXvlzIDy
	 Y4AVTMkMwGgiC3G0PRI1XReRSWwPWFb6kgLwN3LnGMw5GWklwioDgjMvLzMituSr11w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHDpHIS2;
	arc=fail smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11602606A31F
	for <fuse-devel@lists.linux.dev>; Sat, 26 Dec 2026 18:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11602606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHDpHIS2
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2617532a91.2
        for <fuse-devel@lists.linux.dev>; Sat, 26 Dec 2026 10:27:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798309621; cv=none;
        d=google.com; s=arc-20260327;
        b=eVDDubR+xC49a+71B0x/nFvS8xyaQwK9FhnrG4CCPJ2l4ynd0JiG1201lNUot0XXIC
         ZTpZk1oYlyIDDS81Osf0Jjc3rKtSJZ9B4K9W9qS/ftU3SezXQNJWA2Kn7ZN+A62WWYJ4
         eagi5mGi/pEJQVrrqDAPXmKQv3P1U5SNqi+NUYjHxJ37Y8sFD/ybO1xPxazIGmO7HfCU
         hVrCDdI/Q2eNnlfM51ufgazgw8kKiAvQwG9jlSf5gxmpkcgkx6Wr6Lrlu4s3rjscW85T
         S1OxVHpe57tDaMAj+0uVImJvgonJfCkc2PRWlEcCYWBNt7iGZYYzVEDMCyLdOuGSMReU
         guNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=j+d0G8JiMnck7LZwulgWksH30K/yUYQqGois5rU4J/k=;
        fh=Um4uCtIp040aAo64HTxgEy3rbk0RFUWXIL2A55W9U4k=;
        b=ct02H9hRQbWVpKmAfmtzYODhNKNsCRLFCG8+x+DQVdBT/TN5knBC+g+fZFUidO9eCu
         X6IUNl/mmfnDqS6tkgxxrWb5ZYb/niynHvq/RIE9wCFO+5S0oJdH3NO2f4VmipxJg4gi
         Gz+f3va+oXqWyJfXNVzykVVUT2Ms9waQjADu+bDlYcO/I2kYNNt/WV/LLf5KjTgg7kht
         ACeoWu/4vgqxiJ5xXzDO37lwRvIYVJolGiROlWMZc2ZyB0G6pfLH3sfjYz6/ZtpKZX6J
         vpiBor5jkyFq9/x4/15s8jjphAQJxO+e30SVTRjx8CdQEfofd5nHoYfPQCkG0QxvCVGO
         BJ/w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309621; x=1798914421; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j+d0G8JiMnck7LZwulgWksH30K/yUYQqGois5rU4J/k=;
        b=KHDpHIS208kXbqzasxgWQQeCeof1BKTKQlolPM6rxAJVUmwdctsVbPAixqTmGv3X5T
         ZXxxr/8zkUTbpzzJrwGIsb03NM94Q6jy2pe1mLHAgLjcunToMQ4tMbk1w6iyjFJ5x6l5
         c7OcNB7YcOFCSKwLg/K6VnIDMY4NKxgIuu7LDrmUUABu1vF4MK7Lzge+//xZPwd6Sj6K
         qUfEMMYLIKLpUXNfGBt3BG/bp/OofY8JL+TgDl9DHZ54M6o0iN0xiOZPs2GefxPMVvjQ
         75abDDznKGdsWlb8IbduTVesChPsqPnhg0jnZ+blUbdua+RUD2CjvCez20KbOpK78o8V
         DtHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309621; x=1798914421;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j+d0G8JiMnck7LZwulgWksH30K/yUYQqGois5rU4J/k=;
        b=AuCkpL/a/bUngn4NpavuWivqcXeyufyQEqksvW9IxsDmG04YH2pTtC2eE4gqQ98gat
         T+UG2HQOa+emcXootczcxePWgARn97iayLosHkwc5fQpJB4JA1j1yKgCefkiZomPG52h
         6iocF/19/OOBcU883Nph4VakVBApcvtfbc8uJ59vKceHDwPJIb8CRoF7JNelM+Nwr0F3
         PAfVJeWCfGLXPZaCAoC7wHaLdYsbsD6B/xKKNp/Ck9hb2fNnCHk7xcULupbwD+5qZ6vt
         XkKmmalxq9LhgsGvc0E22lFVJ8KQ5gUXtW4hQFbl78b96aGDzNghADiFMM2hMBDw6JqR
         V5iw==
X-Gm-Message-State: AB4q+uEllAhOrTicQhK7AnK4dw8qOELDu/fLObhumwrP0Oea7tM+5n3+
	ozqphFmABfDcHXhcT40sDzPZKeaY6B38EFJVctjmy+LCoAFioupmKEYwiLXlfD4Tbd+lrZL/VXU
	JEDgrzWOVbWbCLTpyH+gvwT0Gl8T42Ts=
X-Gm-Gg: AZFdTZfiRgfuGWx3w+h7aEZEP8GNWPVReV/SvYmu9oQ4L5mj76mfjEeD60p89uKbdJV
	u5fi0OTSOG5dgUjb/D6SVaRfGh3eqcuYAkqpoIvTOB9Srh+KlDNxkrzJF+xWNlP3Ul6Lwv+4XTc
	g4xvbNAKMVVoSO8yVdzr3q5YkUtIcbA62CsoircXcvZTiitGhxZXgCAeJ8oLQTFxkwenitAlrIG
	T+SSHDc55TiRY5ZihdaO53lvTuHbM/2g2qCdOfVZ4lgyLA3xYhADJcx9ihdseLCSX/+FtWL6xLc
	9QPP+EmNknirIQDltDe0pyC4gMBrzZiLQgT/U/QOrJjEjUJHt1OOONzkoD58tKpElMxzy/kvfkA
	7oDjwVjf30DkRwppU4LtRX4I87kQdRaQP5WToT6VF28M2bYHh+pwQUKz6t+T7eGl93xjJElMDTE
	Eu9O7EPSOpDE/vZFHDwIfdp2RPmOxCwlA8vihx3qM5WcKYTPx3Niktvs65MzxI73obdUzm7eUYL
	6w=
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id
 98e67ed59e1d1-3bbf927da8dmr8548939a91.3.1798309620914; Sat, 26 Dec 2026
 10:27:00 -0800 (PST)
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: dorian hoevelmannn <dori.hoevel@gmail.com>
Date: Sat, 26 Dec 2026 19:26:48 +0100
X-Gm-Features: Aa3M54r7lIb0gYtfcPkuWcVAd-2xMs1Gf-MIWgmF2EEVbnbNDJBkzEldsvTxw20
Message-ID: <CANNEG3VfEAuGDUk=pqWjLKSGfieTr-WV+G6L48F4FsZ_B7-B9g@mail.gmail.com>
Subject: Re: [fuse-devel] Debugging a stale kernel cache during file growth
To: miklos@szeredi.hu, willy@infradead.org, ab@fmap.me
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, amir73il@gmail.com, shawnq1@163.com
Content-Type: multipart/mixed; boundary="00000000000026de1606638d96c3"

--00000000000026de1606638d96c3
Content-Type: text/plain; charset="UTF-8"

Hi,

(Sent again as plain text, the lists rejected the first mail because
of its HTML part. Sorry for the duplicate.)

This is an answer to
https://lore.kernel.org/linux-fsdevel/ajGabryrn7A2VUAq@casper.infradead.org/

We see the same zeros with sshfs, so I tried the two changes from this
thread together on 7.4: drop the page before i_size is raised, and let
filemap_read() try again if the folio was dropped. They work, and also
fix two cases that were not mentioned here.

The attached grow.c serves one file from /dev/fuse. It has 1000 bytes
and then 3000 on the server, never a zero byte, and
statx(AT_STATX_FORCE_SYNC) tells the kernel. How often there were
zeros in 1000 rounds, on 7.4 with 4 CPUs:

                                                 7.4   +fuse    +mm   +both
  1 READ under way, answered with 1000 bytes    1000       0   1000       0
  2 page in the cache, one reader                997       0    998       0
  3 READ under way, answered with 3000 bytes,
    the kernel learns 2000 and 3000 meanwhile   1000       0    999       0
  4 first byte written through a shared
    mapping: zeros in the file on the server    1000       0   1000       0

  2 with 8 readers                                 -    9.7%   100%      0%

(The last line: 30000 rounds with +fuse and +both, 5000 with +mm.)
Debian's 6.12.115 gives the same as 7.4 without the patch.

The zeros in case 4 are not only read, they overwrite data on the
server: the page with the old EOF is dirty through a shared mapping,
fuse_change_attributes() raises i_size, and then
invalidate_inode_pages2() writes the page back up to the new size. If
the page is written back before i_size is raised, it is cut at the old
size.

Case 3 comes from truncate_pagecache(inode, attr->size) after fi->lock
is dropped. If the file has grown again by then, it zeroes the end of
a page that has been read with the newer data. When the size grows,
there is nothing to truncate.

The last line of the table is the window that Miklos described: a
reader has the folio, but has not looked at i_size yet. It needs the
check in filemap_read(). With one reader I did not hit it.

The change in fs/fuse is close to Nikolay's patch from April. The
differences: it checks attr_version and FUSE_I_SIZE_UNSTABLE again
before it sets any attribute, and truncates only if the file has
become smaller. It does not take the inode lock. It also does this
with FUSE_EXPLICIT_INVAL_DATA, as the zeros do not come from the
server; so it should cover "fuse: clear the old EOF tail on getattr
size growth" (20261128111532.3209985-1-shawnq1@163.com) too, but I
have not run that test.

Tested with the reproducer, fsx (20000 operations, three seeds, on two
libfuse passthrough file systems) and four of the fuse selftests, also
with PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and DEBUG_VM: no failure and no
warning. Not tested: the rest of xfstests, large folios as the page
with the old EOF, virtiofs, DAX, other architectures, and what the
check in filemap_read() costs.

With sshfs on 7.4 (files that grow on the server every 2 ms, eight
readers, a test version that looks at the size at each open), 138 of
1,839,944 reads had zeros; with both changes 0 of 1,890,551, at about
the same number of reads per second.

NFS, 9p and SMB raise i_size before they invalidate, too. The change
in filemap_read() alone does not help them.

grow.c has a fifth case, which this patch does not change: a WRITE
that extends the file is under way, another program opens and reads
the file, and after write() has returned, reads give zeros until the
page is dropped. No growth on the server is needed. David Crawshaw's
series (20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev) fixes that
here: 1000 of 1000 without, 0 with its first patch.

The reproducer (one file, no libfuse; it runs in a user namespace) and
the patch are attached.

AI tools were used in finding this and in preparing the patch.

--00000000000026de1606638d96c3
Content-Type: text/x-patch; charset="US-ASCII"; name="fuse-zeros.patch"
Content-Disposition: attachment; filename="fuse-zeros.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my4r3jrr1>
X-Attachment-Id: f_my4r3jrr1

LS0tIGEvZnMvZnVzZS9pbm9kZS5jCisrKyBiL2ZzL2Z1c2UvaW5vZGUuYwpAQCAtMzUyLDcgKzM1
Miw5IEBACiAJdTMyIGNhY2hlX21hc2s7CiAJbG9mZl90IG9sZHNpemU7CiAJc3RydWN0IHRpbWVz
cGVjNjQgb2xkX210aW1lOworCWJvb2wgZHJvcHBlZCA9IGZhbHNlOwogCityZXRyeToKIAlzcGlu
X2xvY2soJmZpLT5sb2NrKTsKIAkvKgogCSAqIEluIGNhc2Ugb2Ygd3JpdGViYWNrX2NhY2hlIGVu
YWJsZWQsIHdyaXRlcyB1cGRhdGUgbXRpbWUsIGN0aW1lIGFuZApAQCAtMzc4LDExICszODAsMjYg
QEAKIAkJcmV0dXJuOwogCX0KIAorCS8qCisJICogVGhlIGZpbGUgaGFzIGdyb3duIG9uIHRoZSBz
ZXJ2ZXIuICBUaGUgcGFnZSB3aXRoIHRoZSBvbGQgRU9GIGlzCisJICogZmlsbGVkIHVwIHdpdGgg
emVyb3M6IGRyb3AgaXQgYmVmb3JlIGlfc2l6ZSBtYWtlcyB0aGVtIHZpc2libGUsIGFuZAorCSAq
IHdyaXRlIGl0IGJhY2ssIGlmIGl0IGlzIGRpcnR5LCB3aGlsZSBpX3NpemUgc3RpbGwgY3V0cyB0
aGVtIG9mZi4KKwkgKiBXaG9ldmVyIHJlYWRzIHRoZSBwYWdlIGFnYWluIGdldHMgdGhlIG5ldyBk
YXRhIGZyb20gdGhlIHNlcnZlci4KKwkgKi8KKwlvbGRzaXplID0gaW5vZGUtPmlfc2l6ZTsKKwlp
ZiAoIWRyb3BwZWQgJiYgIWNhY2hlX21hc2sgJiYgU19JU1JFRyhpbm9kZS0+aV9tb2RlKSAmJiBv
bGRzaXplICYmCisJICAgIGF0dHItPnNpemUgPiBvbGRzaXplICYmICFGVVNFX0lTX0VYVE1BUF9E
QVgoaW5vZGUpKSB7CisJCXNwaW5fdW5sb2NrKCZmaS0+bG9jayk7CisJCWludmFsaWRhdGVfaW5v
ZGVfcGFnZXMyX3JhbmdlKGlub2RlLT5pX21hcHBpbmcsCisJCQkJCSAgICAgIG9sZHNpemUgPj4g
UEFHRV9TSElGVCwgLTEpOworCQlkcm9wcGVkID0gdHJ1ZTsKKwkJZ290byByZXRyeTsKKwl9CisK
IAlvbGRfbXRpbWUgPSBpbm9kZV9nZXRfbXRpbWUoaW5vZGUpOwogCWZ1c2VfY2hhbmdlX2F0dHJp
YnV0ZXNfY29tbW9uKGlub2RlLCBhdHRyLCBzeCwgYXR0cl92YWxpZCwgY2FjaGVfbWFzaywKIAkJ
CQkgICAgICBldmljdF9jdHIpOwogCi0Jb2xkc2l6ZSA9IGlub2RlLT5pX3NpemU7CiAJaWYgKG9s
ZHNpemUgIT0gYXR0ci0+c2l6ZSAmJiAhZnVzZV9zaXplX2NoYW5nZV9hbGxvd2VkKGlub2RlKSkg
ewogCQlzcGluX3VubG9jaygmZmktPmxvY2spOwogCQlyZXR1cm47CkBAIC00MDAsNyArNDE3LDgg
QEAKIAkJYm9vbCBpbnZhbCA9IGZhbHNlOwogCiAJCWlmIChvbGRzaXplICE9IGF0dHItPnNpemUp
IHsKLQkJCXRydW5jYXRlX3BhZ2VjYWNoZShpbm9kZSwgYXR0ci0+c2l6ZSk7CisJCQlpZiAoYXR0
ci0+c2l6ZSA8IG9sZHNpemUpCisJCQkJdHJ1bmNhdGVfcGFnZWNhY2hlKGlub2RlLCBhdHRyLT5z
aXplKTsKIAkJCWlmICghZmMtPmV4cGxpY2l0X2ludmFsX2RhdGEpCiAJCQkJaW52YWwgPSB0cnVl
OwogCQl9IGVsc2UgaWYgKGZjLT5hdXRvX2ludmFsX2RhdGEpIHsKLS0tIGEvbW0vZmlsZW1hcC5j
CisrKyBiL21tL2ZpbGVtYXAuYwpAQCAtMjkwMyw2ICsyOTAzLDE3IEBACiAKIAkJCWNvcGllZCA9
IGNvcHlfZm9saW9fdG9faXRlcihmb2xpbywgb2Zmc2V0LCBieXRlcywgaXRlcik7CiAKKwkJCS8q
CisJCQkgKiBJZiBhIGZpbGUgaGFzIGdyb3duIG9uIGEgc2VydmVyLCB0aGUgZmlsZSBzeXN0ZW0K
KwkJCSAqIGRyb3BzIHRoZSBmb2xpbyB3aXRoIHRoZSBvbGQgRU9GIGJlZm9yZSBpdCB1cGRhdGVz
CisJCQkgKiBpX3NpemUuICBUaGVuIHdlIG1heSBoYXZlIGNvcGllZCB0aGUgemVyb3MgYWZ0ZXIg
dGhlCisJCQkgKiBvbGQgRU9GOiByZWFkIGFnYWluLgorCQkJICovCisJCQlpZiAodW5saWtlbHko
IVJFQURfT05DRShmb2xpby0+bWFwcGluZykpKSB7CisJCQkJaW92X2l0ZXJfcmV2ZXJ0KGl0ZXIs
IGNvcGllZCk7CisJCQkJYnJlYWs7CisJCQl9CisKIAkJCWFscmVhZHlfcmVhZCArPSBjb3BpZWQ7
CiAJCQlpb2NiLT5raV9wb3MgKz0gY29waWVkOwogCQkJbGFzdF9wb3MgPSBpb2NiLT5raV9wb3M7
Cg==
--00000000000026de1606638d96c3
Content-Type: text/x-csrc; charset="US-ASCII"; name="grow.c"
Content-Disposition: attachment; filename="grow.c"
Content-Transfer-Encoding: base64
Content-ID: <f_my4r3jrg0>
X-Attachment-Id: f_my4r3jrg0

LyogZ3Jvdy5jOiBhIGZpbGUgZ3Jvd3Mgb24gdGhlIHNlcnZlciBvZiBhIEZVU0UgZmlsZSBzeXN0
ZW07IGRvIHByb2dyYW1zIGdldCB6ZXJvcyBpbnN0ZWFkIG9mIHRoZSBuZXcgZGF0YT8gIE5vIGxp
YmZ1c2U6IHRoaXMgaXMgc2VydmVyIGFuZCBjbGllbnQuCiAqIGNjIC1PMiAtcHRocmVhZCAtbyBn
cm93IGdyb3cuYyAmJiB1bnNoYXJlIC1Vcm0gLS1wcm9wYWdhdGlvbiBzbGF2ZSAuL2dyb3cgW3Jv
dW5kc10gW2Nhc2VdIFtyZWFkZXJzIGluIGNhc2UgMl0gICAgICAob3IgYXMgcm9vdCkKICogVGhl
IGZpbGUgaG9sZHMgbm8gemVybyBieXRlLiAgSXQgaGFzIDEwMDAgYnl0ZXMsIHRoZW4gMzAwMCBv
biB0aGUgc2VydmVyLCB0aGVuIHN0YXR4KCkgdGVsbHMgdGhlIGtlcm5lbC4gIEV4aXQgMSA9IHpl
cm9zLiAqLwojZGVmaW5lIF9HTlVfU09VUkNFCiNpbmNsdWRlIDxlcnJuby5oPgojaW5jbHVkZSA8
ZmNudGwuaD4KI2luY2x1ZGUgPGxpbnV4L2Z1c2UuaD4KI2luY2x1ZGUgPHB0aHJlYWQuaD4KI2lu
Y2x1ZGUgPHNpZ25hbC5oPgojaW5jbHVkZSA8c3RkaW8uaD4KI2luY2x1ZGUgPHN0ZGxpYi5oPgoj
aW5jbHVkZSA8c3RyaW5nLmg+CiNpbmNsdWRlIDxzeXMvbW1hbi5oPgojaW5jbHVkZSA8c3lzL21v
dW50Lmg+CiNpbmNsdWRlIDxzeXMvc3RhdC5oPgojaW5jbHVkZSA8c3lzL3Vpby5oPgojaW5jbHVk
ZSA8dW5pc3RkLmg+CgpzdGF0aWMgaW50IGRldiwgZmQsIHJlYWRlcnMgPSAxOwpzdGF0aWMgY2hh
ciBkYXRhWzQwOTZdLCBwYXRoWzY0XTsKc3RhdGljIHZvbGF0aWxlIGludCBzaXplLCBnZXRhdHRy
cywgaGVsZCwgc3RvcDsKLyogaG9sZDogMSA9IGFuc3dlciBhIFJFQUQgd2l0aCB0aGUgZGF0YSBv
ZiBub3csIGJ1dCBsYXRlcjsgMiA9IGxvb2sgYXQgdGhlIGRhdGEgbGF0ZXIsIHRvbzsgMyA9IGhv
bGQgYmFjayBhIFdSSVRFICovCnN0YXRpYyB2b2xhdGlsZSBpbnQgaG9sZDsKc3RhdGljIHN0cnVj
dCB7IHN0cnVjdCBmdXNlX291dF9oZWFkZXIgaDsgY2hhciBiWzQwOTZdOyB9IGxhdGU7CgpzdGF0
aWMgdm9pZCByZXBseSh1aW50NjRfdCBpZCwgY29uc3Qgdm9pZCAqYiwgc2l6ZV90IG4pCnsKCXN0
cnVjdCBmdXNlX291dF9oZWFkZXIgaCA9IHsgc2l6ZW9mKGgpICsgbiwgMCwgaWQgfTsKCXN0cnVj
dCBpb3ZlYyB2WzJdID0geyB7ICZoLCBzaXplb2YoaCkgfSwgeyAodm9pZCAqKWIsIG4gfSB9OwoJ
aWYgKHdyaXRldihkZXYsIHYsIDIpIDwgMCAmJiBlcnJubyAhPSBFTk9FTlQpIHBlcnJvcigicmVw
bHkiKTsKfQpzdGF0aWMgc3RydWN0IGZ1c2VfYXR0ciBhdHRyKHVpbnQ2NF90IGlubykKewoJc3Ry
dWN0IGZ1c2VfYXR0ciBhID0geyAuaW5vID0gaW5vLCAubmxpbmsgPSAxLCAuc2l6ZSA9IGlubyA9
PSAxID8gMCA6IHNpemUsIC5tb2RlID0gaW5vID09IDEgPyBTX0lGRElSIHwgMDc1NSA6IFNfSUZS
RUcgfCAwNjQ0IH07CglyZXR1cm4gYTsKfQpzdGF0aWMgdm9pZCBmaWxsX2xhdGUodm9pZCkgeyBt
ZW1jcHkobGF0ZS5iLCBkYXRhLCBzaXplKTsgbGF0ZS5oLmxlbiA9IHNpemVvZihsYXRlLmgpICsg
c2l6ZTsgfQoKc3RhdGljIHZvaWQgKnNlcnZlcih2b2lkICp1KQp7CglzdGF0aWMgdW5pb24geyBz
dHJ1Y3QgZnVzZV9pbl9oZWFkZXIgaDsgY2hhciBiWzEgPDwgMjBdOyB9IHI7Cgl3aGlsZSAocmVh
ZChkZXYsICZyLCBzaXplb2YocikpID4gMCkgewoJCXZvaWQgKmFyZyA9ICZyLmggKyAxOwoJCXN3
aXRjaCAoci5oLm9wY29kZSkgewoJCWNhc2UgRlVTRV9JTklUOiB7CgkJCXN0cnVjdCBmdXNlX2lu
aXRfb3V0IG8gPSB7IC5tYWpvciA9IDcsIC5taW5vciA9IDMxLCAubWF4X3dyaXRlID0gNDA5Niwg
Lm1heF9iYWNrZ3JvdW5kID0gOSwgLmNvbmdlc3Rpb25fdGhyZXNob2xkID0gOSB9OwoJCQlyZXBs
eShyLmgudW5pcXVlLCAmbywgc2l6ZW9mKG8pKTsgYnJlYWs7IH0KCQljYXNlIEZVU0VfTE9PS1VQ
OiB7CgkJCXN0cnVjdCBmdXNlX2VudHJ5X291dCBvID0geyAubm9kZWlkID0gMiwgLmVudHJ5X3Zh
bGlkID0gMzYwMCwgLmF0dHJfdmFsaWQgPSAzNjAwLCAuYXR0ciA9IGF0dHIoMikgfTsKCQkJcmVw
bHkoci5oLnVuaXF1ZSwgJm8sIHNpemVvZihvKSk7IGJyZWFrOyB9CgkJY2FzZSBGVVNFX0dFVEFU
VFI6IHsKCQkJc3RydWN0IGZ1c2VfYXR0cl9vdXQgbyA9IHsgLmF0dHJfdmFsaWQgPSAzNjAwLCAu
YXR0ciA9IGF0dHIoci5oLm5vZGVpZCkgfTsKCQkJcmVwbHkoci5oLnVuaXF1ZSwgJm8sIHNpemVv
ZihvKSk7IGdldGF0dHJzKys7IGJyZWFrOyB9CgkJY2FzZSBGVVNFX09QRU46IHsgc3RydWN0IGZ1
c2Vfb3Blbl9vdXQgbyA9IHsgMCB9OyByZXBseShyLmgudW5pcXVlLCAmbywgc2l6ZW9mKG8pKTsg
YnJlYWs7IH0KCQljYXNlIEZVU0VfUkVBRDoKCQkJaWYgKGhvbGQgPT0gMSB8fCBob2xkID09IDIp
IHsgbGF0ZS5oLnVuaXF1ZSA9IHIuaC51bmlxdWU7IGlmIChob2xkID09IDEpIGZpbGxfbGF0ZSgp
OyBoZWxkID0gMTsgYnJlYWs7IH0KCQkJcmVwbHkoci5oLnVuaXF1ZSwgZGF0YSwgc2l6ZSk7IGJy
ZWFrOwoJCWNhc2UgRlVTRV9XUklURTogewoJCQlzdHJ1Y3QgZnVzZV93cml0ZV9pbiAqdyA9IGFy
Zzsgc3RydWN0IGZ1c2Vfd3JpdGVfb3V0IG8gPSB7IC5zaXplID0gdy0+c2l6ZSB9OwoJCQlpZiAo
aG9sZCA9PSAzKSB7IG1lbWNweShsYXRlLmIsICZvLCBzaXplb2YobykpOyBsYXRlLmgubGVuID0g
c2l6ZW9mKGxhdGUuaCkgKyBzaXplb2Yobyk7IGxhdGUuaC51bmlxdWUgPSByLmgudW5pcXVlOyBo
ZWxkID0gMTsgYnJlYWs7IH0KCQkJbWVtY3B5KGRhdGEgKyB3LT5vZmZzZXQsIHcgKyAxLCB3LT5z
aXplKTsgcmVwbHkoci5oLnVuaXF1ZSwgJm8sIHNpemVvZihvKSk7IGJyZWFrOyB9CgkJY2FzZSBG
VVNFX0ZPUkdFVDogY2FzZSBGVVNFX0JBVENIX0ZPUkdFVDogYnJlYWs7CgkJY2FzZSBGVVNFX0ZM
VVNIOiBjYXNlIEZVU0VfUkVMRUFTRTogY2FzZSBGVVNFX0ZTWU5DOiByZXBseShyLmgudW5pcXVl
LCBOVUxMLCAwKTsgYnJlYWs7CgkJZGVmYXVsdDogeyBzdHJ1Y3QgZnVzZV9vdXRfaGVhZGVyIGgg
PSB7IHNpemVvZihoKSwgLUVOT1NZUywgci5oLnVuaXF1ZSB9OyBpZiAod3JpdGUoZGV2LCAmaCwg
c2l6ZW9mKGgpKSA8IDApIHBlcnJvcigicmVwbHkiKTsgfQoJCX0KCX0KCXJldHVybiB1Owp9CnN0
YXRpYyB2b2lkICpsZWFybih2b2lkICp1KQp7CglzdHJ1Y3Qgc3RhdHggczsKCXN0YXR4KEFUX0ZE
Q1dELCBwYXRoLCBBVF9TVEFUWF9GT1JDRV9TWU5DLCBTVEFUWF9CQVNJQ19TVEFUUywgJnMpOyBy
ZXR1cm4gdTsKfQpzdGF0aWMgdm9pZCBncm93KGludCBuKSB7IG1lbXNldChkYXRhLCAnbicsIG4p
OyBfX3N5bmNfc3luY2hyb25pemUoKTsgc2l6ZSA9IG47IH0Kc3RhdGljIHZvaWQgcmVzZXQodm9p
ZCkgeyBzaXplID0gMTAwMDsgbGVhcm4oTlVMTCk7IH0Kc3RhdGljIGludCB6ZXJvcyhjb25zdCBj
aGFyICpiLCBpbnQgbikgeyByZXR1cm4gbiA+IDAgJiYgbWVtY2hyKGIsIDAsIG4pICE9IE5VTEw7
IH0KLyogbGV0IHRoZSBrZXJuZWwgbGVhcm4gdGhlIHNpemUgaW4gYW5vdGhlciB0aHJlYWQsIGFz
IHRoYXQgbWF5IHdhaXQgZm9yIGEgUkVBRCB1bmRlciB3YXkgKi8Kc3RhdGljIHB0aHJlYWRfdCBz
dGFydF9sZWFybmluZyh2b2lkKQp7CglwdGhyZWFkX3QgdDsgaW50IGcgPSBnZXRhdHRyczsKCXB0
aHJlYWRfY3JlYXRlKCZ0LCBOVUxMLCBsZWFybiwgTlVMTCk7Cgl3aGlsZSAoZ2V0YXR0cnMgPT0g
ZykgdXNsZWVwKDUwKTsKCXVzbGVlcCgxMDAwKTsgcmV0dXJuIHQ7Cn0Kc3RhdGljIHZvaWQgKnJl
YWRfb25jZSh2b2lkICp1KSB7IHN0YXRpYyBjaGFyIGJbNDA5Nl07IHJldHVybiAodm9pZCAqKShs
b25nKXplcm9zKGIsIHByZWFkKGZkLCBiLCBzaXplb2YoYiksIDApKTsgfQpzdGF0aWMgdm9pZCAq
cmVhZF9vbih2b2lkICp1KQp7CgljaGFyIGJbNDA5Nl07IGxvbmcgeiA9IDA7IGludCBuOwoJZG8g
eyBuID0gcHJlYWQoZmQsIGIsIHNpemVvZihiKSwgMCk7IHogfD0gemVyb3MoYiwgbik7IH0gd2hp
bGUgKCh1IHx8IG4gPCAzMDAwKSAmJiAhc3RvcCk7CglyZXR1cm4gKHZvaWQgKil6Owp9CnN0YXRp
YyB2b2lkIHJlbGVhc2Uodm9pZCkgeyBob2xkID0gMDsgaWYgKGxhdGUuaC5sZW4gPT0gc2l6ZW9m
KGxhdGUuaCkgKyBzaXplb2Yoc3RydWN0IGZ1c2Vfd3JpdGVfb3V0KSkgZ3JvdygzMDAwKTsgaWYg
KHdyaXRlKGRldiwgJmxhdGUsIGxhdGUuaC5sZW4pIDwgMCkgcGVycm9yKCJsYXRlIHJlcGx5Iik7
IH0Kc3RhdGljIHZvaWQgKnJlbGVhc2VfbGF0ZXIodm9pZCAqdSkgeyB1c2xlZXAoNTAwMCk7IHJl
bGVhc2UoKTsgcmV0dXJuIHU7IH0Kc3RhdGljIHZvaWQgKmFwcGVuZCh2b2lkICp1KSB7IGNoYXIg
YlsyMDAwXTsgbWVtc2V0KGIsICduJywgc2l6ZW9mKGIpKTsgaWYgKHB3cml0ZShmZCwgYiwgc2l6
ZW9mKGIpLCAxMDAwKSAhPSBzaXplb2YoYikpIHBlcnJvcigicHdyaXRlIik7IHJldHVybiB1OyB9
CgpzdGF0aWMgbG9uZyByb3VuZF9vZihpbnQgYykKewoJcHRocmVhZF90IHIsIGEsIGIsIHJzWzk5
XTsgdm9pZCAqeiA9IE5VTEwsICp6MTsgY2hhciBidWZbNDA5Nl07IGNoYXIgKm07IGludCBmOwoJ
cmVzZXQoKTsgaGVsZCA9IDA7Cglzd2l0Y2ggKGMpIHsKCWNhc2UgMToJLyogYSBSRUFEIGlzIHVu
ZGVyIHdheSwgYW5zd2VyZWQgd2l0aCB0aGUgMTAwMCBieXRlcyBvZiBiZWZvcmUgKi8KCQlob2xk
ID0gMTsgcHRocmVhZF9jcmVhdGUoJnIsIE5VTEwsIHJlYWRfb25jZSwgTlVMTCk7IHdoaWxlICgh
aGVsZCkgdXNsZWVwKDUwKTsKCQlncm93KDMwMDApOyBhID0gc3RhcnRfbGVhcm5pbmcoKTsgcmVs
ZWFzZSgpOyBwdGhyZWFkX2pvaW4ociwgJnopOyBwdGhyZWFkX2pvaW4oYSwgTlVMTCk7IHJldHVy
biAobG9uZyl6OwoJY2FzZSAyOgkvKiB0aGUgcGFnZSBpcyBpbiB0aGUgY2FjaGUgKi8KCQlzdG9w
ID0gMDsgcHJlYWQoZmQsIGJ1ZiwgMSwgMCk7IGZvciAoaW50IGkgPSAwOyBpIDwgcmVhZGVyczsg
aSsrKSBwdGhyZWFkX2NyZWF0ZSgmcnNbaV0sIE5VTEwsIHJlYWRfb24sIE5VTEwpOwoJCXVzbGVl
cCgxMDApOyBncm93KDMwMDApOyBsZWFybihOVUxMKTsgc3RvcCA9IDE7CgkJZm9yIChpbnQgaSA9
IDA7IGkgPCByZWFkZXJzOyBpKyspIHsgcHRocmVhZF9qb2luKHJzW2ldLCAmejEpOyBpZiAoejEp
IHogPSB6MTsgfSByZXR1cm4gKGxvbmcpejsKCWNhc2UgMzoJLyogYSBSRUFEIGlzIHVuZGVyIHdh
eSBhbmQgaXMgYW5zd2VyZWQgd2l0aCBhbGwgMzAwMCBieXRlcywgYnV0IHNvbWVib2R5IGVsc2Ug
bGVhcm5lZCBhIHNpemUgaW4gYmV0d2VlbiAqLwoJCWhvbGQgPSAyOyBzdG9wID0gMDsgcHRocmVh
ZF9jcmVhdGUoJnIsIE5VTEwsIHJlYWRfb24sICh2b2lkICopMSk7IHdoaWxlICghaGVsZCkgdXNs
ZWVwKDUwKTsKCQlncm93KDIwMDApOyBhID0gc3RhcnRfbGVhcm5pbmcoKTsgZ3JvdygzMDAwKTsg
YiA9IHN0YXJ0X2xlYXJuaW5nKCk7IGZpbGxfbGF0ZSgpOyByZWxlYXNlKCk7CgkJcHRocmVhZF9q
b2luKGEsIE5VTEwpOyBwdGhyZWFkX2pvaW4oYiwgTlVMTCk7IHN0b3AgPSAxOyBwdGhyZWFkX2pv
aW4ociwgJnopOyByZXR1cm4gKGxvbmcpejsKCWNhc2UgNDoJLyogYSBwcm9ncmFtIGhhcyB3cml0
dGVuIHRvIHRoZSBmaXJzdCBieXRlIHRocm91Z2ggYSBtYXBwaW5nOiB3aGF0IGlzIG9uIHRoZSBz
ZXJ2ZXIgYWZ0ZXJ3YXJkcz8gKi8KCQltID0gbW1hcChOVUxMLCAxMDAwLCBQUk9UX1JFQUQgfCBQ
Uk9UX1dSSVRFLCBNQVBfU0hBUkVELCBmZCwgMCk7IG1bMF0gPSAnbSc7CgkJZ3JvdygzMDAwKTsg
bGVhcm4oTlVMTCk7IG1zeW5jKG0sIDEwMDAsIE1TX1NZTkMpOyBtdW5tYXAobSwgMTAwMCk7IHJl
dHVybiB6ZXJvcyhkYXRhLCAzMDAwKTsKCWRlZmF1bHQ6IC8qIG5vIGdyb3d0aCBvbiB0aGUgc2Vy
dmVyOiBhIFdSSVRFIGlzIHVuZGVyIHdheSwgYW5vdGhlciBwcm9ncmFtIG9wZW5zIGFuZCByZWFk
cyB0aGUgZmlsZTsgd2hhdCBkb2VzIGEgcmVhZCBnaXZlIGFmdGVyIHdyaXRlKCkgaGFzIHJldHVy
bmVkPyAqLwoJCXByZWFkKGZkLCBidWYsIDEsIDApOyBob2xkID0gMzsgcHRocmVhZF9jcmVhdGUo
JmEsIE5VTEwsIGFwcGVuZCwgTlVMTCk7IHdoaWxlICghaGVsZCkgdXNsZWVwKDUwKTsKCQlob2xk
ID0gMDsgcHRocmVhZF9jcmVhdGUoJmIsIE5VTEwsIHJlbGVhc2VfbGF0ZXIsIE5VTEwpOyBmID0g
b3BlbihwYXRoLCBPX1JET05MWSk7IHByZWFkKGYsIGJ1Ziwgc2l6ZW9mKGJ1ZiksIDApOwoJCXB0
aHJlYWRfam9pbihiLCBOVUxMKTsgcHRocmVhZF9qb2luKGEsIE5VTEwpOyB6ID0gKHZvaWQgKiko
bG9uZyl6ZXJvcyhidWYsIHByZWFkKGZkLCBidWYsIHNpemVvZihidWYpLCAwKSk7IGNsb3NlKGYp
OyByZXR1cm4gKGxvbmcpejsKCX0KfQppbnQgbWFpbihpbnQgYXJnYywgY2hhciAqKmFyZ3YpCnsK
CXN0YXRpYyBjb25zdCBjaGFyICpuYW1lW10gPSB7ICIiLCAiUkVBRCB1bmRlciB3YXksIHNob3J0
IGFuc3dlciIsICJwYWdlIGluIHRoZSBjYWNoZSIsICJSRUFEIHVuZGVyIHdheSwgZnVsbCBhbnN3
ZXIsIHR3byBzaXplcyIsICJtYXBwaW5nLCB6ZXJvcyBvbiB0aGUgc2VydmVyIiwKCQkiV1JJVEUg
dW5kZXIgd2F5LCBvcGVuZWQgYWdhaW4gKG5vIGdyb3d0aCBvbiB0aGUgc2VydmVyKSIgfTsKCWlu
dCBuID0gYXJnYyA+IDEgPyBhdG9pKGFyZ3ZbMV0pIDogMTAwMCwgb25seSA9IGFyZ2MgPiAyID8g
YXRvaShhcmd2WzJdKSA6IDAsIGJhZCA9IDA7CglpZiAoYXJnYyA+IDMpIHJlYWRlcnMgPSBhdG9p
KGFyZ3ZbM10pIDwgOTkgPyBhdG9pKGFyZ3ZbM10pIDogOTk7CgljaGFyIG9bOTldLCBkaXJbXSA9
ICIvdG1wL2dyb3cuWFhYWFhYIjsgcHRocmVhZF90IHQ7CglkZXYgPSBvcGVuKCIvZGV2L2Z1c2Ui
LCBPX1JEV1IpOyBpZiAoZGV2IDwgMCB8fCAhbWtkdGVtcChkaXIpKSB7IHBlcnJvcigiL2Rldi9m
dXNlIik7IHJldHVybiAyOyB9CglzcHJpbnRmKG8sICJmZD0lZCxyb290bW9kZT00MDAwMCx1c2Vy
X2lkPSVkLGdyb3VwX2lkPSVkIiwgZGV2LCBnZXRldWlkKCksIGdldGVnaWQoKSk7CglpZiAobW91
bnQoImdyb3ciLCBkaXIsICJmdXNlIiwgMCwgbykpIHsgcGVycm9yKCJtb3VudCIpOyByZXR1cm4g
MjsgfQoJLyogYSByZXF1ZXN0IHdpdGhvdXQgYW4gYW5zd2VyIGNhbm5vdCBiZSBraWxsZWQ6IHRo
aXMgY2hpbGQgZW5kcyB0aGUgY29ubmVjdGlvbiBhZnRlciA1IG1pbnV0ZXMgKi8KCWludCBkb2cg
PSBmb3JrKCk7IGlmICghZG9nKSB7IGNsb3NlKGRldik7IHNsZWVwKDMwMCk7IHVtb3VudDIoZGly
LCBNTlRfRk9SQ0UpOyBfZXhpdCgwKTsgfQoJcHRocmVhZF9jcmVhdGUoJnQsIE5VTEwsIHNlcnZl
ciwgTlVMTCk7IGdyb3coMTAwMCk7IHNwcmludGYocGF0aCwgIiVzL2YiLCBkaXIpOwoJZmQgPSBv
cGVuKHBhdGgsIE9fUkRXUik7IGlmIChmZCA8IDApIHsgcGVycm9yKHBhdGgpOyByZXR1cm4gMjsg
fQoJZm9yIChpbnQgYyA9IDE7IGMgPD0gNTsgYysrKSBpZiAoIW9ubHkgfHwgYyA9PSBvbmx5KSB7
CgkJbG9uZyB6ID0gMDsgZm9yIChpbnQgaSA9IDA7IGkgPCBuOyBpKyspIHogKz0gcm91bmRfb2Yo
Yyk7CgkJcHJpbnRmKCIlZCAlLTU3cyB6ZXJvcyBpbiAlbGQgb2YgJWRcbiIsIGMsIG5hbWVbY10s
IHosIG4pOyBmZmx1c2goc3Rkb3V0KTsgYmFkIHw9IHogPiAwOwoJfQoJLyogTU5UX0ZPUkNFIGVu
ZHMgdGhlIGNvbm5lY3Rpb246IGVsc2UgZXhpdCgpIHdhaXRzIGZvciBhbiBhbnN3ZXIgdG8gRkxV
U0ggdGhhdCBub2JvZHkgZ2l2ZXMgKi8KCWtpbGwoZG9nLCBTSUdLSUxMKTsgdW1vdW50MihkaXIs
IE1OVF9GT1JDRSk7IHVtb3VudDIoZGlyLCBNTlRfREVUQUNIKTsgcm1kaXIoZGlyKTsgX2V4aXQo
YmFkKTsKfQo=
--00000000000026de1606638d96c3--
