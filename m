Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089563;
	b=YUnnaCVOZfkRm5NBaI9N/ukp48Pt9MFsh+hqSs3+A0E8Mt4ZZnnaGGiCZMuNW957WUnZ
	 OGF8xYFOD2k+yWietodk9yeg1OPRrcnF7EdSjR89kmKP1gyLHczJEi4r0Xi1FBkS+m9Br
	 Anz1vIhfOfQLWnYlxC1jXU6IPdLy0Y7DKBBdchOyuBBIbZBKV4q8RzAFY6lahPegKJ372
	 304hbZxQQk2oyo+hobpscJbuz2giALc90AmNLamG+qz3NudBzmRKHn4tOyB7POnb2Jb/S
	 XGuS/lFQU8zRM29yNyVG7uJWOJxS3ikieVYxi8WaJ7YOpV8Y7ixIfX4IKz1swJgk4yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
	b=BX6BXigduMWSZyrFAvYSS7q+U1qvbzKbyPJ+WV1C5L79GR7jrhzkpN7OPceO5PUKM9j8
	 3ijvPDoC8TqH3zLw9V2CauxZDtXoDxeuoO2hxrBJbDw9tdW1ITQc11wP/ymnuTAqywiHx
	 6fSkN1VZW5Jxja/SUTzVMOoW6ovifUyPk6OFWNZuPEMRxLZ0hP6+B6f+iW5BEx82Wx6YN
	 Sap7qL4D51kDBNfoA1OFlUXEZOcXlPlv/PRAq5FiS2wygk9AuyqsQhUl9+/2TODnmxf8r
	 zbdMJO5ZNBhfAsQ/2xBR5599RTAfnAEHEhyPKFlsxVgv4UQ8HOretEI6SBXLkBIo8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heUK1nUy;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3167E606A327
	for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 15:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3167E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heUK1nUy
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1465522e87.3
        for <linux-clk@vger.kernel.org>; Sat, 12 Dec 2026 07:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089561; x=1797694361; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=heUK1nUy07qSKaeBc1FgyISmx0iQxWXku5lcfc8vqfVz+mhTNiDtQvoP4J29SuJgVi
         UfeZg6MY4TzGb4znr1zbBTn69WqYSGcCoppySpj4TW7cxOajS4u2eTTmHugmTJpR+Kop
         6h0QuBblZe3BxMqhdicw1kecXacLhQd13pc0oG0+1RubWDgqaDpRnog9HK8ArDiD/dMP
         w9Vkrt4Wik42bccD8PaC8SogUPof/17u/jcNJ4BlwOl3qfrYuticneZugupo0nJ7K0Aq
         LQcUOpL2kNfSlIBaFXEKWrNNXyVdu7/p1bB5E3Ew8yf4+NFSK5wJ6IJOLwxjlrOxzaVC
         KxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089561; x=1797694361;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=AYuT9caq8d3Urv0zhCmGYPOZczFfW6nBE18PJq8naz8tS2DMACIYFdJDq3d24t+qsw
         ugFYrIILnEci8+gTWN94drpAnZiZ8JzyOv/XE9Dpmh/j9e1a3YBnFk5lFGVZQzVcI/T6
         DJNawl1iIdezoEgVz9hkIzmgJooQm+TA6nq7SyQ83vvklc6PLe5aY9HaF7EXjs9MyDXi
         mpCBvfK+JiId7FwvRyfpyzAUfUtbxmfx2Eyu1xrhmK0dPoBQkoPJ+qXeZtgfZQ1zasfP
         34COmyqa740qQ04Y2BDX+6AGC7udUxzS7lHAUCLxCW9vBZOtGBA3WAxSyGBXobOVT1ly
         GSvg==
