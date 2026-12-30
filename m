Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635701;
	b=rxC+dggC/sviC5fnxuIfDxWy0nol4WjlDQZvB/SHrvGOuvS8JxIxMJEojlnaejTofI+C
	 58hQYq8Hbr13uE00VZCNOwLbjUi3CmqVtKtTrt4Zd2zoybVHo1/41SRH2e4gu66QYFK5v
	 wD1bzPseWnYRzI/niSUd79oGgiEFrEwl2yUMfgqg09qIOyC86WzFYGqgmvDne06kwQMHX
	 Lpa8UtGVuwY5MJY1yTH5X+J3fsKtX5/UiNIXO56GLFXHvQ02xVcJg1CJq0HXWXXDzWo92
	 AxNtjcMhPO2k03dvXiGfhbc8KXe6mSLAvdbW5dnmfiwnAZy8p8wRsdPpIGl3LeR3S/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
	b=HgCzbczU8jxAXQhWh0NF0NUysRV0lY3xOxCd03ieaF6/6WtFVhja6z2QeOBmAekxByZm
	 1OTCkLxU7HsxueWJVUugr18HRxAothSgh0rX49fupNLDk/ruIJ49MxekSbE3qE4kzr6VD
	 7efJybojmqkde+M5D8Q3lCH0Gi429FNmbULYD8q9qa1A0ALM9QWe/CRRIhC6Zr4qCH1Jc
	 wHHB3cOJEINcU2mONSQNJFVWbsDW0LNCXqx+9trvJjt1aFPEyk6IA+6bSxeyFo6qA46Km
	 5ubxOF31+aokAIIAnbGe/6oMR0dR57hFcrBVNxO6AE4igokPqu1eryLakDAOi2t6ZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qyKYo/N0";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35551606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 13:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35551606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyKYo/N0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so45871945e9.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 05:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635700; x=1799240500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=qyKYo/N0VkhBViXaI5RWInqPM5o+32gf0St/yEK6brD3j8+3KHNooxNmjrTkjX3v69
         hYornxIZOo/RmWyC0QE7N3cE27Pll0nbu0lfN7nZeVy+J8mCe+84T/e1N5zcFlf8RCWq
         o2MCz1RkXsgGop4J9d8GyFs7lLynFrDx2jjPAj9nwBIm9Nvi+gMiX7X1Au0bSTqRKJgh
         4c6dHr2cTQE0BF5uOl/D2NzB8A81ZWArBT9izc18oU8ILo/N/B4aVO4tXv7Hcf8BHFzV
         bysCxEz+8tFNIGIVYhWungWLvCjF3s92WxMBh7YokMpncFF5UpytQmUH8EOmx+kXXgx0
         9+Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635700; x=1799240500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=OtoaA7Igs7IGdCWs6trGwRI1rh4/II+QxO2WGzNKsYuZuDxs1jMkNTVCeDnwVRDw8m
         a6uuExq9YPSh0Zegd/tmueqIe75LmAb7z3SuwZ4WdJzuoEyDcVcCHPVeiyp0+edPEv5V
         dNG4SReSp9bcCwK3GWnDH5sSmbJQTB/LhOZDyzTqoSgxvY4uu9/jHDRPgRes+NE9mIQ9
         bJKpGHtERgtKwKaGfDbfcEDrOHFBiWCIMs+jy/oIWyHwJeydvddegs3zfwpzrl/cXeDF
         fl6/BTAj1mWfVyiV9NPH0R2v3zx66EzfcPWKdWsdwKbVxG2gJJy9iRG6egwciafz5jHz
         oUDw==
X-Forwarded-Encrypted: i=1; AL+hErFoM1FTKNkkZgCg+B2ZRd0WcxUfzZ59Nz4Vm1SZ7rymLjWiRPqs6sjDO6Hgqf5jeSOwM21ee79Aj90=@vger.kernel.org
X-Gm-Message-State: AB4q+uE95Vfst+ZF4vDZJenyDn0etEvRydvdCexb1e/9+xR/Z5sdGog0
	OhvSWovZypLzxlMHEvIJ50b+UcFC9v9inOre8+TdHLowUCjiAM0v4w6B
