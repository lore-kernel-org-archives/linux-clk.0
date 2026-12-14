Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242351;
	b=vYRoo4ypSdfpJtRs1vgcDRwR0DwdzlMpgCC4A9V8TiOFK7QG4BaQOrUL1DlCskXlbFqr
	 lTKtXB2hYXbG8/fvS6f7pdOioWv024j5qZKZiIdtvhbKmYWHGnqNZ06h56OcbQs0OT3wt
	 RWjbiR/M2dze207AlV3JZfq6d3qzb+dS3ZPhndHXnZ3e5Bw4IStsjW9uxAXVNZxnGQ0uu
	 PQLSAkVWSTgV644UdTpu7Hwpdmpt1mO4Z1qzEHpFyHBmKQVy9QyJJ+QVo2DpE5Q9EyA3p
	 ZCtrG+pcc5ZbsUPbACF5SHTioCVlfCaccSjOKnQGE4sTF8JJRpDjNpkmIrMTELN2WTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
	b=AI5ZNgx+JYtHIg5lPhO9e04olzagvmton5py5z7kusLvE+StB+JUSuXpvAZQ2bspYcIS
	 6oy847aTfR4UtLn2hOGCjBYwfhwFdHr7bjFKYNxORK/zemTvLXPGgwBwXFooWymtUAHhY
	 cr5SWiq/o0EpRaMSaOQh92e+o7LmkzFlI5lRZoXnMes19ozl0+rJiCjvOE5h+H1ob2/fl
	 n7f2tJjFp3wFNE79pgT/Fh7D4Gutb2B3pgl5dFF6CpZvqjjir3AQ4HBq8WEmQS8ek7ZNl
	 ks5equ9wMRmD17So3bdZ/IvldZDAMF/caqFB0F41ScaWt0nXLHwqwVRINgycQC4XO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=URwrpiNn;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692D260A2613
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 09:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692D260A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=URwrpiNn
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1237112f8f.2
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 01:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797242350; x=1797847150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=URwrpiNnXPnJalLY6+GNQIzeQAIYCt5rrsy/E1sq5/2iB9EleUqg8sNFzebrhhGXMa
         cA3eU4yEm9A9jyHoOlq20grC7BSVAdh+RsvmqmvFkSP2iAThfKVQIZCyxVV1V6AA7JNg
         GvNB54H4xdDoytUEYVNQ31sKifxAnzfcRJZ29CNUoIgo70oPbXzGNggj+WLLleWzms0b
         bfT0CbAF8MM0SWC/4+NF9jN1RXDC5qEmn4tNKznpNNBUK6RAr7/e2aRIxQAIC3wExOeW
         JYiFyxkBfpAgUPWZ8GGI76KWlEWR57OJ/njJJeGQV7wUyFWscHUISJVGowEI0n43jaX4
         O2BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242350; x=1797847150;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=Ch2XsuqZBE7GvSIy4cx++uuY75BUwo0/X/weWRDEKWOHRZX/m+tnMgNcqHFA7OxHOW
         NRcvG/mGo/fbzUurikluqrXvYlDgM4/69jxMqdD6MTs6DSaNWXpj8oycIkEY1J246f/Q
         QlUHhL6jWF3FNC5lomBF0hQ9l+E0hwkWOgzphTrLOMWjurqhsl72QomdyMb6bOyEZdwZ
         suuCCwALzoqncw5rbWqxYlomPiROWPbmNZcUIiyk2EuspmM7FxM5Sn30YxEVFvM9Bip1
         +1BEow/khGPMmTb87igK0wv8RcIoDbkl60AxhGwB6TyWJU4EIeSPi+N6AIZ/z+ptPj3h
         SREg==
X-Forwarded-Encrypted: i=1; AL+hErH3NGClvFt+0lWkBVZ4mu8Z2WoV+RsRBWghEx3uv/DEd3UTiGK9G3wzHoOOgVVfO3JD5vXWfbP85OM=@vger.kernel.org
X-Gm-Message-State: AB4q+uExdEyzWHb+AjJoJvwZYp1R1cpBHJPhD2aTXAdJG1ezqtts/I6p
	V9IS19J2q1pzLLH2sBw4Ag5XTDYLH9IXVDZY3lDnKYl50P92hs4buSWLp3QDmjvwAYA=
X-Gm-Gg: AZFdTZe/fACKAoH4CJ4wYG6njjw7vgBN5LV88DyUd7TgE/cBcy+Kv7iJGw7BOcOeaOa
	OIi9BiLG5qFybaYp/F0Ih//VmEBPRKfaj8+YEN2SKibFIQuot/kVnS3gQTwUlXYK9CtztV2kRoH
	c9J9lc6wiYJyRS+fx3h/iVQlVjOaxokIUNQyDw5tuDKPS995EDs7g1w4Ozx9s/MBdKSHdj9JsCt
	1o2cfoSwiqYKNElraaXQnFTcoHV8NBTTZw1BQ7EcQjp3KxUpmUsey0eCj9Ja03zQdN86SWJCJ+9
	KZNon4fQ0IndtW/Y9G8VA6M3h+mreMLeYgTPwg/+GFfeM+dyNOBOz1VybUmQ8dv/k7UMrYrUmTm
	9rE7EhR852WN8BZs9ToUGqvfjlxXJqNf5LFRy4ujZF2xjSADIHl1kOXF9ExvyaQtGe/XWGUF5mg
	qExp+VwkhmnaaiUQ3RnOXHVDoJ+FPwy54KvOjG4xWuUVEFs89YNHv5MyQPp2iFbjPCkIHHO0a3V
	6woB+ftZ7Gj1UyA6uWZw+Y1qhiioG9bRJ9RcoikRo8kHISuvnrkU8oZgm8TpeFx7+Y447txuHtZ
	sFlLuDLw5/6GAlPcIFv0T+ZnLeWELP6cvHvoMsCTww9+th9k3cDq1nSeSAafzR1pk1FeWJ4Twqi
	cSd+JmAjAhi64wLLFALTOdzvS3Uk=
