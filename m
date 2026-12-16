Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431577;
	b=q7xlKoWcxUciuXY6tQB7oMFvyywCNeGaFXhispBfAbsWaIZ7dgTSAmXBbXpRgfq6VJt1
	 t3cwocVaIQY8mr7alnS8huPd2n9V/LaflPE/sc2xkDlSZWi0aSyFo2jjp9H0G7F0gIeKv
	 YTL/LhfGgcZRwYtLZq9GIBzszjc+d4CrKaVzw10b2i5DIw79hNICVru9C3Vzv5+jMAmwW
	 MLJPdx6uEhIULL+UWtzsjy9geHrlvTmE2z8R1uE5NAAWCkfIXVLup+dXidjNUjgEyclyb
	 KMJ+2IQ3ZsTbIcOzil1UTdVDaVkpLNZpQC9zMYCwpgGj+/Fh7mZzEz7Mjeu/OjPGG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431577;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=NyKAqHCNf9W/LNitkudoM7PhkIeVYlLa+tJTi/+CA0Y=;
	b=jPSDchmiUnSnJCm4gmLBOvtqgLjOCxv8wdgsSNiM/AG5PIX6KSY0M4qnp40r1AOmSdPQ
	 KBId2S06yrQvWr+zNBUDxz5eW9Si+KQhSLpV0YkH6GrqQmnDa5hewzQkX/B7Qc2NtU3hU
	 TNC5ZEPjdNp+bU+e6Q5ooah06VjUo/kfX4mmWEBjcdrWPR75zC/ekYVX/APbZQMyFPTWD
	 NI+J6igETwRGhOClKA/2lEDjrFjqjALsdm1YgFulNWcH+DIT4XGhl1SZUtC/S02nd0Su+
	 udqdOiPpwvf560bJ/KenDkFwKYwgV+Gmby4UlrlgcD6u+OO668fcAykn2D9AXmGSDdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=fEVadP7o;
	arc=none smtp.remote-ip=109.224.244.117