X-Gm-Gg: AZFdTZdENjrDWMoakWzUNtjRqyUPX0Uyn5g/GDVHJP5TWjAAoYwds0Cc/NjiI89VCgI
	uqhxoncVhXRdLFIHJwrLx5NUIIVUiuYXDw+GPTZMu/RPjP9F5ZxbsIp6A+n428SHsTDIa5gNn/I
	QiAZUxCXLRww5YKrB8t3soy3s9nqBMrnbt8zNFhrHnJFt288M2rkdNtichn0sBlhCBT8Pgm0h3y
	YucDus4UL/d2JyL73ThwQw72RHqjFx54V8lfzbhct0AY3bGFS2fVbqRDrcGCAupNK00h1NBPXNZ
	6gt9htho0+PHX+vOBGU+b7qV6IeKVrepjZ7pG1WRsked2Fzx5JQSvvIJt1mkumWnPip8d0SeL/M
	7sIgrXC5JafzL8pbMj25bPgnzXD0nxolKN+a/KYKZOAfOA32YHWatHmJ2o1WVPTKZoHMPJVx4Ow
	BDEXFtnEF6t+T3VuqCeJoTTdDxZmiI4AyzyxU16p9qIkItt9mh72U5ArDox9lIzNv9G2UI+H3q9
	u8ZEk9TLZYDl+HL3YZ5/6Asw2mmWbBGWQa5aHydXTEWtyRHg7YAZxDdDJKmuiJ+QVFO06jaBlLv
	Tib+rwFwrEheY/kTxuzexp9SQlbM/hknHF5ijtK+Djs3BE5jba1JgqQW7ZmSdsYA3HE=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr436642015e9.7.1798635699419;
        Wed, 30 Dec 2026 05:01:39 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm639844455e9.10.2026.12.30.05.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:01:38 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Igor Velkov <iav@iav.lv>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a firmware suspend
Date: Wed, 30 Dec 2026 14:01:33 +0100
Message-ID: <20261230130133.424646-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Igor,

I tested this on a Khadas VIM3 (Amlogic A311D, G12B) with
7.4.0-next-20261221+ (your patch applied on top of next-20261221).

On this board, deep suspend (mem) with the default ondemand governor
used to hang on resume; only the performance governor was a usable
workaround. With your patch, the board resumes reliably and the first
OPP switch after resume no longer hangs.

Tested over a dozen mem-to-RAM resume cycles, including:
 - ondemand idle and several cycles with both clusters forced to 1 GHz;
 - performance -> mem -> ondemand after resume;
 - switching to the top OPPs (1.8 GHz little / 2.208 GHz big) after
   resume.

The firmware leaves the PLLs disabled and in reset as you described
(e.g. HHI_SYS_PLL_CNTL0 goes from 0xd80204fa to 0x280204fa or from
0xd8010486 to 0x28010486; HHI_SYS1_PLL_CNTL0 from 0xd80204e9 to
0x280204e9), and your hooks restored them in these runs.

One observation, in case it is useful for a v2: when the big cluster is
parked on cpub_clk_dyn at 1 GHz while sys_pll was left programmed at
1.608 GHz (saved CPU control 0x64010400, saved sys_pll control
0xd8010486), the resume hook occasionally timed out waiting for lock:

  sys_pll_dco: restore failed pll=0x18010486
  sys_pll_dco: no lock after resume, CPU left on cpub_clk_dyn

The board still resumed and a subsequent switch to performance and the
top OPPs (1.8 / 2.208 GHz) worked, so in our runs this looked like a
benign lock timeout at the lower OPP voltage rather than a hang, but it
is probably worth being aware of.

I only have G12B (VIM3) hardware, so G12A and SM1 remain untested on my
side.

Tested-by: Jose Nieto <jnieto.alaber@gmail.com>

I understand from Jerome's reply that the notifier-based approach is not
the preferred long-term solution; I am reporting this as VIM3 regression
data and am happy to test a rework on VIM3 if useful.

Thanks,
Jose
