Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031374;
	b=DZ/q+CaHSABeXIVFBn+h1DT3l2M0zpu95XXgntGwYUAQeMbIZe0ijhZa24iksdGgWdOg
	 6RLHA9HARxNWOqHs6xVkU8no3u/HwYISXIWTGROa5OCXB9/2w/8P0ux8aRGMUEyEA0pSd
	 uj6YUikxuYFSkXgiD75/+zEhVGWlBYcL15t8s7XHj2kzocyUDkEuc39CeCmqyFFSAKJVh
	 Fi70cDJZV8q0zO5inI6cZxRSTDMzQ0vIRdtxi3IR7sZFcVf8OoiQ+hP2hQmjoKC7uYqP4
	 dI9DY0/T2mVJtdLiOAx71rY8w/Wk4l0D3olPEWKpa3ssNiN9M84j59l1kLl7Oj/ZaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031374;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=;
	b=RHp/oMTSRXOnBGbVKHjnDXTcv8DJXoEMqGKIcEoxil6gPdbWYYU7M3y3UXVz/IezlH22
	 uJfrm9sw1E65aKwwI6POlMt5qPv4dMqvLaiDt4Kk/F3dy1AzUmzEtK+7OX/TEImrg4mII
	 RT3iZDvqBP7Z1iX5ZId4n5evq/DwWtZupeMXxxIKn3lF1FhsrLFNXL2PgcKvCJNc33WiA
	 Q86fgXCQVW9JfGc99SYMod5/3qa0Vt/fpvgx/SVyVPu6Q8Q/EGEllL5ms0VSfNRJKh/MB
	 46p4pbjTfhX3Uliz633LI4Ys70TfzAdcdpofxuPKS9NFiUP63oXSOmTy4wr5ba75NJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EE6606A31A
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 13:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53EE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so5582165e9.1
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 05:09:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031373; x=1798636173;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=;
        b=rIaIT+7tM0TV2wv7bK9iIwFhBwlFDva80FZi7NjQibMcqPezKsp6Nf2vgIzEpVsgut
         9KSlztKuuLmhyESuznaE33WIzvJ8KYqAQYbR0ZD48tgC6JIsH5OkJSY3/Z/4+YKG9qA5
         AcDmXJjcu55rX/vPmXEaN9vR4J2lPvl9oWR/yNzw2R7h6rC+ECZZPbFsrjoIXHx2nlz0
         Zl6U98kzEsr5NdgKQQ22SNPK1+FhQgC+t8r0+KBMqmg1wiYQPlts2X7bFzLQVrUdK6aq
         MeZcfAVBtTypOOwj6qfDN+zusfsMRg70YTgZZtdfS4PHXKckivuNt8+tdwSJ0Nb/koJQ
         fLOQ==
X-Forwarded-Encrypted: i=1; AL+hErFdXYOdLpsWblP6ONKQ2yBqfgFfMqclU9KMUmMdpAkXwvmTZirjRZC2FiNSDnCdp4e/ZvkDGUsfNXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/4JKuR5ZFn/4z02Eyqtq4iapcoXpZNOozPyZ5RR8lTLMukHtJ
	/QbM0140pO73k3iLt3CgxR+KJRoCyresY/W3gr1opTTVJyZ0F4dEG//B
X-Gm-Gg: AZFdTZeC+Benrrqn6guEq1iqCws6+a0gXqO0Jwr754g1/6w69EjPpmJvMayFpOvSVO7
	NzsIHIa93OhulrifJxvHP8MHzTwghEPn4vH9Dlj5D6VU5QwmZODtps5xABsRWhBdAlQYzFVmdP+
	WEICiXd0A3CqlQ5LlPGFqwVGiTry8lSqnIhXwfLl8g7pi8DHHH4iBF/MGSMwucSFTGnrouk4QQJ
	68Cd9bav/LASKhshw296WWzJFP2bWxMzX8RzSP3oVagZhKYfK58JTHMtTeC3PCfZ4SIAfzXneVx
	Y/IC+h5aI4orWS2Fxc7A3oeu2Mr8POsrhXzcHy41atm3Da0NP6eoh1Biwy4CmLho1hTcNOxVMMS
	MppyHVkjTXOVAHBb1qJIXCU803WTNafVk52j3Do7S/gQT1NypWJ1MevbVrhB5y7zh8KpEl3H6JA
	ryLZy6H9aajxzmkbNWvn4sO+0M06kFtK0Wsi+cfC69g63xC5G83zlYaQnABx08zPajpPBOPGzNZ
	GtEfgaLiMw57tZcx/cUYVDSU+nxztfoXl98oKG0q4Pjti9exzMN2zsIL/EsNx+k81cyiT5K4q37
	9sE5PDU5yxdr1ykhxH9GE1aew3zMnI6URYXWbBNqUeRBLaGYz/haeN42HR9nh/izJAw4/r8+5tD
	0JBtpaXrqsDrPZ0GwfGRvEEiJfQyMuQAmRxKtono19fvjow==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr99358095e9.5.1798031372727;
        Wed, 23 Dec 2026 05:09:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm190787325e9.13.2026.12.23.05.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:09:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v4 00/13] clk: meson: gxbb: let CCF drive the HDMI PLL and the VPU VCLK tree
Date: Wed, 23 Dec 2026 13:09:30 +0000
Message-ID: <20261223130930.1093677-1-tanure@linux.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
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

On 22/12/26 21:50, Ronald Claveau wrote:
> Tested on GXL Khadas VIM1 HDMI.

I tested v4 on a Khadas VIM3 (G12B) together with your DRM CCF series
[1], so the G12A set_rate paths are really used. The black screen from
v3 11/11 is gone.

The HDMI PLL, vid_pll_div, vclk and the ENCP/HDMI TX clocks give the
right rates for all 13 modes I tried, from 27 to 154.19 MHz, DMT and
CEA, with and without the 1000/1001 rate (DCO from 2.967 to 5.76 GHz).
clk_summary, meson-clk-msr and the mode pixel clock agree each time,
and the picture is good in all EDID modes.

A small thing: the commit messages of 06/13 and 11/13 still say "Add
CLK_OPS_PARENT_ENABLE", but v4 no longer adds it.

I have no GX board, so this covers only the G12A patches:

Tested-by: Lucas Tanure <tanure@linux.com> # VIM3 (G12B)

[1] https://lore.kernel.org/r/20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr

Thanks,
Lucas
