Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436051;
	b=ftS2c2FabDmg0wyahpUw1fhN8MIpU2XYRqY3EPoarGXMV3Y8BVueI6zcwdAwNQpr/UNJ
	 SHyjkMp8mQzIJmCnqa9Pi4iIyAsHJppHOAWun5RTY/ecIVFuP8HeudTmnCspz1nSVpP/4
	 zSsrO4Qtpcqmp3YBiFLzGDMWS/l6kH+re1ZLDXHn1daQrwxHZ6T2MFnUJnx+j3RKqNCxV
	 OaEH7hEBFzim5rv7KSYczTGj+0RXbnvwuop+rjKwTjcPi4KEJfkmGMfwiQ+O86JcxNMLy
	 +EhiRt61ip9DYxZNHrSBQBv0FRE5Ngx9OL9eGTqqdO9M7rHpryC3izK/QwL30tghIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436051;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
	b=qFmr/r/IkYqHooi2IaJOUB9zlQVOTQbQZqRtgrTwe500TuhP5A0FQSsJAJ+sez/mPkF2
	 Av0OdGtACvQcYesDP+pUTAy0CxY9yKDcTLtp3vDXKqZWEf9Ya8sJs7Ia8jCzGcnk9f7Cp
	 jrPHXgyBnlxl2cByxlk5rC9dJVYS43wdpKzuxWYVM7nRniUe2Fb10LW7qWEicqKY/ViJN
	 UoKBLfmH4iM+dgB1EI3cFRygxJT4hTpBNZ17SUHfGd4P90kU2D1kbiWHrosyvqLSmlGLG
	 qS+DylQIn/8DKl/FlUpw2awB8Q7pyIwW6FVMlhwUdADT3Oxv58SGxmd8tYMkNZH38Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6BA606A320
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 15:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1819688f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 07:47:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436049; x=1798040849;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
        b=S0LHfwZ5EtT3IdiQCMwgXE0BYkcnmWNAWfczUxbV122RdT0WptD2EsEl3GNRS8dIB4
         ygvkqv5aCzvnTTncQgQgag0bHTB2/sOq242/7Y+JbjPWLk1MZoZ7ya8Pgx5wau3MfidZ
         lythWIetnB747W3HxZx5Hf+EiYaiaiUpemcCBlLkNr6DtviE9QDdL9QUDUL/vrVs7p5z
         zdd9nqu/+FiT7ix6oHv3GpTm46lrJ6V6mq3jCxGO4BQCW8JmUG01oj7cJRpXjHZXB/RI
         k3SxKbWIe1KAtoYWD1XdszMWA7GaBmeN7HHuX5spGWvsX18kNZTXEJwGM6coqBNipXK5
         UA0g==
X-Forwarded-Encrypted: i=1; AL+hErFSV1p2/w6D8xobjlMI/LMwOfG9rhuQ/ca6mFgyzok/vX66akVKvdoIYEfAGxID3CHLLPlAuYarbiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw515AzcY0fSWHm4wS8nmKk6xmmqzROyJwcFDg5pvCymyOvDhi
	StrIeypd9FCQcLBNQONla8QPc/dRDOcSkw/Yvzb0Bkj6G0/IxahNkoBr
X-Gm-Gg: AZFdTZcKafFJ3mNq0hPbKfLOPvYBYBYtWVs0kVTLt4KwseM1/vHlsSH7nrSwvfF46xx
	gemBB2pNFKJJEQn9YdfeQmbsJkp9NY+WeCbcDe9aDVXRqxGREIXO8DCeE6g4K9rwc/mX0jdzAei
	jB9M6D+Et8Vl/flt/KYB1DCWV7BSEmVsf1U9467CkEWd/jbpdAbxEbjwKAjigrF4plhLOr8GeTZ
	oDv7OjAdaKTuWF6jKRs+xuhzjdGZS/CYScOiOY7td99hbmWwm43/Po0BitfNm5P1QWl+ExOppm9
	mQTVFwUa6ZBQ2K6LHUQKYEN9QkY/apMRstQy3OdRnIYzgcLqr4Bv4lCvoYLwelLUp0yuaVuqrI7
	JV2DhVP3ZHknqIqFIuFn9Bl4pCF+L2nkCMTdmxhdC8kCb7ndh3Ld5AB/f3HO/nd/TA2PaVtBsuA
	p5WYpxAh27xqTZrOpIULvJJGVW+KuUpdlxBDPkVKHRrtCR7Vj2k0FvhMHcfDKP0BCXoEqcy83TQ
	btD+ub5eFA9tcppnq7GSFSZhvX1XrMAOgB/ff2fltFgbuxCHHjNYHbME0fk60TqN6eJpG0kYvKC
	nHoO1t1vYlAIUrJKB55/REOQ6M57b4IMbNN6RU5wVm/yP1Ci6WgDmS6O0/FtLuYS5BhltPhv58Z
	B5k7eJ4WLh3Tsy6CvIrKfdarUiioJRx3RuZk8n/izNeU2nEJxIbEln/HwwM3JYysl654=
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr6258038f8f.11.1797436049390;
        Wed, 16 Dec 2026 07:47:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm6830402f8f.36.2026.12.16.07.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:28 -0800 (PST)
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
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate and determine_rate support
Date: Wed, 16 Dec 2026 15:47:27 +0000
Message-ID: <20261216154727.1485022-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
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

On 12/12/26 21:45, Ronald Claveau wrote:
> Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
> `determine_rate()` and `set_rate()` callbacks to allow changing the
> divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
> under the `CLK_MESON` namespace.

The T7 needs the same ops for its HDMI video PLL divider, which has the
same val, preset and sel fields as on GXBB. I wrote a similar patch for
my T7 display RFC [1]. I will drop mine and use yours.

Two comments from my version:
- recalc_rate() rounds up (DIV_ROUND_UP_ULL), but determine_rate() and
  meson_vid_pll_div_get_div() round to the closest. As sashiko noted,
  the two can differ by 1 Hz, and then set_rate() finds no exact match
  and returns -EINVAL. Using the same rounding as recalc_rate() in all
  three callbacks avoids it. Mine did that.
- In this version g12a_vid_pll_div still uses meson_vid_pll_div_ro_ops
  (sashiko pointed at it on 13/18). I have a VIM3 (G12B) and can test
  the next version there, and on the T7.

Could you send the clock patches (01-10) as their own non-RFC series?
The T7 clock series would depend on them, and it would not need to wait
for the DRM part.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/

Thanks,
Lucas
