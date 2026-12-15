Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373429;
	b=VF9Ms3jWT0V45WZm8vJDCWZDkqQiveld4HE2ikDjQ8oRL3/X9dlfpPX1L0bONeJydHMK
	 if4PRwwp2ub8/1JegkYf/8060jDh1vZGHwSKkx6WaLhK6WYfYYkAnsdCKPDrgrGM3G/p1
	 SdNXf7E6TzxvTb88FTe6XJe9YJlnk65ZdRqFUXWT/CEuj6/xNk7UqVSF+iaV1jcUZ84Tq
	 rxFaUFi3hHmFWsiB6Ahej5QqY9k0OAX4kp8NVyBR0zVjs6DUVmTgSmxyC2CobieuE0PRB
	 T3Eje7WLWwjQWcDbYozt02xIHB0oQ7UWUf19x/EuFmfYFuaIf+of2yrKzat21MR8YkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
	b=04bJ9v4i/F2F5foA2hztddmLKg4zAj/g5I3uvTKx2SiGxnWc89lbHSOX9ckzRCE7rIrm
	 2Hvj0cihMp0POvHeut+tU0TC7Ufz8LwPxXvIf+fRrHMuj4tSuBJNsH643QB+2kB2Xj5EQ
	 lv/SI47V3LcsScoL8hme35eNiY+YyoKI4BScjB5IgFWZXRXuJtjWVQhdwG3g9mpGQvcev
	 yQg7+cz0GLdh9D6/9talxYh02FYKSrEbNJPZ73gqAejfQNeydcy+BatblUcSWda5zk4KK
	 LRG8Wwv5vrjupAzU95ddCtkbSMu0OCqmFAXq5gPlHRBZTz2b7N0Rs1xE9kV/ju2buaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LP5FcNf4;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EEB606A31D
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75EEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LP5FcNf4
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso717720f8f.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 14:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797373428; x=1797978228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
        b=LP5FcNf47PjIHmuJT0x4zzbnhCVdXTQW1xATy5hos/p0gRWyKi/NUmjKLWhKhVJCnu
         Y+aG3WhHVhhJXuAwSAQCpX0bLgbqjnuKg/jFp2SiPJGqXfaaaIcSEWGlaL73NvfxgogJ
         FmfPCRR0FmJ06S4jTLz7kMX/Qz04n5cFB+eOKSQ7kBSBARicVvogo78EG3BTjK1+9Hic
         RAp0wBsD/Pehp7FtYdWeiejatNPrWuVZxv5gQM3Ddv4RUjkR+Urf/X93h2SGqyVPdhbc
         DqKMj67rgCV3nYFMi1nV2ZmmVxbanY8k9wnkM5t5WL/qrnSwgfIUdMWLC6Yw64d2jMwJ
         I3yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373428; x=1797978228;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnkqgVKoZkfbidkTXbN9fanyYbVMmBsBORKY470u/m0=;
        b=HyMyDxFsU96weSmWv7Oz1C+aKsQ8oMCrRtV3NrvX85vDIw3CA0JAxPs3+FZCSSWLB1
         GNM6bX7t4GAah0z5zLEfGiHENB1JJh+R0oixk7cndf6p9RF5tdkfjV27zWEe+Ex83GQS
         cuAGgQ0dPsXQeb2Oqiiao/lNWffqPdrbdBLqbT/2X6k/rmBxjlnQ4OAJej36ElvdZoum
         E0N/j2QTFvLLP7sf/dG4GIaiuxKhWfkQE5gGq02lqujUzPNz3gD9jB4kMJBL+Klm+GOa
         jCzcQTkmzDSR5DiUdxJaKO80i56qlml+qr+3BAi4CA8N98Mid0dF5Sjn8Yhqj8RkYPbh
         WR/w==
X-Forwarded-Encrypted: i=1; AL+hErGR6jWWCuuzE00qDT3ea34AZsCRL5EVExPBhZIrVFTl7KLMXelfw57vstGMmeSpzvD0m/ZBjwIjrAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwiIK4X1AjPZJodi0+2YbmFZCygVG1QXUdKIJH5PuFRedmyvZD
	MlCWHIg9KNNTv8IMD7k1QQ67HmHXC4N+xZkieiZkxudeRbJVZOx4Hfj+cv6VRWPq07w=
