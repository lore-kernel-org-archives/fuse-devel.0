Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540965;
	b=e+yasPgwkLwn2l2+Ho2eQtTEswe6G3QRqHE2WsnVU0g+v5SaJJCafxSzZDezvpDQUcN6
	 k1p9EEJKDd/40+ygBMVAmUNNFClmA4VPj5Zsfr8gJja3nFZAOH5+rdDPEgUno6u9aTxK9
	 2CAXWcgaDTBsLzVDySjHYSH37sA76JT6O1wRv61euekrVFhanzLzyce0VZN3nAqWftHxa
	 GsbF9rYmqRy2qnDWYihtRnISBohzfIaN1d+EMGim6fK4GGfmgQQrhwFZRlGH5s/YQAUKe
	 iv3dp8tS027xYyj/8QIx1JjvfeIsnodeG3STplxdseeoQDHx0GUOVXLfj9N8+r+3cgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540965;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CLApLoYeP2HpW67c+q1KZJVFDQMQw7aJj5dkWAsJIKI=;
	b=j7Zu5J99EiqwtwOFVawvmH4xZkaxYxtiHSJmSKm9DVkvbd03weEZ5yOy7LESegb8LnF5
	 SN3YGA4PmbNzGrqlUob1qMnqNRg+tZNgwuvoDTD1U1undFSzI7XIpTpYFS2Y1uGRFfrdz
	 vIguQndfsYc0p8eUsBAajTfWKGgqzLej8edsQpPotGrjdtq7G/f/zv883oDzvUYoiaZMZ
	 97nf3GwJV654SK+zOKI65RcPuI97dit5DgtoM0ccbKrTxsiLDHSEoRY34BGYN4hH0dkhB
	 7rcGYP0yqcK80zZADon3kZIBsvnJUHHfjZ4McTea55yP3sO64D3UjZcPtNQEGXTZYNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=Yy+V2XDc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3EPSfyDh;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AD5606A31D
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 20:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm3 header.b=Yy+V2XDc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3EPSfyDh
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 16BB77A016C
	for <fuse-devel@lists.linux.dev>; Thu, 17 Dec 2026 15:56:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 15:56:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797540963;
	 x=1797627363; bh=CLApLoYeP2HpW67c+q1KZJVFDQMQw7aJj5dkWAsJIKI=; b=
	Yy+V2XDcSeDg6YxUGmgt0ccyHzUtk4rNpxURax3v72PIMxRNyh5nf7aIvzxZ9Q69
	9KBRyA98O3v66JfgxGxQCSqAo7syVFnCReFJ7Dy3NdqGBf5OXPp0cWqRHtP2v+mV
	bl29iGnrxcqTmsMKLBXf/KLAKqWyhDzH2t9Tpl+7OjtkyZwvE9a7q2HWdRLb3mmo
	MvE3yEJH65BwfhMmmxijdp6e32//MQo9g17HbnswOpOqmzHBTun4CmEmS+140Lub
	j6tWdHiuuAcsG4v9Ce+0ecEy+BeH4214v9K8CC95uu5dFfNA7qs8tvYEckjEg/bB
	jcZ45xAyOc+EqH5K+f8JGw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797540963; x=
	1797627363; bh=CLApLoYeP2HpW67c+q1KZJVFDQMQw7aJj5dkWAsJIKI=; b=3
	EPSfyDhS7ISek3M+3NLKSStDE/m/GHgnxfiiJnPPY6q4K+U0PVoiIFSTe0mqiGrg
	GBLoc6esyrUKb3Qg3vW/U0ENqC3j6sIY17c51lpgI9/mZDXbYJPRA4yRJndCChUJ
	WOOph0Lazih2tkSHkRPtE0VsoLWPYTrAM+cG/F1Jc7HIAvehDS0gOZxjDPJpYz2o
	TkQ/FwzfPJhE+Sj0/HT992IUSPvOxzv47LZv6cu3kQZGh3DFT5ZqtLgjlb81it2j
	oCzkljH2oehX2V+HxW9/3pcvU+RoQYHb3SaZfoyFgDxhHUXUtZ1kSTnRItBRWac6
	mRpeUGLc0NCBfohANVpuQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797540963; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGZ1c2UtZGV2ZWxAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:TiLF8HRgw3kqNHG4vHRy1E6okTLpUIwgC6Yly9EfPGU18FK
	P5jpvTk5UMsnXwyYG8iZV9csuR2S7wFyxOVQ4Fjxp3aNrhHcgb6ZIxd+PHtxJI3P
	Um/lHPVgSC40lTp7BXKQJl1R8kWMD5bE/KoTAFfu1zHD9QvkNtlVqCtoUMEr2ozG
	z3zgZqT/AbjjV5ckyjxRJxj9SZaOO4JOXtbMLi8fvKzPKQ4uSRZYdCXjRCFX8xKi
	gTFlxDqfQqOBXk7elBS+fjzD8t3NdrDPOrUGLBkBrW7dNWHPfe9VtrlGAF3s4mEK
	13Ol8kcNVCCsT2fM0B8tXhe3wZSwuhrQEVLp0Cw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:gy5qSCWOu2GfyI7Ma1SsNnqKERiGfumR3ZqVs5VGFVM=:N+7jU/EPhCkRz25k7s2fGgkdWuJ0Ph2H27DlOPO88AA=;
X-ME-Sender: <xms:Y0wkazqPlbyh_dKKHAZfeZ5HMGHYWNR0MfmlKvjW-su_GBU9z5g5SA>
    <xme:Y0wka1EPprE4p8u-m6Geue_c1LOndR_ep2yzO1kKVJU5eVHSiR_1k96yx2UOBBvsf
    SsD_vqOUtbz0gpYDt0r3YrskY1q4ORBr8oTf_6bwmFor-9_pzof8tE>
X-ME-Received: <xmr:Y0wka9lToWaOqIQS_7s_HyIMNMNasT4ByjvhmlmtPbTRvQutqc_bsq7k2i5N4alHJgk51ioYH_EadH3OSw6nH1NM2VWCJ-DXPIbLgbNLWihxfFWrzg>
X-ME-Proxy-Cause: dmFkZTETq3Q2ivAYjG7B4pYjYwHvAWARhWxX4FOunpevqtIr6d7xS0nKVOvU4a1rpty5i+
    fMD/VvyC7u772zXYnha3Sd/Ht44Almk2QJFkgxYrviSR3E52hCcO4qEqYPldIr1rW98LIB
    DrFKHoxKZCzm4qsa5E+QGk9H974dY3y0BbB0++ByYRCmpPyNmm/BrlnGMPGbb/O5RHUvsN
    +ktreAr/mt5ZH4iEa0bYlCkxfB+flYXBtCv5ZtU7vh042EXQxeJOJm1lz9qWq+AgqYh4EE
    ILgce24ngvkjI9tsEOO8FSVsoX7T3pXtMq6EX2iLko+gRZ0xkMP+DwzBC21edM5Uf9aIV3
    t/I9KE1WWJ0yPX1hvmvlEtoHyBDwlzIGeC7Mh8PtET8ON7MxXshoXxZoKktJS2vkNX0ZRD
    Tzv993R4u7QIQQUwl7VgAWgAwuKeWuhE+f45A8+Rl0etYYEhx3TYyaDJBo6voqIhRrokjS
    li1QLY2SuNDCOXDCx/oNQ1tH+oKZlFbP0Cfd3nv39U4LA89L+HZ902DANBA89AHI7XXNe4
    VxDqeyfNLE5HBHueAw8OzARVFg9YKwGrGNoka+G9C2BvofiR2K5l8jktiVYwucvYAZCYa1
    B4IAfQHgUmAriGFiNU/vMoKTGt++/qWt4krSV7V2YhYauevuF/6sljWnWg9Q
X-ME-Proxy: <xmx:Y0wkawkt3AbBTC9Xqtrs4Nm7vt4x7TV5x06Ezv-OKVPe7Np96pRaIQ>
    <xmx:Y0wka2u-4ngnsRpjo2O5gdsfFhG5CJaqlzJIi61qMRwT7bZwI-VkXg>
    <xmx:Y0wka7m21I5BOSE9H5xrqXPB5rBSxDMm28t0rNGS_cIUf6lc-ZeKzA>
    <xmx:Y0wka5sMGzsTcmuu0HTm67t76yBIt2Yq_7in43RAKy8jN22kyOYUFw>
    <xmx:Y0wkawWRxdijHqT5jyKWY4BAMKwVUFkANMwGCe0OvDlqwhChNRnO3MCS>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 15:56:02 -0500 (EST)
Message-ID: <30646e18-d42f-47af-89de-fa3434b45f1c@bsbernd.com>
Date: Thu, 17 Dec 2026 21:56:01 +0100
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
Subject: Re: [PATCH v8 7/8] fuse: Add retry attempts for numa local queues for
 load distribution
To: Joanne Koong <joannelkoong@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev
References: <20261025-reduced-nr-ring-queues_3-v8-0-8a2570e8d2a4@bsbernd.com>
 <20261025-reduced-nr-ring-queues_3-v8-7-8a2570e8d2a4@bsbernd.com>
 <CAJnrk1ZLgRKNRyctcbRG0J3tdwf_P3HG_1Z+cB7w=2k4O_ENpw@mail.gmail.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <CAJnrk1ZLgRKNRyctcbRG0J3tdwf_P3HG_1Z+cB7w=2k4O_ENpw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 10/29/26 22:44, Joanne Koong wrote:
