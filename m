Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795890523;
	b=jcthegkOiZfNZxudQ1z46Iqib7nawhnZ27kxtLX5bTzJ9W+coUWbx6Urp/4A003HPsEU
	 /+04bRrF+HztyHgcgdcf4l1jJ2NiTHL/0O3QQR43r+DBCVhSvtjzID1s+pr8rgY6/y1hN
	 PWowPC2zT7Sfbg4ctdL6jqkp4OCuHq482tdtkdZarftVd0Fn+EgLk7D+d7BawZ+UhbIFz
	 3VUiex+XtNnQZooDpmaeAUCRTlTBzAKs2HNYTFLw//cV/o+YwzNAkwMJNOkAijU1FSg7c
	 2QNoorIxwqcZzdkIy0RgBPMxzVCL7zFba/InSlQFnVU59iOrfflOumX3p32+WgexXCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
	b=pgIMfOjvlTXPgab7LsOHV2Tv8YKk0uwngHN8EPaVqQjchlDPlUNW/xBdXqrUomBObxQC
	 XzG00mDhok7No6T/7azjAXaeZbVnva7UBOlNwFOeS3my3fAEHSX3OI4HTr1M9oUQOgA2N
	 CePYqXBpnOXLl9dNnQ4nKmxFaoXlwkp0aLXnom9vp0sjlKqosvDRMadA/065b7TGT6dkU
	 MHsQ+EttDdQGvjEOo0uN5lFewme+cP2cy00vVclrfo3U7T2YPfcU1lcuLR1CBxYB/gY+Z
	 6kOW4EEZ+TTWCTI+8Bu5AIvZT+FmCcCewbPFLnpVBcEVmQtiS3Z7bewYG55D8JGeZiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	spf=pass smtp.mailfrom=tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=QGSQe0st;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E104C606A31C
	for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 18:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E104C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oss.tenstorrent.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tenstorrent.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=QGSQe0st
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67c24619b19so7837361d50.2
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 10:28:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795890522; cv=none;
        d=google.com; s=arc-20260327;
        b=V4Z3idL+kQA6/q+XN+FzQw/vqXs9xWBpuFnFXxxmE5jp4liK5ziJNxBK/xW/KXD9ie
         JxLhywVKR7NwDX88MRx9Wc/JWq08cSOdQkufh0KGdmR2n20PcM4Kii5UoCEgEiMukv1p
         tbQY5Wcb/hQvqc1KRW4V83gmR1QCz4VOCLryi1b7+K26CvaMRBCW/wcstombAXvoipDk
         pjWE7SKYryNxCKPDjqySzSpq4K9MBhDa52CYNnf3wnfA8hL2/93TqdgtNrMleWjPvscB
         GU0jOY831UyLso/63lqWx1tK/zmCHYPmWpzvoZyBhu4GMFJqbdutLPJnnIY7xxJl2knt
         +lyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        fh=trkjp32YMDzUiPIPIHqjxJ4yxVQBUjwGGhBi7RgJpWA=;
        b=gtltnWad5mezoxw3xIOyP8PDzmRmvoimPORhqQjK9ea9DE1zu9IZokzkRzfE65RX4z
         PD4R7jGBcmS5E1kC2OdwDOXQ14uIBUXOcmkYidhlpN0K3oS5aCKkITPXRvn/i+UYSjKM
         U59utBC2dvQ1y2Xlii5tmbuFsEWLXaPr8EtpujDclHTnHhu7+LQqAZ48/fAS/2i/lL2n
         LyIaDvZePkOjANsR8hSnb86vCLjKKkaulfR4yLODDXW1RfsZyukZP3bmo2Y7H0anmh+A
         J+gg56GvgqOWWIrUKM9/7zmTVASkVqyNe6FVLVfuvvoQP9CLrqUSPWIJPG7AVpnEZHe7
         NZtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tenstorrent.com; s=google; t=1795890522; x=1796495322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        b=QGSQe0stvKDF81xmNZprrubBauOHFkvGuED7xREr3io27eVMW6FPMr5wDqVegg6Dd7
         FmTFp130tXSKGMZ5kRYtrzQIYjdmW1tqR1mr9RISxJjWoL/tHPoz4dqiFd+fghLizpOr
         5qFaYsw28/ZeU5qBleAfVtF+mF4XjnZGTco0F2WkdIwUJFa/+iUM1Dgd1RmaNqzOhHRg
         a9qnhnGGD7qhro2/TrYB0og96UYap3ETnsD029MzpSa+YxMRRkmPnTCCgPGmGpnYRift
         djUnoWoa38uFrPXk3iAUKKWbmbhBuBdq6U2RfYMa8lrPYJ/4NZWDWBcrBDbYOR+9igvG
         gGug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890522; x=1796495322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        b=usRnBGpDGlY/bCjEuEFLknRTIa3HXyjCm7Erkz9alpZB9wOvZBE0kEYk+QI+iCwsBf
         y+CmQzmQQ9lFRFbTyYDdHXxydWih9g9rEWwfS9smiPMnd5SUFw8oc/ytpv8bUkjSh01K
         fUnw7nztrSLqPOa0FB6luqdd7DcBXkik6UmgLzTgcsU1vnj+7jneyQHOqRaivrkoon74
         BQJlblmsXWQs3LDKoscPmQZNZT+zts+2vYqQwAQUNMr94GT74CXUmq5Kp1EQKHrvVQs6
         Xv8qOMifVCnZVBA4oeLnD+esH7IjmmnSyIf34gvGdmADXAQggPGfoHU1pS5IThAHqCHu
         urjA==
