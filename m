Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706263;
	b=ZHWDhkuwyD5RlAPkP5mP+F2moUOgzV+UeRJPESyQbB4G/vEy+audaqabca8TdQh2ztNg
	 IaWLgoSkW947HlU7sVPB492zCG6My0xDN6Kh+u31vP5MQzO15AMvCKJMnuMLjeY8i8AU7
	 H24nGt0K45p0P3tT8YjZZjnqBOmJNABKKDIPSwTeTdUT5S2ua/qSb/Go2WFI0CTma9vSZ
	 +AfN4GOkuXw4JiPKltKXcWoIDVd3/shaEo0+CYQn/+2oNoUI4W1VBUoVnbWxANvAcR2HV
	 y55bmifJCF2ZeQXQalJjPBZwundyxEa+qA5pwZKWMZ16c1/TYR5MraWU3wDeowclbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
	b=2E4u1iu/W57B9r/N6/dSoX/G9GVvSANgo+Cej9dqj/R6pHpalPucOM/fQEorPVJ+7HBa
	 hTrG6TNabcSGEKaaaRSp/YAERG5X93ipa2kXHwAh4Lui+8/YFr5uq3nEAdkzXOIKViYSs
	 VaUm7uTlw4TEaZOdjkFguHUww7cTcEHrz9EkM6gAscnUjKc3oNsvEKkktuw00GBFeqoLd
	 7SWLVWgLR4AYb37gta+DKUgMundolrM+rfTILCrQrDNepAvPzZpXEy6Zykfhr+5yAuXgC
	 gRJ+4iUm8EUZYgMg2j9Ed+YUAH4bBuxcK0y+ifC711ZPeR3yfc0huwPCSWf3Z/wsabA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=i8shPStT;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EED4606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 18:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EED4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=i8shPStT
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1015435f8f.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 10:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797706262; x=1798311062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
        b=i8shPStT+Tt9zl+Mh4mUBXLKFwROP2ZjqrXsaZ0zRtL+abhEbSoQB4v6Y6leLbfn6c
         Y+MZeTX4Id3dxFb5UimItlVuAK+/zNivztid+t56uCF3yn6YIkMnYBzxxlhH8POB2r0D
         6tlJqNpDj1XHd6+d8Jhgl1TTmK8ihpiLWxGNWxnMvF5jvbEmxRBOLl0WSbw7YqQAeQq5
         fevnleTOIV/QndGl1N6L71sdxkpLAO7KEmA815c3JSrxcs0rGIuFh1MXKFRK8Cl4L7Tt
         rmOyVu+uS37KXJLAJWmCb2c9k4L6DUrw3zdd7mqu75ArWLLc175rPzDH3UheZSCNkCAT
         hQpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706262; x=1798311062;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
        b=xBygEK2+7c52hdPufl4Aet47hXvHI+oV7npkeWoBDOq89Ctoa2F2fMsKj42P7RzRq3
         JZtHwmhz5PcQkUtuAAxROBCb76XriLYUZ6gqlsWvR7tgABqvW/So5Ylt6YzA2XiOpyqO
         G7k2OJs3AXaEHcmC2bWbzzaF63tzLRsE5B7qAb14VH333l2M34tZSxFmmMHOAB80aQ2h
         FuYdczU48+qrcaY1QAlLxIqm8YF0z93fAMh9K/KNibB5TyXUjSZ9NgxK3l6tLCUBbqTi
         sRFaKXbK9x93Ajf2WdmI1GoWtFKmjxH8Pr/V/hiun7IVf+6vScsNiGt4p7pQ1p08OVA/
         +7rQ==
X-Forwarded-Encrypted: i=1; AL+hErF6OGb4C9JLxYLH7SDAFD203Wv4lKX6jhy3I1X/XWYb3Vq9u/ZJ8fKbkCxpHH5Haf3S8vwtQk/F2iE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXBOk/v5Ni1dEr/FZDp5vpBa+MaY/DUFAqZS5Wag+xY5Z4FkVs
	G1OcjncmWha04eEvMntyZl0U39rlaiXRMc43ki/4yhlSxplEQyzr/OO2v9b3FmIExds=