X-Received: by 2002:adf:e00e:0:10b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4e4e837f047mr7997621f8f.42.1797242349649;
        Mon, 14 Dec 2026 01:59:09 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209425sm8999327f8f.10.2026.12.14.01.59.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:59:09 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Yixun Lan <dlan@kernel.org>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Shuwei Wu <shuwei.wu@mailbox.org>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Mon, 14 Dec 2026 10:59:08 +0100
Message-ID: <20261214095908.40719-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am reporting crashes and silent hangs on an Orange Pi RV2 (SpacemiT K1)
that go away when the CPU frequency is fixed. Since the CPU scaling for
this board is now in mainline (k1-opp.dtsi + cpu-supply in
k1-orangepi-rv2.dts), this probably affects mainline users as well.

Caveats first:
- One board only (Orange Pi RV2, 4 GB).
- The kernel was 7.3.5 with Armbian's SpacemiT patches plus some
  out-of-tree additions (watchdog driver, Wi-Fi/BT DT nodes). However, the
  K1 clock and OPP sources were identical to current mainline (v7.4-rc6):
  drivers/clk/spacemit/{ccu-k1.c,ccu_mix.c,ccu_pll.c,ccu_ddn.c,
  ccu_common.h} and arch/riscv/boot/dts/spacemit/k1-opp.dtsi, compared
  file by file. cpufreq driver: cpufreq-dt (dt-platdev, "spacemit,k1").
  None of the Armbian patches touch drivers/clk or drivers/cpufreq.
- I have not reproduced this on v7.4-rc yet.
- Firmware: OpenSBI v1.3 (SBI implementation version 0x10003) and U-Boot
  from the Armbian image.

Symptoms (with the stock OPP table, schedutil governor):
- At boot, ~19-22 s, shortly after userspace switches the governor from
  performance to schedutil: "Unable to handle kernel paging request" on
  valid linear-map addresses (a 2M RW leaf mapping that is present),
  several CPUs faulting on their own per-CPU data, often on IRQ entry
  (add_interrupt_randomness); then "failed to stop secondary CPUs".
  Also SIGILL on a plain "bge" instruction and random userspace segfaults.
- Later, under fork/exec load or just the normal workload, a silent
  hang after 37 minutes to ~26 hours: no oops in the console log or the
  ramoops record, only the hardware watchdog resets the board.

Load used ("churn"): two loops of
  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.01; done
(the second with sleep 0.05), roughly 100-200 fork/exec per second; no
disk I/O.

Results (measured, same board; boot series reboot the board and check
for kernel faults ~5 min after boot; numbers are failed boots / total):

  configuration                                  failed boots  load test
  ---------------------------------------------  ------------  ---------------------
  stock OPPs, schedutil                          6/13          hang after 14.6 h (a)
  stock OPPs, schedutil, max freq 1228.8 MHz,
    buck1 fixed at 0.95 V                        -             hang after 8.2 h (b)
  stock OPPs, schedutil, all OPPs at 1.05 V      0/12          hang after 37 min
  stock OPPs, performance governor (1.6 GHz)     0/12          52 h clean
  single OPP (1.6 GHz) in the DT                 0/97          48 h clean
  single OPP, later build (c)                    0/36          24 h clean (d)

  Variations under schedutil that did NOT help (failed boots / total):
  ASID allocator disabled 5/10 (4 kernel crashes, 1 userspace segfault),
  4K-only linear map 2/4 (series stopped), CLK_IS_CRITICAL on the CPU
  clock parents 9/12, reserved-memory changes 7/12, delaying the start of
  tailscaled 8/12, removing zicbop from the DT 7/12.

(a) an earlier build of the same tree, churn load.
(b) normal workload of the board, without the synthetic load.
(c) adds an unrelated 8250 patch; same kernel config.
(d) churn load, with the Wi-Fi and Bluetooth drivers loaded.

What I infer (not proven): the problems are tied to the use of DVFS, not
to the 1.6 GHz OPP or to the voltage alone: a constant 1.05 V fixed the
boot-time faults but not the hang under load. Note that every stable
configuration ran at 1.6 GHz; I have not tested a fixed low frequency, so
frequency transitions and the low-frequency clock configuration itself
are not yet separated. I can run that test (e.g. a single 1228.8 MHz
OPP) if useful.

For comparison, the vendor kernel on the same board (Armbian "current"
6.18 SpacemiT build; its config has both CPUFREQ_DT and
SPACEMIT_K1X_CPUFREQ, I have not checked which one binds) has run the
schedutil governor with a 614.4 MHz - 1.8 GHz range since mid-November
without these faults (it has an unrelated NVMe problem after warm
reboots).

Questions:
- Is there a required sequence or errata for changing the K1 CPU cluster
  clock (the ccu_mix frequency-change/FC path) that the mainline clock
  driver does not follow yet, e.g. switching through a safe parent or
  extra delays as in the vendor driver?
- Has anyone seen this on other K1 boards (BPI-F3, Jupiter, Muse Pi)?

I can test patches on this board. Logs (boot oopses from ramoops, the
series results) are available on request.

Workaround in use: a single opp-1600000000 entry in both cluster OPP
tables (deleting the 614.4/819/1000/1228.8 MHz entries).

This investigation (running the boot series, log analysis, and drafting
this report) was done with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre
