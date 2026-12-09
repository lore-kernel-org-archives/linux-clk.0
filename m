Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831281;
	b=cxWNStkQLZl6z8ETF/VRU8+MXXM+dO6+azHBFLO5q3PM5T8zhRJHrpiXibJu8josKy8/
	 fMHl6Rbbl5Vprx+jY5Jkd0jIhORjEIdDlPgb/A4jAftHW8DJ1maPLJ4IbX8PkeXU8imb/
	 SFns5sfoHBZ/HrbwloHtxTo65vSZN+EJLS+pnQ4II2SLgInz5YE76/dbEqzexKC6IUYqE
	 aHCTHYb+hpo2lWecp7TgauTeYSPxBzFMrKY0Je1lepIBuy8sn5zQZ3onVD70VLn54ZsbA
	 F6lbuPxjxvF+nAOuTy7n0HRmMLo1seeUIqw32WWfm8CdXwXZ/2rrCMnPqJcTAYHhH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DdFXWS87uNxp4497cC3WINMu/qTYLLzH3gY0Kra0PLU=;
	b=1xJYyY44fpUhlKbxtT9W9fZSPTLI3CoC0w3Wv8o5jLvOi8B7QvYWc5bmSFLbxxWQnHHo
	 CWezeLM5TEj04Ws95bNbajJ+JhjIuYD0KQf2kPHBi4wT4zG2xHDnnDbHYVOV4klJ+PgaW
	 rfPG4tAQPAS1ZFeSbi+eBV07JpAaKgQ6bKixMzbNHYRBJbGaCvIUBwb87g1HmhMisKxJn
	 547Kuc3Ik6Mw2n9wtJd4MD9rNA/ui69ivvbjYsnXWS7RbD4OPMEvKGnLoq8uqv1/dxPi/
	 nfAN7RiZlGZEbPCfcg1jXYPP7ktMeC3Zl8Zmcjot6cBnDiUCoewVxFi1ktICH7L1TDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bRxOpFRn;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BAA606A335
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 15:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09BAA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bRxOpFRn
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so751690f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 07:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796831279; x=1797436079; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DdFXWS87uNxp4497cC3WINMu/qTYLLzH3gY0Kra0PLU=;
        b=bRxOpFRnPlzjxEIGyAFK6rAk7Nu2o5/jhzS9VrgCy9FQWFOmZcV1cS7DdFlN7rPLzh
         TmF2R6iE89regwi4hU/+3O6cTcIecBfI1KOIjzwvKbJAQ+9W/I/zNnRiHWodPKKQ5LTI
         whK1UiF5WNnH3jMzQrA7zY3Zefzg4OKhnGSs6L6BE9D58FqoKIVkN43pz+Dxqnh7SkVf
         kFk9ac9Z4CjoIqD18HE70mEtEJyWgpRrtMgxHJ/IRD0DFxSb5XxxRAp0QF8+WtMXKJFP
         C33RI9mcgqDxIe2Zmm0wmvINqpUZI4zz7mPQxF7Zjh+4xduCwaHG/B+qq0PpZ0HIEHPw
         6GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831279; x=1797436079;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DdFXWS87uNxp4497cC3WINMu/qTYLLzH3gY0Kra0PLU=;
        b=pRnSCbUW9gp1LqNNL0lXcgY/f2MBR/mfJIhlqXKaJbedUHpp0mrx6GVAaHYxVtrBtA
         eP0/Bb8+SU07ZkicgOBGeXbddgCTr1pyo7i2ZQkA6oygHiw/Op4WBhVhtFAQULSLImMF
         5nr+OmUYRhDN6Hx77pcnEy2RNRQXxaAzykt/2NlxAVqwsv0Bg5FtT/LHyqUc7eHDLZKE
         KKSEfHoXl4SmPfU+SQoeF0hEUXCWg7qPKtCewEEt3wXMdUxxspwYPJUm/yd7ifXX9x3L
         6csVq45P5oIn+JlCygGHOSrrHXIbEBGxrj54SWks5th/BXFM/sZb4BlWyECXqbHjduAC
         p4zQ==
X-Forwarded-Encrypted: i=1; AL+hErFp1GI+aGiRrzl2PQ1LOLFnN54qz7MMph8MciwxX0/jLu83inasUf5Y2JVP1vHc0ml5PMb5UqkWwyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKvKzcPAtNlbFmKLAMj6nzSOMuZXrwpjtZPQNQhylRfvJ4Q24/
	ytv+lKF5V9+o8Ym74XauAoVevc4lYKqaR4CK3FcCKH9jnsLYv64nfX3NYvS9/sFpCtQ=
X-Gm-Gg: AZFdTZdLAhxEyZmCHV5V0tAFvGHyIpPpOSV31VsueImbWEi0shVYKx7tZr+MUdkBgck
	Of52Fw4CQsIdFPRyZJyJWMihBw56HLsc11N/DK4ppMn4D2KutVH7D2cQf4SO3gERvHT6LyT4EeI
	5IRbfARK9tiwkClA/kuXscAc8RwknrgwtiMobKKGlbANVAKTcf+P1i7zZLz5quIow2nvjBS54e/
	ffEimUS6oc7hwOEKYOdjQJxJWbJPfkGRhiZydAeY29LIOyM8RbgwuMNWouYengIvnD9AePL+Y/B
	Y5ftvWOOmQ+iSgc5n9zxg99dPj3cfACxokDnv1xzsOpjEAvH65ooqAZhKMVVwx1sOeMD/VvFGgo
	DS9rwGKgAqwDJR37JhA5CrLzjIP27cEdC/tAoaYr7U4zv+RpvWM9bxhKJAZhfGIC0Si7NQZHE/E
	5LdqnJldCbxEOFU1IrtfO+ZSF3SVaSGxL7c/qWPhni2dW6CdTUnFMtLAhVeR7Apsd0gG+o/u+HA
	v22eX9c6HX8yk5FIHwlmUuMWTBm9jvO+P8J0rQavRfKNKrbnWnRjJ4I5N8s5eaFacVW0G4vZ1am
	v6eIoeyxKOOgJEqHaiBitycWvZ+jDnxniIEMd9VZBjXM3gA7
X-Received: by 2002:a5d:6512:0:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4e04aa168e6mr4708472f8f.46.1796831279483;
        Wed, 09 Dec 2026 07:47:59 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm7393164f8f.37.2026.12.09.07.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:47:59 -0800 (PST)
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
Subject: Re: [PATCH v1 1/2] clk: starfive: Add JHB100 System-1 clock
 generator driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: Brian Masney <bmasney@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261128083554.2993-2-changhuang.liang@starfivetech.com>
References: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
 <20261128083554.2993-2-changhuang.liang@starfivetech.com>
Date: Wed, 09 Dec 2026 16:47:54 +0100
Message-Id: <179683127420.3916230.15978393969007557178.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=227; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ixoZey7I9lhKNH/60TvEaqD98dKh82vew8XOVsyvpT8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmSFdqSb7ou9zEKTs6K3HidddFmqTUda1rm1PnslhCQj
 v0f9ii+o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABNxWMnw3/9VqIaGT3Cr+Klt
 75y8DnfcFtqUdjvkQJ5gaHi4SWr/A4Z/1nUrj2Uz/S29f4NV3S5/SuOfVcaGNXLWKROWvjuyy1e
 BFQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On Sat, 28 Nov 2026 00:35:53 -0800, Changhuang Liang <changhuang.liang@starfivetech.com> wrote:
> Add support for JHB100 System-1 clock generator (SYS1CRG).

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