X-Gm-Gg: AZFdTZdS23h/UfPYkeehf5BjRyyjnzr7wyhvd9oLgFflCMD1E9+X8x/MnKWv3beGZKO
	hvIF64slxY1eLGVjhvOSB3JbL1m06+C85oXy+CuhuyhOXp9/47y4iSTuqJsEHJOPg2OWz4LSpJI
	01e14YWtegdIeJwhAIkLJvZj9S7N4sUOoXJNr2N/vDDeTH4jYl22ldXca5cZ9oli5p3RpTuUJwS
	gwFm/K3rSzhVbanlLV8guEjE/X5yq6X8XnMhIYYH8Uri3GuiYXumhZaLT/vvZFt3NZnUe/X9O4s
	afLuR1lu4kFU9GQIB14PMmvmBpaaSOJt7ZDqD4xbU05zTkW14jrdkngKk5q4D3ykjgKr2q9BUx5
	sLOQLMcLn+cS9QRiB1sdw5tfUEVEqdM3spVkzNBNaIBfVZQ88poBdfWd9RxPw83uOcMIMqA/V8i
	HyT7O4zRVoVzey0+hF54EQOwX2O226cloRiugNjcKRvNEa38TtJC4X0P/76sKclCpzRVvQ/gOzz
	LcLEp16jQU2PiX3aTMoai2JsPZ1kOzD7hiekEQAPuF1+u5eiZ5IbTzd4hYfBua9sdBr2rDsbut8
	fEYga4EBdguq6+8DUcy5nqpMyBpv7Jyp2alUzUPTSHTg3sb0AEcIX/ZY8notx7L1EiihgHweEYB
	uPiL+ZtzRh0LqNaov27zA69aa7f4=
X-Received: by 2002:a5d:588b:0:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4ea5c41f2bbmr1301508f8f.33.1797373427535;
        Tue, 15 Dec 2026 14:23:47 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm1222338f8f.11.2026.12.15.14.23.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 14:23:47 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Natanael Copa <ncopa@alpinelinux.org>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Tue, 15 Dec 2026 23:23:41 +0100
Message-ID: <20261215222341.64978-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
References: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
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

Hi Shuwei,

Thanks for the quick reproduction and the series.

The mechanism in your cover letter matches the boot-time part of my
report: with every OPP at 1.05 V, the faults at ~19-22 s went away
(0/12 failed boots, against 6/13 with the stock table).

I am less sure it explains the silent hang. Two of my runs hung even
though BUCK1 could not have dropped below what either cluster needed:

- "all OPPs at 1.05 V": in that DTB every OPP of both clusters has
  opp-microvolt = <1050000 1050000 1050000>, so no cpufreq request can
  lower BUCK1. Under schedutil with the churn load it hung after
  37 minutes (one run). I did not read back the regulator during that
  run.
- "max freq 1228.8 MHz, buck1 fixed at 0.95 V": scaling_max_freq was
  capped at 1228.8 MHz on both policies shortly after boot, so from then
  on neither cluster needed 1.05 V. It hung after 8.2 h.

A correction to footnote (b) of my report: that 8.2 h run was not the
normal workload. It used an earlier variant of the churn load, the same
dd loops writing 4 KiB to a file on the NVMe disk (oflag=direct,dsync)
instead of /dev/null.

So the hang may be a second problem. My only stable configurations so
far kept the CPUs at a fixed 1.6 GHz.

Frédéric's BPI-F3 result (12 h of schedutil + churn on v7.4-rc6, ~10.5M
transitions, no fault) suggests that the hang depends on something in
my setup: the board, its 4 GB of RAM, or my 7.3.5-based tree. Thanks,
Frédéric, for running it.

For your long run, the churn load reproduced the hang most reliably for
me (stock table + schedutil: 14.6 h; all OPPs at 1.05 V: 37 min):

  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.01; done &
  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.05; done &

Since the hang took up to ~26 h, I would treat a run as clean only
after about 48 h.

I will test your series on my board, on my 7.3.5-based tree (your
patches apply cleanly there): your reproducer first, then the stock OPP
table with schedutil, a boot series and 48 h with the churn load. I
will also run a single 1228.8 MHz OPP to separate frequency transitions
from the low-frequency clock setup itself. I will report the results here.

This reply was drafted with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre
