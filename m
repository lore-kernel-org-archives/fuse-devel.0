Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667674;
	b=QLQKEqHpS4DeHQhaHs9j23KGGr7zGg8AB95NE/mQMOHIIPVBsmMwnxr9I7YfhP8HSPc7
	 BfrF+ZZmuGzfLv07FNNp8pDUfYiA2VsIQitDCMMx1fR6pjnBicAVNH0mv/l7GvuBZk/3V
	 mVlmJ8aHlfOx+jGxKy9ejUVyiyV+fciYD2jjegKjLoSZ4JtK/ahNek6IwDkquQU27J1zc
	 voMUkOYWPb3PJ6wOTY5lIMZFTxvXoH2JXv69sNQo00yjXcrXpLeOGNp3vpwEpRDVnpJLy
	 uUZnQGpsasxgaOOisgGRaM1FCL7VMQ7hziH8gHqgz+6Yl70mAFnxXmSywaGavlo/1hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0HSQAWQmg++b6WErT3K6MTg1qWMhrmYTSEw633/uIng=;
	b=jpjuc9UTcX7tHuKEaumIq/36HSo3Gd744T5XnV/T5ZaF06SLpSG7AWP12HzkWmUmDSHx
	 S/SC2vh4BY6XCd/PlKt/LhIkuow5Kek6kr3nYJKriHyjE+Ttp0drsQUeyy8docK2WUiEa
	 tY78RZzaD+3mN4A6HgwidYMtayVb1c7Yll1k3JPdT004v9rmxhE+PiPJ5KvHnj0gZibmQ
	 lCWh8vKTtYz7c/Lo8c+twd03HjVAWiNLCCA3b4uMVJKp05HQd0ydXbYYrUtzVp203D7o4
	 Zao2zWcbAbbWztUd3IQj+n1tjU2FLK/DL5W3IB5SXsXPTM8eFiAcin0BVMgp72LI8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YGQLRal1;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FEB606A683
	for <fuse-devel@lists.linux.dev>; Wed, 30 Dec 2026 21:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21FEB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YGQLRal1
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-868699a6158so2886060a34.3
        for <fuse-devel@lists.linux.dev>; Wed, 30 Dec 2026 13:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798667673; x=1799272473; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HSQAWQmg++b6WErT3K6MTg1qWMhrmYTSEw633/uIng=;
        b=YGQLRal1XVt1AkACnZDtov5zrsCiGb1hxp153iTELgFPqJsxUYaTUjmpiOIlK28Zb4
         qdCwHaJ10LBmaXWfrkfOivocm7CB23uyLhMdS6ChWY7XaXbpmAGOthKtKHTDK0gQZDF+
         /uy3VBrbv9wX+jzt4SJw5jleBtQscBUE+nlkXAl8Nv680lM5qvo79KknozQEa9PtuEhF
         Oi316K2O9PZdfcHuymQ3eEJJJECFLY2dQtmpICttoJPSX5OWAgooqRsX8EMIF0jpn24s
         CO0OJ3IigyHaFnH6j2NVe0uzLH5p5803i1OBP8fdOY+/P3MxEAirvipuly44cAnbA3DB
         ZbRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667673; x=1799272473;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HSQAWQmg++b6WErT3K6MTg1qWMhrmYTSEw633/uIng=;
        b=atEYOibzPBopd0eknlFwtgh1p2hTVb0JL1JQGeTm3YtCca23u6yw2XihlIuAGb3GVU
         W4ZPK/l9V756cOPMuDBzo7fSkeVwaSscFWWLBNMEbFJzoeRUXpR8c79icBFcUqN8olSq
         gnYqwelaFlxSDYHFOOabKQYJAo7dvcQFDuXiOxPUry2x+sP1oagga5FIp4RB4a0Sr93l
         IlPKUmrkp8WMqmOYbShxMWzFLTPYgoUrTv8PTLHhAB9tO2kgxAwWjwkd0LyIPn/TVDuk
         HO4aQZbnD4wEBXsmcTEdbbdSZEWGqw8EIJGRHdUvqaO/Lp7Xu66XV9wPMtOH9coMa+gw
         ukSw==
X-Forwarded-Encrypted: i=1; AL+hErHCF1WL+VIzVoaCx/JwcYlKedG0BmeceibLzq6lDp/hQ082DoRQNAlOUOj8JbKcAnoYPINtQY+ZsXRR@lists.linux.dev
X-Gm-Message-State: AB4q+uFGffQ7gX9rCEez2p/d3X6L4tmqAWX4xveHJEFi6kZesSiyAXB0
	XuWcYWsGNqtQOrzEc79SPU4WW9BCiWCsIkuuJGCf55HrhcHqz+WUCadpTLu9RgPk5tv9+ncktu5
	pZMZz1s2boA==
X-Received: from jabay1.prod.google.com ([2002:a05:6638:4101:b0:624:d051:f90c])
 (user=wfelipe job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c233:b0:582:4a0d:8cd3
 with SMTP id 5614622812f47-589a4a6914cmr22052505b6e.44.1798667672809; Wed, 30
 Dec 2026 13:54:32 -0800 (PST)
Date: Wed, 30 Dec 2026 21:53:58 +0000
In-Reply-To: <20250610045321.4030262-2-senozhatsky@chromium.org>
X-Mailing-List: fuse-devel@lists.linux.dev
List-Id: <fuse-devel.lists.linux.dev>
List-Post: <mailto:fuse-devel@lists.linux.dev>
List-Help: <mailto:fuse-devel+help@lists.linux.dev>
List-Subscribe: <mailto:fuse-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:fuse-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:fuse-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20250610045321.4030262-1-senozhatsky@chromium.org> <20250610045321.4030262-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230215400.1072169-1-wfelipe@google.com>
Subject: Re: [PATCHv2 2/2] fuse: use freezable wait in fuse_get_req()
From: Wilson Felipe Pereira <wfelipe@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Wilson Felipe Pereira <wfelipe@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sergey, Miklos,

While investigating syzbot warnings, I found one linked to this patch.

Commit 14cbb72d7595 ("fuse: use freezable wait in fuse_get_req()")
switched fuse_get_req() to wait with TASK_KILLABLE | TASK_FREEZABLE.
With CONFIG_LOCKDEP=y, freezing a task blocked in fuse_get_req() while
it holds VFS or FUSE locks (such as sb_writers, directory/inode i_rwsem,
fuse_inode->mutex, or folio locks) triggers the locks-held warning in
__set_task_frozen() at kernel/freezer.c:139:

  WARNING: kernel/freezer.c:139 at __set_task_frozen+0x75/0xb0, CPU#1: repro_fuse_free/80
  CPU: 1 UID: 0 PID: 80 Comm: repro_fuse_free Not tainted 7.4.0-22496-gf69035c81d74 #47 PREEMPT(lazy)
  RIP: 0010:__set_task_frozen+0x75/0xb0
  Call Trace:
   <TASK>
   task_call_func+0x7d/0x100
   freeze_task+0x8c/0xf0
   try_to_freeze_tasks+0xe6/0x2c0
   freeze_processes+0x4a/0xc0
   pm_suspend.cold+0x1e1/0x356
   state_store+0x6c/0xd0
   kernfs_fop_write_iter+0x160/0x230
   vfs_write+0x25a/0x590
   ksys_write+0x79/0xf0
   do_syscall_64+0x108/0x600
   </TASK>

This happens both before FUSE_INIT completes and after initialization
when fuse_block_alloc() returns true (for_background && fch->blocked, or
while io_uring queues are not yet ready).

Syzbot has already been hitting this upstream, though the reports were
routed to linux-serial rather than FUSE because on kernels without nbcon
8250 (commit d3539347022a), printing the WARN_ON_ONCE from inside
task_call_func() while holding &p->pi_lock triggers a secondary serial
console lockdep cycle:

- https://syzkaller.appspot.com/bug?extid=622acb507894a48b2ce9
  Syzbot bisected this report directly to commit 14cbb72d7595 and
  generated a moderation-only RFC proposing TASK_FREEZABLE_UNSAFE in
  fuse_get_req() that was never sent to fuse-devel:
  https://lore.kernel.org/r/53fcf56a-db74-43f3-81be-bd5bac1c0d4f@mail.kernel.org
- [syzbot] [serial?] possible deadlock in task_call_func
  https://lore.kernel.org/r/6a77c53d.01d0871a.3a0d52.0079.GAE@google.com
  (Later auto-obsoleted once nbcon 8250 stopped the secondary serial
  lockdep splat.)

I was able to create a small reproducer using AI that works reliably.

Would you prefer reverting 14cbb72d7595 or switching to
TASK_FREEZABLE_UNSAFE? Happy to send a patch.

Thanks,
wfelipe

---
Minimal reproducer (reproduces reliably on mainline with CONFIG_LOCKDEP=y,
CONFIG_FUSE_FS=y, and CONFIG_PM_DEBUG=y for pm_test):

#define _GNU_SOURCE
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>

static void write_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY);

	if (fd >= 0) {
		if (write(fd, val, strlen(val)) < 0)
			perror(path);
		close(fd);
	}
}

static void wait_for_wchan(pid_t pid, const char *want)
{
	char path[64], buf[128];

	snprintf(path, sizeof(path), "/proc/%d/wchan", pid);
	for (int i = 0; i < 100; i++) {
		int fd = open(path, O_RDONLY);

		if (fd >= 0) {
			ssize_t n = read(fd, buf, sizeof(buf) - 1);

			close(fd);
			if (n > 0) {
				buf[n] = '\0';
				if (strstr(buf, want))
					return;
			}
		}
		usleep(50000);
	}
}

int main(void)
{
	const char *mnt = "/tmp/fuse_mnt";
	char opts[128];
	int fuse_fd;
	pid_t pid;

	mkdir("/tmp", 0755);
	mkdir(mnt, 0755);
	fuse_fd = open("/dev/fuse", O_RDWR);
	if (fuse_fd < 0) {
		perror("open /dev/fuse");
		return 1;
	}

	snprintf(opts, sizeof(opts),
		 "fd=%d,rootmode=040000,user_id=0,group_id=0", fuse_fd);
	if (mount("fuse", mnt, "fuse", 0, opts) < 0) {
		perror("mount fuse");
		close(fuse_fd);
		return 1;
	}

	pid = fork();
	if (pid < 0) {
		perror("fork");
		close(fuse_fd);
		umount2(mnt, MNT_DETACH);
		return 1;
	}
	if (pid == 0) {
		/* Blocks in fuse_get_req() holding sb_writers and i_rwsem */
		int fd = open("/tmp/fuse_mnt/file0", O_RDWR | O_CREAT, 0600);

		if (fd >= 0)
			close(fd);
		_exit(0);
	}

	wait_for_wchan(pid, "fuse_get_req");
	write_file("/sys/power/pm_freeze_timeout", "2000\n");
	write_file("/sys/power/pm_test", "freezer\n");
	write_file("/sys/power/state", "freeze\n");

	kill(pid, SIGKILL);
	waitpid(pid, NULL, 0);
	close(fuse_fd);
	umount2(mnt, MNT_DETACH);
	return 0;
}
