Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672600;
	b=IMOuZGGD8jX7nsEkW0RKt8ZmZy5ftQki6lGn4Iv41ODjxFzaUnTqz0AES1HQ9QLQUbTC
	 iVBvScP2oKGmD+aIUCH4j6zCjGz56CuMSlywxXjTzfbB7hra7L6Yg63dFQl8T74f5PwdO
	 pQEzGDl1pFFIrDVFGVZdF9iQH3x1TCZE+7icDi6gCWZEwbncy7znFt1hzjunHQ6Wi3Fq0
	 UiKrgse24YMIcOBWKa2LOymb63gD4HRvJ9AQxo68NVNYWQB+PpgB4tHg9yMRUQ7B07ovz
	 LHIVKCvuxx+aS3ZiX1N7pe7aHqRKThDmvyPLhNt79K8JvevkfYDQc/lrZoo+kdGWSJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672600;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UA8FkxdgjWvM1KVaOTUKbcBEtY5RYeS7KgbHAgt4458=;
	b=F7YIAuKK64W1oIIOk03OfqFYe/5lrobE8LLXrdxQyiLm2r+bfRV9JZX1Q1YuEAWi1Nyn
	 E2RPj5pgpI/OtG6hcR3wAwsiiXiVFUaU/vvpqGRR0jQyEzMlDt/6phAMo8EaOMlcWJsBK
	 O8ZVZ0xlKa9xwlGe9iH7Q1fPpAtLA6yTEWkp0+HQI+zwGUeLS94VfNaMOl9cqFryfdWfU
	 cImN/fqJLFRhZOVthBtyENYT5ewvSMwvHzMkklgOqPt8Ue+jktSA9l0UA+ZXCyrPvJt2t
	 g/zoPpu0HrGwiq//aBsb7lQvLwHQUpU5892K6UHXYzIllAQgviwsnv0KPSje16Pplew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B6A606A334
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 09:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B6A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so970882f8f.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 01:29:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672598; x=1798277398;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA8FkxdgjWvM1KVaOTUKbcBEtY5RYeS7KgbHAgt4458=;
        b=BSj3wWc2S5AU2x3ygKYhwe0s90qjtUp2ZadwXJOSWkC/Svho4j/Yef+L8zLuX8POeI
         NBMG1tz9QIwsP6VHbVu0SxnY393rsV7efTkUwjY+XDMCyJp/sFeF49y16+Y+mMyY3lro
         eOzMFjy00rRFwLz3bvEwKvlypOKtp/YkhaKqZULQUzSoebTSJrO/hl65h84lWi3Rraxr
         fOT7SvgrltSDdZVva2zPVmFQdFU4VrO8MDuMAj/BbBv+ckhXkpIRlAPIDQsfh1+/FZsE
         EwKXiC4zXAIPVf8n0wgkQfwBRU59v4XG5UzjxtGgNYZG+uu3qJgM0tGCo6YQ7coeoDKa
         qYdA==
X-Forwarded-Encrypted: i=1; AL+hErFSaO9UvDI83ZeCZUtOUSgoOdmeyHYqG/2UM510uiAkpR+JmOCgK7McoE8ppY3aqhojUXabW19sO4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG208G3AWp5Jhk+ODFE5MhTnd4PfhifIOGh2/7gL3bCcK2byF7m
	74Oq7X49zANrKx8u2VcIu+tPmjjOdbASbE+WTigS9yJqbWVA1pXd8GQb