X-Forwarded-Encrypted: i=1; AL+hErG0oOFvzfD1uVvNIIEdfcxj36Lbgc//Y83931dHubQ5ML2Rphp9gta2kecf23/Kp05Eyd0ZAeMCAKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvtzWlpEdYfjEzCnMaxjpRTdpqxnLrg8YJkzkipZGMx/iepPnP
	uwjZtNgmDLjfweGBru28KlNIIWrN2BCMa/IQBsxssM1V42W6yI8BA1EP
X-Gm-Gg: AZFdTZdOQ6jgzctsn8fV4hIeK1YVIYK8izXJjezpWcs6I0i4q5r9wnflB6KaYOaDh8a
	pk7m7DzdwBnmmuB0RetCXElWH16btt4oo1Pl56LVRuXSumQ63hYhIb5sjQcqoTU+ZxZlBM1zkEI
	xoAQU79MM+m46BgmXzVPAfkO39qAKosslGCvfioVe6mb+R+aHpH4JyoJXLkrVABQuTqAGXJhATi
	FTH9zV+T4GVbBUkV2nt4yiqu6tNTcPSu31NwlOJFP1g/aUSukyI0ptRovZBfhzgg6H8JWrA1let
	PIZQkAUV1OAppJsusNeW0ZNGS7oPa8ecL/MQyOV2cJjsC3v8lK+N5IxEMO98d8GmAHsclsV8j4s
	j/qoc5X8tb7CJtvCatfplyTCG71zeYRuWifesLadvoVS1K0l6yMk9QYMZpktnEYiDBD1e99f+qC
	PRjf5+FOn7g1fBnHlWT7wDmwX5SGSM77g8ozMi4++SW6YPGhpXyvG+p9InQUAYCFGXvIlQzIedW
	laQue95achTMeZVzfUTltb+OESZbXKhl5SDbgMyIg46pnTykz9RTWnoOAZdWNFMb4b0tXXKsVwn
	FRj2HL73o9Ldsd0HbIg1Wedeirbzr2DGwgwW3Q0bcqjUPjN6Ntz00pSSx98LVQ1eYHFEak9Hajh
	6
X-Received: by 2002:a05:6512:2c90:b0:5c3:9d02:116d with SMTP id 2adb3069b0e04-5c518484922mr318391e87.3.1797089561125;
        Sat, 12 Dec 2026 07:32:41 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a5bfsm152131e87.18.2026.12.12.07.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:32:40 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To:
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
Date: Sat, 12 Dec 2026 18:32:09 +0300
Message-ID: <179708952929.5.17479795124274054889.cs7542-pcie-enable@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

I tried your divider model on Almond+. Registering CPU and APB early
and AXI at subsys_initcall time worked with the A9 timer. I'll keep
the PCIe enables out of the initial clock series.

For a follow-up, I measured serialized reads of the local root port
ID (DBI) and wrapper status (APP) on all three ports. These are A9
cycles per additional read including the interconnect and a DSB.
The AXI ratios come from the firmware tables.

  CPU MHz   CPU/APB   CPU/AXI     DBI     APP
      400         4         3    80.7   144.1
      600         6         4    98.6   186.9
      700         7         5   116.6   226.0
      750         5         5   117.0   226.7

The register path tracks AXI, but the enables also affect the link.
In a RAM kernel at 750 MHz, with both Wi-Fi drivers unloaded and bus
mastering disabled on both endpoints, I cleared GLOBAL_CONFIG bit 10
or 12 for 180 us and restored it before reading any PCIe registers.
I left PCIe2 (USB) enabled throughout.

Over each 192 us observation window the selected port counted only
2 incoming SKP ordered sets, versus 37 on the other Wi-Fi port. The
selected ports counted 19 and 20 TS1s respectively, versus zero on
the other port. On PCIe0 I caught Recovery.RcvrLock with rdlh_link_up
still set. I stopped the test there. The subsequent reboot stalled
and I had to power-cycle the board.

I can't tell whether each enable gates several clocks or the AXI
latency comes from the interconnect alone. Is there a way you would
recommend representing this control in CCF without claiming an
unverified parent or rate?

Thanks,
Fil