Received: from mail-244117.protonmail.ch (mail-244117.protonmail.ch [109.224.244.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BA4606A31D
	for <fuse-devel@lists.linux.dev>; Wed, 16 Dec 2026 14:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=fEVadP7o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797431563; x=1797690763;
	bh=NyKAqHCNf9W/LNitkudoM7PhkIeVYlLa+tJTi/+CA0Y=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=fEVadP7ozYcCnNjSfTGsYPn4Lk7wh7AEHwOjSWfHKwHDQec/x4CkfBIvjT2IM82sK
	 v3cvcmE5DX73Ze5mo8to2NFy4SomOPQ5kJIDKaoMGkS8LpC9YzDed4GuneuWBlfMId
	 xrDFraWZkyud9V8K0Z+va128tNO8HUxqrYidkqkgF2oTOz936l4aPv4iobTRfZIT+b
	 iUbD+khoth2C72EA85aGowEGcVWH3d19LIkO83ZCtaK76XpXX1PKmNIGU3GmSnm4fK
	 bDn7jP67MewPcDbMDQNZY4mfk3Ipc99hP8U7wdKhhaC5i/mrIwGnVVCsWtQ3MSKIbK
	 YMkk2k7V9+44Q==
Date: Wed, 16 Dec 2026 14:32:35 +0000
To: Joanne Koong <joannelkoong@gmail.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Bernd Schubert <bernd@bsbernd.com>, "fuse-devel@lists.linux.dev" <fuse-devel@lists.linux.dev>
Subject: [libfuse] zero_copy_v7 branch: wrong data on zero-copy reads and writes
Message-ID: <ebfRTFG2HXFFO_he0mUbbrm3UfXxz9MzgsRk8SgCrfwtBwaZ391vkLsUTCsUdqHmJU8f84f7PGL0BqBqzsrosvJJYD6vdoPvv_cTxgreGfs=@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: ccbda32a0842437ea7b6fe329fc5f2c0fcfc6b3a
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="b1=_bpgwET9HyJHomyfq10VeW943ZeLpJ0Oo276tWgav6Y"

--b1=_bpgwET9HyJHomyfq10VeW943ZeLpJ0Oo276tWgav6Y
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Joanne,

I have been testing fuse io-uring zero-copy with your libfuse zero_copy_v7
branch (42950a8) on v7.4-rc7. With passthrough_hp and io_uring_zero_copy,
reads return the full length but never fill the caller's pages, and writes
to an existing file put wrong data in the underlying file. No error is
reported in either case. This appears to be a libfuse issue. No kernel
changes are needed to fix it.

I know the branch is a draft, and upstream libfuse does not have this code.
I am reporting it in case it helps before you submit the libfuse part.

The cause is that fi->zerocopy does not survive past open. sfs_open() sets
it, but _do_read(), _do_write() and _do_write_buf() build a new, zeroed
fuse_file_info for every request. do_read() and do_write_buf() in
passthrough_hp therefore never take the zero-copy path. They use the
bufpool payload instead, which a zero-copy request does not have.

The kernel already indicates which requests are zero-copied through
FUSE_URING_ENT_ZERO_COPY in ent_in_out->flags, but the library does not
check it. The attached diff saves that flag for each request and sets
fi.zerocopy accordingly. No changes to passthrough_hp are needed.

The attached script compares 1 MiB reads and writes against the files on
the underlying tmpfs:

                              42950a8        with the diff
  read, O_DIRECT              all wrong      ok
  read, buffered              all wrong      ok
  write existing, O_DIRECT    all wrong      ok
  write existing, buffered    all wrong      ok
  write created, O_DIRECT     ok             ok
  write created, buffered     ok             ok

Newly created files are fine because sfs_create() does not request
zero-copy. Run with:

  sudo ./zc-repro.py build/example/passthrough_hp

passthrough_hp may also abort with "Received invalid commit_id=3D0" at
unmount. That is a separate issue in this branch, and current libfuse
master no longer handles failed CQEs that way.

There is also a smaller issue with option parsing in this branch.
io_uring_bufpool, io_uring_registered_buffers and io_uring_zero_copy are
bool fields, but fuse_opt stores an int, overwriting the adjacent q_depth
field when setting io_uring_zero_copy. Passing "-o io_uring_zero_copy"
alone or after io_uring_q_depth=3D8 results in:

  io-uring queue depth must be > 0

It only works if io_uring_q_depth comes last. The attached diff does not
address this issue.

The cover letter of the v7 kernel series [1] uses the same passthrough_hp
options. If those zero-copy numbers came from this version of the branch,
they may be worth running again.

Feel free to use the diff in any way you like.

Thanks,
Yun

[1] https://lore.kernel.org/fuse-devel/20260814185946.3679478-1-joannelkoon=
g@gmail.com/
--b1=_bpgwET9HyJHomyfq10VeW943ZeLpJ0Oo276tWgav6Y
Content-Type: text/x-patch; name=libfuse-zero-copy-flag.diff
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=libfuse-zero-copy-flag.diff

ZGlmZiAtLWdpdCBhL2xpYi9mdXNlX2xvd2xldmVsLmMgYi9saWIvZnVzZV9sb3dsZXZlbC5jCmlu
ZGV4IDFlNTIxMmYuLmEyMDAzMTAgMTAwNjQ0Ci0tLSBhL2xpYi9mdXNlX2xvd2xldmVsLmMKKysr
IGIvbGliL2Z1c2VfbG93bGV2ZWwuYwpAQCAtMTcxOSw2ICsxNzE5LDcgQEAgc3RhdGljIHZvaWQg
X2RvX3JlYWQoZnVzZV9yZXFfdCByZXEsIGNvbnN0IGZ1c2VfaW5vX3Qgbm9kZWlkLCBjb25zdCB2
b2lkICpvcF9pbiwKIAogCQltZW1zZXQoJmZpLCAwLCBzaXplb2YoZmkpKTsKIAkJZmkuZmggPSBh
cmctPmZoOworCQlmaS56ZXJvY29weSA9IGZ1c2VfdXJpbmdfcmVxX2lzX3plcm9fY29weShyZXEp
OwogCQlpZiAocmVxLT5zZS0+Y29ubi5wcm90b19taW5vciA+PSA5KSB7CiAJCQlmaS5sb2NrX293
bmVyID0gYXJnLT5sb2NrX293bmVyOwogCQkJZmkuZmxhZ3MgPSBhcmctPmZsYWdzOwpAQCAtMTc0
Myw2ICsxNzQ0LDcgQEAgc3RhdGljIHZvaWQgX2RvX3dyaXRlKGZ1c2VfcmVxX3QgcmVxLCBjb25z
dCBmdXNlX2lub190IG5vZGVpZCwKIAltZW1zZXQoJmZpLCAwLCBzaXplb2YoZmkpKTsKIAlmaS5m
aCA9IGFyZy0+Zmg7CiAJZmkud3JpdGVwYWdlID0gKGFyZy0+d3JpdGVfZmxhZ3MgJiBGVVNFX1dS
SVRFX0NBQ0hFKSAhPSAwOworCWZpLnplcm9jb3B5ID0gZnVzZV91cmluZ19yZXFfaXNfemVyb19j
b3B5KHJlcSk7CiAKIAlpZiAocmVxLT5zZS0+Y29ubi5wcm90b19taW5vciA+PSA5KSB7CiAJCWZp
LmxvY2tfb3duZXIgPSBhcmctPmxvY2tfb3duZXI7CkBAIC0xNzc5LDYgKzE3ODEsNyBAQCBzdGF0
aWMgdm9pZCBfZG9fd3JpdGVfYnVmKGZ1c2VfcmVxX3QgcmVxLCBjb25zdCBmdXNlX2lub190IG5v
ZGVpZCwKIAltZW1zZXQoJmZpLCAwLCBzaXplb2YoZmkpKTsKIAlmaS5maCA9IGFyZy0+Zmg7CiAJ
Zmkud3JpdGVwYWdlID0gYXJnLT53cml0ZV9mbGFncyAmIEZVU0VfV1JJVEVfQ0FDSEU7CisJZmku
emVyb2NvcHkgPSBmdXNlX3VyaW5nX3JlcV9pc196ZXJvX2NvcHkocmVxKTsKIAogCWlmIChzZS0+
Y29ubi5wcm90b19taW5vciA+PSA5KSB7CiAJCWZpLmxvY2tfb3duZXIgPSBhcmctPmxvY2tfb3du
ZXI7CmRpZmYgLS1naXQgYS9saWIvZnVzZV91cmluZy5jIGIvbGliL2Z1c2VfdXJpbmcuYwppbmRl
eCBiYjUxOTI3Li40MzBlZjQ2IDEwMDY0NAotLS0gYS9saWIvZnVzZV91cmluZy5jCisrKyBiL2xp
Yi9mdXNlX3VyaW5nLmMKQEAgLTUwLDYgKzUwLDkgQEAgc3RydWN0IGZ1c2VfcmluZ19lbnQgewog
CS8qIGluZGV4IGludG8gc3BhcnNlIGFycmF5IGZvciB6ZXJvIGNvcHkgcGF5bG9hZCAqLwogCXVu
c2lnbmVkIGludCB6ZXJvX2NvcHlfaW5kZXg7CiAKKwkvKiB0aGUga2VybmVsIHJlZ2lzdGVyZWQg
dGhlIHBhZ2VzIG9mIHRoZSBjdXJyZW50IHJlcXVlc3QgKi8KKwlib29sIHJlcV96ZXJvX2NvcHk7
CisKIAkvKiBiZWxvdyBmaWVsZHMgYXJlIG9ubHkgdXNlZCBmb3IgYnVmcG9vbCAvIHplcm8tY29w
eSAqLwogCWJvb2wgY21kX2luX2ZsaWdodDsKIAlib29sIGNtZF93cml0ZTsKQEAgLTY5OCw2ICs3
MDEsNyBAQCBzdGF0aWMgdm9pZCBmdXNlX3VyaW5nX2hhbmRsZV9jcWUoc3RydWN0IGZ1c2Vfcmlu
Z19xdWV1ZSAqcXVldWUsCiAJCWVudC0+b3BfcGF5bG9hZCA9IHF1ZXVlLT5wYXlsb2FkX2FkZHIg
KyBlbnRfaW5fb3V0LT5vZmZzZXQ7CiAKIAllbnQtPnJlcV9jb21taXRfaWQgPSBlbnRfaW5fb3V0
LT5jb21taXRfaWQ7CisJZW50LT5yZXFfemVyb19jb3B5ID0gZW50X2luX291dC0+ZmxhZ3MgJiBG
VVNFX1VSSU5HX0VOVF9aRVJPX0NPUFk7CiAJaWYgKHVubGlrZWx5KGVudC0+cmVxX2NvbW1pdF9p
ZCA9PSAwKSkgewogCQkvKgogCQkgKiBJZiB0aGlzIGhhcHBlbnMga2VybmVsIHdpbGwgbm90IGZp
bmQgdGhlIHJlc3BvbnNlIC0gaXQgd2lsbApAQCAtMTA4Niw2ICsxMDkwLDE0IEBAIHZvaWQgZnVz
ZV91cmluZ193YWtlX3JpbmdfdGhyZWFkcyhzdHJ1Y3QgZnVzZV9zZXNzaW9uICpzZSkKIAkJc2Vt
X3Bvc3QoJnJpbmctPmluaXRfc2VtKTsKIH0KIAorYm9vbCBmdXNlX3VyaW5nX3JlcV9pc196ZXJv
X2NvcHkoZnVzZV9yZXFfdCByZXEpCit7CisJaWYgKCFyZXEtPmZsYWdzLmlzX3VyaW5nKQorCQly
ZXR1cm4gZmFsc2U7CisKKwlyZXR1cm4gY29udGFpbmVyX29mKHJlcSwgc3RydWN0IGZ1c2Vfcmlu
Z19lbnQsIHJlcSktPnJlcV96ZXJvX2NvcHk7Cit9CisKIGludCBmdXNlX3VyaW5nX2RvX3plcm9f
Y29weShmdXNlX3JlcV90IHJlcSwgaW50IGZkLCB2b2lkICpidWYsIG9mZl90IG9mZiwgc2l6ZV90
IGxlbiwgYm9vbCByZWFkKQogewogICAgICAgIHN0cnVjdCBmdXNlX3JpbmdfZW50ICplbnQ7CmRp
ZmYgLS1naXQgYS9saWIvZnVzZV91cmluZ19pLmggYi9saWIvZnVzZV91cmluZ19pLmgKaW5kZXgg
ZTgyYTZkOS4uMmM4YmE4NiAxMDA2NDQKLS0tIGEvbGliL2Z1c2VfdXJpbmdfaS5oCisrKyBiL2xp
Yi9mdXNlX3VyaW5nX2kuaApAQCAtMzEsNiArMzEsNyBAQCB2b2lkIGZ1c2Vfc2Vzc2lvbl9wcm9j
ZXNzX3VyaW5nX2NxZShzdHJ1Y3QgZnVzZV9zZXNzaW9uICpzZSwKIAogc3RydWN0IGZ1c2VfaW5f
aGVhZGVyOwogCitib29sIGZ1c2VfdXJpbmdfcmVxX2lzX3plcm9fY29weShmdXNlX3JlcV90IHJl
cSk7CiBpbnQgZnVzZV91cmluZ19kb196ZXJvX2NvcHkoZnVzZV9yZXFfdCByZXEsIGludCBmZCwg
dm9pZCAqYnVmLCBvZmZfdCBvZmYsIHNpemVfdCBsZW4sIGJvb2wgcmVhZCk7CiBpbnQgZnVzZV91
cmluZ19zdGFydChzdHJ1Y3QgZnVzZV9zZXNzaW9uICpzZSk7CiB2b2lkIGZ1c2VfdXJpbmdfd2Fr
ZV9yaW5nX3RocmVhZHMoc3RydWN0IGZ1c2Vfc2Vzc2lvbiAqc2UpOwpAQCAtNDQsNiArNDUsMTEg
QEAgaW50IGZ1c2Vfc2VuZF9tc2dfdXJpbmcoZnVzZV9yZXFfdCByZXEsIHN0cnVjdCBpb3ZlYyAq
aW92LCBpbnQgY291bnQpOwogCiAjZWxzZSAvLyBIQVZFX1VSSU5HCiAKK3N0YXRpYyBpbmxpbmUg
Ym9vbCBmdXNlX3VyaW5nX3JlcV9pc196ZXJvX2NvcHkoZnVzZV9yZXFfdCByZXEgRlVTRV9WQVJf
VU5VU0VEKQoreworCXJldHVybiBmYWxzZTsKK30KKwogc3RhdGljIGlubGluZSBpbnQgZnVzZV91
cmluZ19zdGFydChzdHJ1Y3QgZnVzZV9zZXNzaW9uICpzZSBGVVNFX1ZBUl9VTlVTRUQpCiB7CiAJ
cmV0dXJuIC1FTk9UU1VQOwo=

--b1=_bpgwET9HyJHomyfq10VeW943ZeLpJ0Oo276tWgav6Y
Content-Type: text/x-python; name=zc-repro.py
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=zc-repro.py

IyEvdXNyL2Jpbi9lbnYgcHl0aG9uMwoiIiJDb21wYXJlIGRhdGEgcmVhZCBhbmQgd3JpdHRlbiB0
aHJvdWdoIGEgemVyby1jb3B5IHBhc3N0aHJvdWdoX2hwIG1vdW50CndpdGggdGhlIGZpbGVzIHVu
ZGVybmVhdGguCgp1c2FnZTogc3VkbyAuL3pjLXJlcHJvLnB5IHBhdGgvdG8vYnVpbGQvZXhhbXBs
ZS9wYXNzdGhyb3VnaF9ocAoKTmVlZHMgYSBrZXJuZWwgd2l0aCBmdXNlIGlvLXVyaW5nIHplcm8t
Y29weS4gU2V0cyBmdXNlLmVuYWJsZV91cmluZz0xIGFuZAp3b3JrcyBpbiBhIG5ldyBkaXJlY3Rv
cnkgdW5kZXIgL3J1biAodG1wZnMpLCB3aGljaCBpdCBsZWF2ZXMgYmVoaW5kLiIiIgppbXBvcnQg
bW1hcAppbXBvcnQgb3MKaW1wb3J0IHN1YnByb2Nlc3MKaW1wb3J0IHN5cwppbXBvcnQgdGVtcGZp
bGUKaW1wb3J0IHRpbWUKCk4gPSAxIDw8IDIwClBBR0UgPSA0MDk2CmJhZCA9IDAKCgpkZWYgYnVm
KGRhdGEpOgogICAgbSA9IG1tYXAubW1hcCgtMSwgbGVuKGRhdGEpKQogICAgbS53cml0ZShkYXRh
KQogICAgcmV0dXJuIG0KCgpkZWYgcmVwb3J0KG5hbWUsIHJldCwgZ290LCB3YW50KToKICAgIGds
b2JhbCBiYWQKICAgIG4gPSBzdW0oZ290W2k6aSArIFBBR0VdICE9IHdhbnRbaTppICsgUEFHRV0g
Zm9yIGkgaW4gcmFuZ2UoMCwgTiwgUEFHRSkpCiAgICBiYWQgKz0gbiA+IDAKICAgIHByaW50KGYi
eydCQUQnIGlmIG4gZWxzZSAnb2sgJ30ge25hbWV9OiByZXR1cm5lZCB7cmV0fSwge259IG9mIHtO
IC8vIFBBR0V9IHBhZ2VzIHdyb25nIiwgZmx1c2g9VHJ1ZSkKCgpkZWYgcHV0KG5hbWUsIGRhdGEp
OgogICAgd2l0aCBvcGVuKGYne3NyY30ve25hbWV9JywgJ3diJykgYXMgZjoKICAgICAgICBmLndy
aXRlKGRhdGEpCgoKZGVmIHJlYWQobmFtZSwgZmxhZ3MpOgogICAgbSA9IGJ1ZihiJ1x4YWEnICog
TikKICAgIGZkID0gb3Mub3BlbihmJ3ttbnR9L3tuYW1lfScsIG9zLk9fUkRPTkxZIHwgZmxhZ3Mp
CiAgICByZXQgPSBvcy5wcmVhZHYoZmQsIFttXSwgMCkKICAgIG9zLmNsb3NlKGZkKQogICAgcmVw
b3J0KGYncmVhZCAge25hbWV9JywgcmV0LCBtWzpdLCB3YW50KQoKCmRlZiB3cml0ZShuYW1lLCBm
bGFncyk6CiAgICBkYXRhID0gb3MudXJhbmRvbShOKQogICAgZmQgPSBvcy5vcGVuKGYne21udH0v
e25hbWV9Jywgb3MuT19SRFdSIHwgZmxhZ3MsIDBvNjQ0KQogICAgcmV0ID0gb3MucHdyaXRldihm
ZCwgW2J1ZihkYXRhKV0sIDApCiAgICBvcy5mc3luYyhmZCkKICAgIG9zLmNsb3NlKGZkKQogICAg
d2l0aCBvcGVuKGYne3NyY30ve25hbWV9JywgJ3JiJykgYXMgZjoKICAgICAgICByZXBvcnQoZid3
cml0ZSB7bmFtZX0nLCByZXQsIGYucmVhZCgpLCBkYXRhKQoKCmlmIGxlbihzeXMuYXJndikgIT0g
MiBvciBvcy5nZXRldWlkKCk6CiAgICBzeXMuZXhpdChfX2RvY19fKQp3aXRoIG9wZW4oJy9zeXMv
bW9kdWxlL2Z1c2UvcGFyYW1ldGVycy9lbmFibGVfdXJpbmcnLCAndycpIGFzIGY6CiAgICBmLndy
aXRlKCcxJykKd29yayA9IHRlbXBmaWxlLm1rZHRlbXAocHJlZml4PSd6Yy1yZXByby4nLCBkaXI9
Jy9ydW4nKQpzcmMsIG1udCA9IHdvcmsgKyAnL3NyYycsIHdvcmsgKyAnL21udCcKb3MubWtkaXIo
c3JjKQpvcy5ta2RpcihtbnQpCndhbnQgPSBvcy51cmFuZG9tKE4pCnB1dCgnZGlyZWN0Jywgd2Fu
dCkKcHV0KCdidWZmZXJlZCcsIHdhbnQpCnB1dCgnZXhpc3RpbmctZGlyZWN0JywgYnl0ZXMoTikp
CnB1dCgnZXhpc3RpbmctYnVmZmVyZWQnLCBieXRlcyhOKSkKZGFlbW9uID0gc3VicHJvY2Vzcy5Q
b3Blbihbc3lzLmFyZ3ZbMV0sIHNyYywgbW50LCAnLS1mb3JlZ3JvdW5kJywgJy0tbm9wYXNzdGhy
b3VnaCcsCiAgICAgICAgICAgICAgICAgICAgICAgICAgICctbycsICdpb191cmluZ196ZXJvX2Nv
cHknLCAnLW8nLCAnaW9fdXJpbmdfcV9kZXB0aD04J10pCndoaWxlIG5vdCBvcy5wYXRoLmlzbW91
bnQobW50KToKICAgIGlmIGRhZW1vbi5wb2xsKCkgaXMgbm90IE5vbmU6CiAgICAgICAgc3lzLmV4
aXQoJ3Bhc3N0aHJvdWdoX2hwIGV4aXRlZCcpCiAgICB0aW1lLnNsZWVwKDAuMDUpCnRpbWUuc2xl
ZXAoMC41KSAgIyBsZXQgdGhlIHJpbmdzIGNvbWUgdXAKdHJ5OgogICAgcmVhZCgnZGlyZWN0Jywg
b3MuT19ESVJFQ1QpCiAgICByZWFkKCdidWZmZXJlZCcsIDApCiAgICB3cml0ZSgnZXhpc3Rpbmct
ZGlyZWN0Jywgb3MuT19ESVJFQ1QpCiAgICB3cml0ZSgnZXhpc3RpbmctYnVmZmVyZWQnLCAwKQog
ICAgd3JpdGUoJ2NyZWF0ZWQtZGlyZWN0Jywgb3MuT19DUkVBVCB8IG9zLk9fRElSRUNUKQogICAg
d3JpdGUoJ2NyZWF0ZWQtYnVmZmVyZWQnLCBvcy5PX0NSRUFUKQpmaW5hbGx5OgogICAgc3VicHJv
Y2Vzcy5ydW4oWyd1bW91bnQnLCBtbnRdKQogICAgZGFlbW9uLndhaXQoKQpwcmludCgnRkFJTEVE
JyBpZiBiYWQgZWxzZSAnUEFTU0VEJykKc3lzLmV4aXQoYmFkID4gMCkK

--b1=_bpgwET9HyJHomyfq10VeW943ZeLpJ0Oo276tWgav6Y--