X-Forwarded-Encrypted: i=1; AL+hErEHm+uFeWJrJOw1JWs7TiHWqrNkj09MKCPUuxAcZpwP1nfwJXoTEqeEj/kPPV3shzSEL6m6FRZs9VM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sJ/qeZkI4sBQOnyjPFs/3aDZMr6tH6wtdqGlAu0s+9hnJiRtV
	i01sjGny/44Pb8MItmSTxhdH0Faw6QCibz0JXDXH90G+xOB8kwtoO64PdTZbnK6iOKPrxt4SLAV
	a/yYyYfbt8CmPyp0x4AqNOc4lHdZpFIx8pf3q6+HyxQ==
X-Gm-Gg: AZFdTZfN9ut1L0x9HX7I7mHMj4+yCTCue2vYA3EBfuRMm1YQbiUyUXJ3EQTkxO1Y4wq
	NsMrgv/648DgxyLTCOpf2caG0y0kT47qO5A2cRkjUYnGHZJinTm2sJ7NQ6zP/a/NwZUvqTQqd6H
	9Q95oywLAjkA4tG/zHEP3+4nPQ8FUQNwwCVTRHSDdp67qmb+wUtieUK0oVydYG9pMSS94rRKgut
	/oZmszQs8bJvccDLUq8d6dPtoDiWBhOCKT/7Qwsm3HJ5Ok1tQnV0rO+qhZrO6z6dXOjRv9RBZvJ
	0nwgi1qS1kf+4G8W2/ohZLC1eu4QuRpHpL5AiSIx3zlqIUSh6C9+7m0tRUpMRuVcLBQxTY/ly9v
	EXcnt0a4Rr8CVF8+YA5iD0qYZWng8FHI1F6Hq0oqgUOW2gYpEj8hIjpSa6AmP2Mp3p4vTNNX6Z1
	stI1jvGYO2J39A+W/e9JVKwGfh5g==
X-Received: by 2002:a05:690e:4891:10b0:67d:be3c:9582 with SMTP id
 956f58d0204a3-67df449824cmr9371427d50.74.1795890522147; Sat, 28 Nov 2026
 10:28:42 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127132958.2714501-1-lee@kernel.org>
In-Reply-To: <20261127132958.2714501-1-lee@kernel.org>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sat, 28 Nov 2026 12:28:31 -0600
X-Gm-Features: Aa3M54oQdM03MJf4PgL0Ruo6EP2JNZQRLh_LJ7oypx9cVxd1wyP_7u-WnMa9NlU
Message-ID: <CAEev2e9aYuRtYg=W=+PNi+bfhxUv8JHn=yJBzgZTDdT8Cy3STg@mail.gmail.com>
Subject: Re: [PATCH v2] clk: tenstorrent: Use prepare/unprepare ops for
 Atlantis PLL
To: Lee Jones <lee@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Joel Stanley <jms@oss.tenstorrent.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-riscv@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Fri, Nov 27, 2026 at 7:30=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> The Common Clock Framework invokes .enable callbacks in atomic context
> with interrupts disabled and enable_lock held.  In atlantis_clk_pll_ops,
> atlantis_clk_pll_enable() is registered as the .enable callback yet
> waits for PLL lock using regmap_read_poll_timeout() with a 500 us sleep
> interval, triggering a sleep-in-atomic bug via usleep_range().
>
> Convert atlantis_clk_pll_ops to use .prepare, .unprepare, and
> .is_prepared instead of .enable, .disable, and .is_enabled so that the
> PLL lock wait executes under the sleeping prepare_lock rather than
> atomic enable_lock.
>
> Fixes: 23c8ebc95284 ("clk: tenstorrent: Add Atlantis clock controller dri=
ver")
> Closes: https://sashiko.dev/#/bug/linux-980395a6-f282-478a-bf18-b5695a725=
735
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> v1 =3D> v2:
>  - Switch from .enable/.disable/.is_enabled to .prepare/.unprepare/.is_pr=
epared so PLL lock polling runs under the sleeping prepare_lock instead of =
enable_lock, per Brian Masney's review.
>  - Keep regmap_read_poll_timeout() rather than switching to the atomic va=
riant.
>  - Drop Anirudh Srinivasan's v1 Reviewed-by tag due to the implementation=
 change.
>  - Drop the other patches from v1 that were already applied or superseded=
.
>
>  drivers/clk/tenstorrent/atlantis-prcm.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)

This patch fixes the follow error reported by enabling
CONFIG_DEBUG_ATOMIC_SLEEP.

[    0.295960] BUG: sleeping function called from invalid context at
drivers/clk/tenstorrent/atlantis-prcm.c:329
[    0.296056] in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid:
1, name: swapper/0
[    0.296089] preempt_count: 1, expected: 0
[    0.296484] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted
7.2.0-00071-g9a0518d4d70d #2 PREEMPTLAZY
[    0.296651] Hardware name: Tenstorrent Atlantis RISC-V Machine (DT)

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