X-Gm-Gg: AZFdTZf/QxhZIwGTPSsfMD7k2z8gqBBNI+saDYLIcw5JKrmytfwywkj5lQf9DnOiUz8
	wBkiZuzfOaONlh6J064PfPqTYLTsQAh343PMmy4jyAHEcAr+HLsvQWvpKp0GeszjAVi99uHsv27
	fQ0q6Jb1122/39EKwwM5z23EngfRtpKH0VNsSBf8y5+zECQIlkb904nmb51K6QBA+M1QITdBG+y
	yAUMzsP1T5vxAlb/mbLkiArVT+8tt9UGdHOu9AZ9sqc7CbzvC2KVsF3FDSMp+H796saZekwn+jI
	hxmtU4TXKVfLhuIdbGt3T2QlgJ7tPKogBVyvslvdCJyh62dWwR4m5DufsHu/UqhKLwfmb7fJ/YQ
	W/doLys6YBqKdtnEO6siZE5Re3j+E0bQp3E/1J+LZ0dvpOOFsqzeS4fjBB2CXE5BI55nVG6HvEI
	JOtcF5YEj74JrVGoqgxRW5KZ+gZ4zAhxj7Gw+Iq7K2jISZrCpfXF73jVz+50Ed7qVBbFoFfexSH
	CE1mdftvkmk7Gv125l81umDnngiajSVHcJWYnLKCXn0fjdHkhHLI2cSAzjfXjCS0B5i+HMQ0VBj
	MBtV/M9AnSDMTMem5jhSnQ8eWQVpekyoiXqTlYnnm39XYRuDCqsYC+1MBweglE6cD7gi/BuFCD2
	7pOXwA0ZZo3d+wfZsAQ6eR1BEkxaqpQiD0TOWe/5cuewEghRwvPs=
X-Received: by 2002:a05:6000:616:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4ee50514436mr8106506f8f.1.1797706260788;
        Sat, 19 Dec 2026 10:51:00 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a452sm5745413f8f.32.2026.12.19.10.50.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 10:51:00 -0800 (PST)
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
Date: Sat, 19 Dec 2026 19:50:54 +0100
Message-ID: <20261219185054.96141-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215222341.64978-1-varadi@v-m.hu>
References: <20261215222341.64978-1-varadi@v-m.hu>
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

Results from my board (Orange Pi RV2, 4 GB) with your series, as
promised. All runs are on my 7.3.5-based tree.

1. Your series, stock OPP table, schedutil

   - Your reproducer: no fault.
   - Boot series: 12/12 clean boots (6/13 without the series). So the
     series fixes the boot-time faults for me.
   - Churn load (the two dd loops from my last mail): silent hang after
     18.8 h. Same signature as before: no Oops or panic in ramoops,
     netconsole stops at the same point, then the hardware watchdog
     resets the board. For comparison, the stock table without the
     series hung after 14.6 h. One run each, so I would not read
     anything into the difference.

   During that run I recorded cpufreq and regulator trace events for
   20 s every hour (19 samples, about 0.5% of the run, roughly 2000
   switches to 1.6 GHz per sample). I never caught a cluster at 1.6 GHz
   while BUCK1 was below 1.05 V. The coverage is too thin to rule that
   out, but it fits the all-OPPs-at-1.05 V hang from my last mail.

2. Single OPP at 1228.8 MHz, 1.05 V, both clusters

   Same kernel without your series, DTB with one OPP per cluster
   (1228.8 MHz, CPU clock from pll1_d2_1228p8, 1.05 V), so no frequency
   or voltage transitions. Churn load for 48 h: no fault. The board was
   still up with the load running at 71 h, when I stopped it.

So far, then:

  fixed 1.6 GHz, 1.05 V                       48 h, clean
  fixed 1228.8 MHz, 1.05 V                    48 h, clean (71 h up)
  stock table + schedutil                     hang at 14.6 h
  stock table + schedutil + your series       hang at 18.8 h
  all OPPs at 1.05 V + schedutil              hang at 37 min

Both fixed frequencies are stable and neither the voltage nor the
1228.8 MHz clock setup alone triggers it. The hang needs frequency
transitions, and your series does not remove it on my board. With
Frédéric's clean 12 h BPI-F3 run in mind, this may still be specific to
my board or tree.

I am keeping the board on the single 1.6 GHz OPP in production. If you
have a debug patch or a tracepoint set you would like me to run, I can
do another 48 h churn run with it.

This reply was drafted with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre
