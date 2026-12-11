Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005181;
	b=dj9y4/4y/rvngWXww5ptTVUAfn8TSPUkR7oyWgd978yq3vMkycNtjQxbuRsm/qo7TeB5
	 mUdjEKIDXn+RZwGCS+yjCm1dbZDb8XuI1vFEfPCUwkI0JBC3va456kknopMbgPY39T43j
	 JVdTncTTiiGzqR6V4og85jtSxvfiC9HXqck6PTP5zW92Pqma+ag5e1UW6RhYleAJTmgGn
	 2Y6xT1GD9UEJbMKSXyMMg/ALAvyhhI9tPOem8FejNCxEILQGDOjXQOWvTye+vjb3G6THL
	 1kZBYIk0aZGFzJXHTFWuiuroLESGX6b205vW9w09XKUjI+RNS5GWkwkVXDDWxlD0Rbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
	b=tJknVxv05OJ8F+s23VfryYFUmaEO2tXZ6IVCOjpfz982kEFPsepgjcDEQvqHZVYeSqgB
	 VeaFZnVDzyLzMnrH+1KG65MG9ThAJIAV+rn7loT+ebOLIMUOLBTJOtj18G4m2hxWb0xbU
	 cy8Xw3PiUfJh4cEAhEhz8tSPJS1Q7L/hc9O9V7H88KM2Qu9XzbExNQQrP1dXPc7HFioUD
	 gsBLiCR3Yt5nAKM/1rhFMRsvZNG90EsoA372jSJesj//nMQS7OQLYQ/N+U0zaAdDVTQza
	 vY/NCbz/5EKDI16qtoFjgHymX3LuxZT3X2KNFQHZgJpIvV61LKRL4t1CryzfPmjVAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n8NF0s18;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4834B606A682
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 16:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4834B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n8NF0s18
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso7564075e9.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 08:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005180; x=1797609980; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=n8NF0s18zcPSplhtnfAbI58Ehub55bB997m7RBIyYbkqw5Bw9CnSMSmfNW74LK+SD/
         4sGSqELTVxCaB2KDP7GXLFATC+KZIO/2m2bu/8xDGd4iid8oNh3Ec1z/Z8w7qq6LE7K2
         4k3Xi8jRB2YHN8nJ/hLkjK/QY5H8PkghEec2DNOi5AIupx0fPp9fJZ8qlUO+k2P5Z59m
         YTHuH2z1haVl5e3llNiH6A11AOztOmLnn8ODNcQIrIriweyqNWeJDFNtqlqibzaeDlit
         OHWbDpy1HAuLCnk5cp47kdluqYyV/R01fpS74G49xYFfsjVA0DWdtR0PlKkuCurGiwLg
         K1HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005180; x=1797609980;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=rAbv+iS2CDyZ93R2V77PQPlhfS0YM3sAfP+aISQS5b7ccJzQYLOy/aTcO41giKemnH
         HlOvpAj2BCXQTWZWpCALcq6bl4uhGa5fnYVjYhLH54yYVXAOrIy9W8vlCcmVAK5NnhSh
         br/GWDdeuIqVQ0yVJrfr8euGjCFTm3LVcUDFf2GPPb+dQYDWJJGQoXfqMSPHFeygvCJY
         gPxguy/rd5gNboJf7TkOmT67RnC/sztAlHK+bFAYOoJdpx+/PbjzJdIf4k7Z7sR/BjKy
         AcI1YeGY8WtYCvHcmkUETpBTh7n33Vj7eSWYcwEfXqHjzfbqofdFc7K3A2CP8Ftc87wN
         ehoA==
X-Forwarded-Encrypted: i=1; AL+hErGi95dF23ZHmaecGilgCoybEcyj8VbQepRpAsgF+cWaYFO56KHd8/UV9PDNBXWO217Gk3Dy9jfKUPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+Oy0fygAlVYHueNrYqgjReNcBfFnjnkiyPbV5G6amUD+Fg+is
	TwnmU3/Pf1PZA8Eov57o6BtXz1ikbMc5xWVu/7XET4W4UnXRBRPebwDTRPWtec/XTtk=
X-Gm-Gg: AZFdTZdKA0mCxylTsM4qQgDrbPkYrVSLM9lAL4t4J1VGehxf9HzE99RAUtD8hpRO3+X
	BKOmkzaZXQ9vOyPYAjq5qV34zx4wIyvnzmi7hQWyI+5od0nbxYKoMEG3RHr/E13BnOJegbY7HE9
	kkw7WN+1fHrFkgSNwP9cU1l1g0ebYAUo1vw0KfpgZlG4qehpMGB209+lw61nS5G/rgxlcl6+F/S
	VSUWk6kRhq9fO3q02yIELX87a2AU3dCCVDPNSoUeg1zN8NDIw1BekxcxOpP6KRFZ2fVF+x3BmlT
	CDqcDW/GyUB3qPI5rUikXD+C7NpnNmQ0ThsceYJz5WZJV7kaB6TW1qTS2nAtp/MIyHM5SoAY4/7
	2xny+P0gq7/IdkUMUnIK9qQ76L6hB8H+UBtV00l/m6GVC5R0uVx/yfhKznBXXJg9dNQVpfsiVJX
	Xh2u2+mGI62iBxocf3NvGzFcH/v+glQik2+bkmwXSjrG27IE4Hi+VqV19Ll+6AQpFniyc8hivIg
	9rqkyKeTKet2t/ATx/jmTDV9ihoXVR2k/XM4vT7yJqsbP1uBBNOswgBqtMCWJZHI8ZCsgvpUF4K
	Tk9vOyUEyZBUTUGAfAX1XGfA8Ypb/H2k744bgjyK1Nj4jZy4
X-Received: by 2002:a05:600c:354b:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc27b8eb0dmr61367615e9.27.1797005179746;
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3423487d0sm6050075f8f.34.2026.12.11.08.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFT v4 01/14] clk: divider: Fix a division by zero in
 divider_ro_determine_rate()
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
Date: Fri, 11 Dec 2026 17:06:16 +0100
Message-Id: <179700517684.4130260.7472757098928653334.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1030; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=gFywbyQhtvFcKxc3BGQ7HSOAp6kWq8bOUqXJTCN/F4k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lV8XlfeFG3ev9VJ/sVE941/PzRNmtavv7b9yWW+T
 h2ODKPujlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAExkLxfDP5vQVatZnO7Oevbh
 e3/kiiy2MPtHr34s4LHIPbS+zNduWiTDf/8khwXNn9a/X8NdfO3B7NcSkxI9etTZxWwk9sV1XZu
 fxAEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> divider_ro_determine_rate() decodes the divisor from the register with
> _get_div() and then uses it as a divisor. Nothing guarantees that the
> decoded value is not zero: a divider table may not describe the value read
> from the register, and CLK_DIVIDER_ONE_BASED encodes a register value of
> zero as a divisor of zero.
> 
> With CLK_SET_RATE_PARENT this asks the parent to round a rate of zero,
> without it DIV_ROUND_UP_ULL() is called with a zero divisor, which is
> undefined and divides by zero.
> 
> Treat a zero divisor as a bypass when CLK_DIVIDER_ALLOW_ZERO is set and
> fall back to a divisor of one with a warning when the clock does not set it.
> 
> Since _get_div() now handles CLK_DIVIDER_ALLOW_ZERO, the condition of the
> WARN in divider_recalc_rate() is always true; simplify it while at it.
> 
> Fixes: b15ee490e163 ("clk: divider: read-only divider can propagate rate change")

actually it should be

Fixes: e6d5e7d90be9 ("clk-divider: Fix READ_ONLY when divider > 1")

-- 
Jerome

