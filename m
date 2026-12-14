Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234417;
	b=RBchDTeWmdJp4/YcTeJxN6IK4SL4XK9jJg3F30n5ykFKcVGTsZqJA+qnSqVZi6gODmyI
	 0lE3OpEBIoPdCUMOD6lZDbZjzr3t8rueMfMXlBEXUU+Pn3XCyiS3NmJiaQ5xr8VOMZ+UP
	 PANkY8KvyJ7U2Z/HePu7g/EPomXxb6MXHPrV3XPInO9NPJEIZhFS5PWzQ4SjgED1Im7wU
	 Wng+vHyGM2r1lKPAU9wEx3n/8bSWpzbReb1YtGKrmKtvD3z56he6LdWyGC/G49chAUgQj
	 U5XKTk+cqJG3EcKjWyfuu2sxUdkAeaAV0vEkZAS09SdolxxVhqciaGjeCWyDD5RqJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
	b=J9iw6hlXQRdNluio5FU7T18JmlmCuRTut+t3sX1f2xs528qjip7WRpLtYZmKAAhUEwns
	 nDj3QEjczTTQagxmYDwH7dqK7tKvtcwyCwAu7vsHG0FYlZfvQzRsz3laETy6vt/DIZsgN
	 pFdfjAyYv+KCE+DeTAZ+Vnwhq9bS9Ev3b62ibw715TdUsVxqI8lxXrDeL4rjprUPWKFcZ
	 xBKTynhvMttoR0XHtzP5nLU/IpSMECSZ1RxYDpkRuIAVPaHSfRhRpc35zBYpP4UDls1o/
	 BwZRfW7JlxClbnUlR4a6EHQDCMUep2QCV/DVCqiOd8uiwQQcG7dyjl/P2qmAKXO91EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeBX52cD;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D28606A327
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 07:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D28606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeBX52cD
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1604204f8f.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 23:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234416; x=1797839216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
        b=ZeBX52cD19WyoovBO1/TZdkGgtdSfhH+Hmp62JvMatQbxVap5RHsmD9a+uB7pvtBIi
         UB4ajFKxh4I1FY472R32Tkg46olqMxBYwFilT4JekydHBtZsaVsSJks190MrR28Nk3xO
         n6EIdQy/MPNAuD6dOAYxH1kLr4m+sKJmpilocKnxlZ19lnrd0gtjuyNENY4LyqNQc/1L
         yFtYD9NEGRwWhE/E5tka0kvXsirBCPZ/O+PFixfLCtLl7n41xQO2ysgwL8K7g87vruz9
         jjfgCpo+JM7tgJl2tvg+p96w2wxOteW4tNu4zAfcJeYNGLLMi6PVRcai7hnyO73Ciis+
         /IlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234416; x=1797839216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YWNMSIisU6VqHQXYGeH+peVHcsTinhl2ze8QDKIRWw=;
        b=TY4MynyzpAkIcJYJeI6ww6fhBoo1mIMM54LRPC0/DsIBffmxkjbfH1sMFQ2RfLjZKy
         z2YI5E3CDJ6t4uHTfL4HkGLwbEEi72sB18ql/Y8HC4P3QrcwcjQMusZCKNygYLFpP1dr
         kKAQTk4gFdqo+wu1rCyGwhRVaymfQYwTrhAvWfZo6Spi3bu4+jiwQ2IbuXIf/BN3zX/2
         CyI37BgU+lL6NEgzkzDuAq91ZdAWjCN38Bq50ssV4rtvXmQehFgI4FvY6lDxbJJ0VEKn
         qX5PclQ5bIrgeSvPNlPWgww0jvCZXwJzPDM2tGca37iOpcPyzTMrORu1fmLtiji/jYSd
         0rTA==
X-Forwarded-Encrypted: i=1; AL+hErG8SQaIIAZc/XbCsMsRGvf+Zn6ECynImJWUhXT/fsfv6wBW042u94FMx8znxooFremGu+axrQI2/jE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNj78pYlLewfe57505K11L453dx0pusC/5ntVyuuwsSEyYxvZn
	k5+lXXE4CRpthxHqiaBmVaOMiKVtAyWsR90pBgzrfIkZQ614V+6hPgvt
X-Gm-Gg: AZFdTZcdzjAdZILHBsRn4EFXQ+BQ3pXX0+xZL3coZEl4p+Lh+mBS1bMrins7BIbTw7A
	rcR2634GMzj120StR9bxviH7H8qGt/AUD/FZq0N2jJ4JNagB26pxozRCNrPRaCNl2yvLzDO7ABf
	qTQaiAfTDWfk+ME5Whx4SF3Al1INUODrgehJl1mO0PIV7XOrk6X8KGJCW+bxmC41uzQq5YPPHm3
	bQUss+C4LU+zUHWStmxyGPgeyEH0T84kFmCe7MSnMdQhh/Wxvkb1PIKwmSQi0oPOjQRf8C6AnNk
	5D0e1lZwkAHSpM6l/cg6A4rCpM5YjDzcRcoVDH9Ij/BPT58+n99oTRCyRHw+w2Af8paKJdFcmyM
	RTIaEeOyti2vQQnMPISeVQoOODuZJlURdbTEUuHBC2Wy9jwr6Xs7coGu0aDuOzw9fzbO720xasT
	YXof8sqqKDprcsUbTLkvIBu7N/ptu6J/NQn6rerKK2lHddMDAIKU1R3YwfQRZbecqCuD09KbxxQ
	DuD5EQYNooaCjwXeIe6lD51l3TpPNKSIfAEpi66emy8lpHkYd4h2+ka+j2+YdIUGT1eVhItAxzf
	TRsTl1rSclz4oWACukZTQDSaW6fHdh97jor5Lo56PMtZSMll/jJ8lqlEPSQAsMu5kLeJCmexs5a
	R0gd06fEPT/QsHjMdW5/aj4KLmA71KmysQMD1bcC61VDu5skLMVTOc0s0QmVAKkwGokBItrXSg7
	3Z2VWMORIk7ZLCG4CG
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e4b56192c9mr9157256f8f.17.1797234415594;
        Sun, 13 Dec 2026 23:46:55 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm8417955f8f.27.2026.12.13.23.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:46:55 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Mon, 14 Dec 2026 07:46:54 +0000
Message-ID: <20261214074654.1277033-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261014072109.1759502-5-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com>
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

Hi Stefan,

I tested the LSP0 timer2 resets on the H3600 with the v7.4-rc1
console-only RAM image. Timer2 is not used, and its control and load
registers read 0 and 0xffffffff. I wrote 0x22 and 0x12345678 into them
as markers, so a reset would show.

Clearing bit 3 at LSP0 offset 0x0c reset the register side: control
went back to 0 and load to 0xffffffff. Then I started the timer and
cleared bit 4. Control, load and enable kept their values, but the
counter went to 0xffffffff and stayed there until bit 4 was set again.

For comparison, clearing the timer work-clock gate, bit 1, froze the
current count and resumed from that count when re-enabled. It did not
reset it to 0xffffffff. So bits 3 and 4 look like two resets, one for
the registers and one for the counter, and not like two more clock
gates. All changed words were restored after the experiment.

I am still looking at the other unnamed LSP bits and will not give them
names until I know what they do. Once I know which reset bits belong to
which device, the lsp0crpm and lsp1crpm bindings get #reset-cells and
the reset IDs.

Best regards,
Navid