> On Sun, Oct 25, 2026 at 3:29 PM Bernd Schubert via B4 Relay
> <devnull+bernd.bsbernd.com@kernel.org> wrote:
>>
>> From: Bernd Schubert <bernd@bsbernd.com>
>>
>> This is to further improve performance.
>>
>> fio --directory=/tmp/dest --name=iops.\$jobnum --rw=randread \
>> --bs=4k --size=1G --numjobs=1 --iodepth=4 --time_based\
>> --runtime=30s --group_reporting --ioengine=io_uring\
>> --direct=1
>>
>> unpatched
>>    READ: bw=650MiB/s (682MB/s)
>> patched:
>>    READ: bw=995MiB/s (1043MB/s)
>>
>> with --iodepth=8
>>
>> unpatched
>>    READ: bw=641MiB/s (672MB/s)
>> patched
>>    READ: bw=966MiB/s (1012MB/s)
>>
>> Reason is that with --iodepth=x (x > 1) fio submits multiple async
>> requests and a single queue might become CPU limited. I.e. spreading
>> the load helps.
> 
> Thinking about this some more, I wonder if queue balancing (this patch
> and the one before) should only be done for reduced queues or be on an
> opt-in basis. For servers that pin each queue's thread to its cpu and
> keep per-queue state, requests will no longer reliably arrive on the
> submitting CPU's queue. I could also see a situation where a server
> pins queues to give certain applications dedicated server threads, eg
> CPUs 0-3 for app A, 4-7 for app B, so that each app's FUSE work runs
> on its own cores and app's A I/O doesn't affect app B's latency. With
> the balancing, a retry from CPU 3 would move A's work onto queue 4.
> WDYT?
> 

I don't think that queue balancing is depending on reduced queues. The
example perf improvement for a fio iodepth > 1 is independent of dynamic
queues. I think I even had some kind of balancing in the early io-uring
development patches. I don't remember anymore if I had that part
published. This patch series just adds the infrastructure to make
balancing more deterministic.

What we could test with for future changes is to make queue selection
function bpf friendly and then allow userspace override. I think it is
just changing the proto type of the function a bit. I have not played
with it yet and don't know if the overhead wouldn't be too large.

>>
>> Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
>> ---
>>  fs/fuse/dev_uring.c | 41 +++++++++++++++++++++++++++++++++++------
>>  1 file changed, 35 insertions(+), 6 deletions(-)
>>
>> diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
>> index f22a1b5fc7fb..ca82965fdee1 100644
>> --- a/fs/fuse/dev_uring.c
>> +++ b/fs/fuse/dev_uring.c
>> @@ -24,6 +24,11 @@ MODULE_PARM_DESC(enable_uring,
>>
>>  #define FUSE_URING_ADD_QUEUE_FLAGS     (FUSE_URING_ZERO_COPY)
>>
>> +/* Number of requests in the queue until another queue is checked */
>> +#define FUSE_URING_Q_THRESHOLD 2
> 
> I'm not sure what the best heuristic here is. For servers that handle
> entries concurrently (eg several threads per queue or async i/o within
> a thread), a queue at the threshold can still activelyservice requests
> (eg if it has 8 ents registered to it and only 2 ents currently being
> serviced in userspace on separate threads), so 2 might be too low for
> those. I think your benchmark was on a server where one thread
> processes entries one at a time? It seems good to me for now.
> 
>> +
>> +#define FUSE_URING_Q_RETRIES 2 /* number of retries for a better queue */

Either of both parameters should become additional FUSE_INIT reply
parameters - that would give a fuse server the possibility to disable
and tune the values. Just these defaults seem to make most sense from
empirical perf testing point of view.


> 
>> +
>>  bool fuse_uring_enabled(void)
>>  {
>>         return enable_uring;
>> @@ -1964,10 +1969,11 @@ static struct fuse_ring_queue *fuse_uring_select_queue(struct fuse_ring *ring,
>>  {
>>         struct fuse_queue_maps *maps;
>>         struct fuse_queue_map *q_map;
>> -       struct fuse_ring_queue *queue = NULL;
>> +       struct fuse_ring_queue *queue = NULL, *primary_queue = NULL;
>>         unsigned int cpu = task_cpu(current);
>>         unsigned int qid;
>>         int node = fuse_uring_cpu_to_node(cpu);
>> +       int retries = 0;
>>
>>         rcu_read_lock();
>>         maps = rcu_dereference(ring->q_maps);
>> @@ -1975,11 +1981,34 @@ static struct fuse_ring_queue *fuse_uring_select_queue(struct fuse_ring *ring,
>>                 goto out;
>>
>>         q_map = &maps->numa[node];
>> -       if (!q_map->nr_queues)
>> -               q_map = &maps->global;
>> -       qid = q_map->cpu_to_qid[cpu];
>> -       if (qid == cpu && background)
>> -               qid = cpumask_next_wrap(qid, q_map->registered_q_mask);
>> +       if (q_map->nr_queues) {
> 
> Feel free to defer this to a separate future patchset, but I think
> this would ideally be done for the global map as well since CPUs on a
> node without queues will take the global path and with reduced queues,
> they're the ones sharing remote queues and would probably benefit the
> most from spreading the load. I think pretty much all the code you
> already have here could just be reused for the global maps.

Yes it makes sense and afaik the early versions of this series even did
that - you had pointed out that it is too complex ;)
Maybe with the updated code it is simpler code, but I will definitely
defer this, as basically each patch in this series is performance tested
- I don't have the time perf test these additional changes.


Thanks,
Bernd
