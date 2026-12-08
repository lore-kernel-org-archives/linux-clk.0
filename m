Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690578;
	b=mxVCIMoumA2k6fB7GdtL4KP0KZsbE+//zycGo769goIEdUC0BfkIWtorkizFUhvPzUSi
	 RxulToraKipH8/8l53XeA5zMTcmIffjUZCQJVsJm88YcOUNykqnAeHipGznUJRaqSgskJ
	 lUZrtcU6MsaeDBc+md1FbNnfQ+viUur0W9GYZRMxfjCKHQCiTOrqTahuf2rbX48PsP8cY
	 Trm4CTxudxqxrt7fbUOOjXw0aHpCCWQRfcLcGEnGWLtPXRlkh0YoHeLHgw+ZcHN3egNMx
	 6KiohzvF98ASi0w4aw50ZTLuTTytWaFDB4ZEkhQvfA4eZ7c5lrlvwZK+/4w0smL4sBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:In-Reply-To:References:Cc:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
	b=ckvyYnQFGgp3hgQ9zq5pDnxzi8VfVRh9yZhZcydZP1oUNSOUpB5Y+CJsyw3kCp1MkLCA
	 eNkOIElH6oK6C+omFnnbxxDuNI0ycvMR/MrCyYQOjM/01SYaIa8LliLo2+EpD2o0bZZUF
	 MZFK2KhhrOKOKCb88uTH2YQ6C0629wxYFJws3yUM0LaTZXfELdBDCA9SzFkQeOasg0kMz
	 F9J7inX85DnvLY61ifCW1RoDZFQYGLX0JBHblMrGqQNrj/LSMaOAioA+P0skNkgHqpwsF
	 JIRuaLxm5DTrG+QBaz70buqOZJKX7LupLFcV77nMr44IrpudX1sbzDGSgnQqirY3VJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEbYLdx7;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC35606A330
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 00:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC35606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEbYLdx7
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so34289661fa.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 16:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690576; x=1797295376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=uEbYLdx7ZUgq3rG+uMh3FPiBrqJXQ2Vba9gNjaMR2IvfIyN1lbu3zduMMjD3ng4nfc
         Ir/OPCEJen+9jCd4GZHuOqJHtnZM0gl7TgVDkf4oRqgVBu43kblcrj6rYzf39F6Rjsz1
         EjIB2une/T+BC/eCjjjMjET8tNQ0ggYmGkulEI2wF4OmPqTVEkV70OT2w7Sa2fV/8SZH
         e1KMLpjpbLgmyzdhN8Wf6GocSdymUx9YmlaIMu15i87TkuCCq2UVWO8yrCMllbxOgfkK
         UGKZkkTB4lsW6rfGEpKnbOESO/yRYn8IWi4r7lWlp6qKRXpJiE2I//xyuuKPnOhje00H
         iRZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690576; x=1797295376;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=JjybNszzbI3UVsBoChCJSFTLmYNqZypz07smQgRBuLNoMtHycqa4sTyLjJswfi0//+
         wKmy4nIGqH22xHyZ8fkakD3XlFBy+DK0lOuX0mX6vX550xz2FvBU3ISsG13seB7Rpo/X
         ubfj/y9joNN3YNFT9uI6BJ8cEtXuSa2qSR/+GBQu7dkm7SkiV3qFjz48ozcoFbkM9p7o
         xN3gTkFddtrpJN1TbD5+Zb4tR3hrmLI9cszOkEbZcs2POBhiO/8NU1VYEJNt4AshyFK3
         wupTwTDHnAF3DBsQ7YRo9tw6a0+MmeJ+aGL4Ln+VNLoY5e7ezV38nrOQfkaeKg4lnAWj
         1PxQ==
X-Forwarded-Encrypted: i=1; AL+hErFplNOi68H48HmhRjWV5/x+A3o7KS3cmawgvjUsHZnCQo3Fc2ubhgAWp6bRjpBnXleDSnwjxixAGGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbrFFcFKiHfKJxOi+H3UgJeLbAKHudMZho18912HfPve4fAC36
	W5Ruyc3TOdVhpenGG5zYGxrW1mNEXGpAE6iaiquvB0uSYbh+a1Q9uCYQ
X-Gm-Gg: AZFdTZevDNTF1kh9ZOLHyDsprFw+MtvO7XIKXIaTONH9VkRwdhDIjhGnmBZ7GhcFKsM
	gCglj8wR7csa0GCsTBpiI0fzBsOtJLvo19kJlUOShy88jWXq0cQ4k8kUMFww/Rv10ib5wPo/Erf
	xXID9k7EgPNTlDY6dXOQhX9zQd/bh6fyokh302DUgrodVP2h+ANIiHmIQ2SD71MSTmESBm/nlUF
	G702UEV2M71wT4ZkAPSgyG+l8dANv1PXItjgsk0QIJcHUfucWDpFN/EhQjxenJ92VuONAPc+Alm
	F9hpGc4bgGq276LicTGQ8Oc/bm63ZLExwYkGMearyXAudMTK7DqeMsedk+h+NGHKDgvfjojJus3
	ss2KGYa1o9lkcwV+9edAU30iU++OjJtI6ugwdbfeGrwbPmnH8CV2qMmCruFd+GDfQBFM9sxBXDs
	ZLfITDmjg2k95UGfS2ZWRZQfNzg7Zx5cEYiMvy8xxzivAkNcUtlvGLOZm90pKJM4tKtw+vzos54
	hETs0pb6sIOYpWPmKBRqXXhTTO/KkpOM9AkuPXxCWKhjrfjiipvpHFfrTBjsTcKxilRIbCbxkA8
	z2xmZYXz/blXE73v5X2drUKsBoUiI8/Mlp6k2U3wcz4bTUIaVJAYHeA=
X-Received: by 2002:a05:6512:b14:b0:5c1:b12e:9767 with SMTP id 2adb3069b0e04-5c3861c9e10mr3137938e87.51.1796690576172;
        Mon, 07 Dec 2026 16:42:56 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a96ebd8asm198109e87.42.2026.12.07.16.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:42:55 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179668337328.43109.6911296838204536087.b4-review@b4>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Date: Tue, 08 Dec 2026 03:42:37 +0300
Message-ID:
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

The ARM platform series adds ARCH_CORTINA_ACCESS for this SoC. I will
use ARCH_CORTINA_ACCESS || COMPILE_TEST and default the early clock
provider to built-in on Cortina. That also avoids a recursive dependency
when the platform would otherwise select the clock driver.

The global syscon platform device already has a reset driver. I will
put the clock platform probe on a clock-controller child of that syscon
and keep the APB clock needed by the Cortex-A9 timer available early.
The PCIe gates can then use enable/disable operations on the MMIO
regmap. I have sorted the entries and fixed the register name and
local declaration order in the draft.

The vendor U-Boot and Linux code both use the same seven strap-selected
CPU, APB and AXI rates. Those tables do not identify their physical
parents or the input to each PCIe gate. I am checking that topology
before replacing the table with clock relationships.

Thanks,
Fil