X-Gm-Gg: AZFdTZfjW8/6EuLTOEV9ZDDphI2zE+895o1MkST1FGekwGd1RCGq3pdXR9GR97QhreY
	xfTc8hI2DZzGZsDEKew1EwQwKOUhpxr+TSffO4ZEeou78vwp9ozgOCr9pSh0yhdbCxcqeTYknm6
	BKfbLJHThArkZCzwIPRrD+qQ4WU8HN096BbK2Q3nOYSYtc5uOIUlf4Kw2fAhsHwoQ3clophigMD
	+avxW/0NAD9R2/B9EKGNcdQsn2Ey1M3x57UFGfsXQh9T5uaFgOewxOGb8aUGOc6p4QXydBkifxk
	P8+TUG+PJ2edZrxAdC+onOy64gEK6NJI8Wquk6ZiPgdyN74gkGpRdInjnX8pktda9N2JHdE1/xt
	VWWKlcvYXH29XY4j/yRbFum0V17lKrCSj4rv9ptiiK4KNgwwydR5ptOrZCDytP4FWXJEIo/Y19B
	8a1ZWIKRtvMtupOYFNoyUfUQssek9zsU+f6m3G91bXSMuH9nxR4dI5ayriCkLYHi9kkkXDv29oe
	WtPMr8B/nMlhrx8+cUhhwxJFLh0XNs4XfAfYenxdVQLia1iIOY1rXxVjILg9QmCstMagLqr3jZG
	j9kKNZ2kPJPMemjD2zILHhfGk+l2KrBCEeVZ+DKuvu0fTKddgAX/3hi7KM3ELc9ZyH7iP3SWty5
	bJRWwcZDEInZTYw4M1iLiAUBHyJrc5wwqtXgRPvOAciBH7w==
X-Received: by 2002:a5d:5f4e:0:b0:4e0:24a1:6428 with SMTP id ffacd0b85a97d-4ee5383e049mr4904386f8f.26.1797672598331;
        Sat, 19 Dec 2026 01:29:58 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm2595105f8f.31.2026.12.19.01.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:29:57 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v3 11/11] clk: meson: g12a: enable rate setting for vid_pll_div
Date: Sat, 19 Dec 2026 09:29:54 +0000
Message-ID: <20261219092954.916158-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr> <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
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

Hi Ronald,

On 17/12/26 19:24, Ronald Claveau wrote:
> Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
> disabled and its "hdmi_pll" parent is enabled.

I tested v3 on a Khadas VIM3 (G12B, A311D), on a4b9f7723cd9 with
Jian's meson_refactor_n v4. DRM_MESON is built in, and the monitor runs
1920x1080@60 (pixel clock 154.19 MHz).

With this patch the screen goes black at boot. It is the High item
from sashiko: at "clk: Disabling unused clocks", CLK_OPS_PARENT_ENABLE
on vid_pll_div makes the core enable and then disable the hdmi_pll
chain. The enable does nothing, because the PLL already runs. The
disable drops the count to 0, and meson_clk_pll_disable() puts the PLL
in reset. CLK_IGNORE_UNUSED on hdmi_pll_dco does not stop this.

What I see:
- One second after the unused clocks are disabled:
  "[CRTC:44:meson_crtc] vblank wait timed out", then "flip_done timed
  out" every 10 s. User space comes up after about 9 minutes.
- clk-measure: encp, enci, hdmi_tx_pixel and vid_pll_div_out read 0 Hz.
- clk_summary: hdmi_pll_dco hardware enable is N.

With clk_ignore_unused, the picture stays. With only
CLK_OPS_PARENT_ENABLE removed from g12a_vid_pll_div, the picture also
stays, hdmi_pll_dco stays enabled, and encp measures 154.19 MHz.

I think it depends on the order. Here the DRM driver sets the mode
before the unused clocks are disabled. If meson-drm is a module, it
programs the PLL again after that, which may be why it works on your
VIM1. 06/11 adds the same flag to gxbb_vid_pll_div, so GXBB/GXL with
DRM_MESON=y may show the same. I have no GX board to check.

vid_pll_div has no gate, so the parent enable/disable during the
unused walk does nothing useful for it. If the flag is needed for the
set_rate sequence, maybe the parent can be enabled only there, until
the DRM driver holds a reference on the clock.

Also from sashiko: the commit message says gxbb_vid_pll_div, but this
patch changes g12a_vid_pll_div.

About the DRM part you dropped from v3: Neil suggested that my T7
display series should follow your work. Do you plan to post the
meson_vclk.c conversion as its own series? I would like to base on it,
and I can test it on the VIM3.

Thanks,
Lucas
