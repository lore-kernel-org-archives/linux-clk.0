Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101750;
	b=erxWCyKRhxoYB2ZgGUdHKahr/gZ9UbRJNgAr4LRNv2OP0EGQZJEztYQPaOgSG0bfvBPS
	 O1nkS6YxOCb1ya49D9a/+SFsuDhrMGBJMVkwfcsPdlRo+jQF2snSIQAoEfbthz5vdwlZ3
	 FGRqwfFXIQchsT9G8nft9aaRO0Bf+0dOr6t7liKMKEiHK5//cPu5e8Ftr1juKZS/J0wUG
	 KmAQ5NX3dUKJYcOPl/Gb04We0QT3afTlhF9av+O2T+9X6FF+kfw4bEP1IRXSoizBjaOnQ
	 dq54+nR8ELBBs9fjGgZc8dDNjWfP1vStgB7DR0ujGxCe8L43pBUnbYLGyX149cg9SDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
	b=HURGD2+RSNMaK8UKPU6CS/eew92+2gVeRjSW83tPnFjLYxDl9Ew4MgyumWLxoQAadV2y
	 Rd9XHT6WstB6JvfPuTEBgFWYRflNKRW20e4iSS70Rpimkyr63hte9jI9IOo9a/h+LKprP
	 sYeEt6wHDR5l5iQ+h3m7ZA22gYRBqvWIkMgkRRE9gisIs3mgkpMrJrTTdrPbLzMVDKVfr
	 upZCcErMRRx52/7QYqJkkT9bBsCVq97eWC2a72JiQ/YZ766bKqbAxMGoQxiazoWYvpaH6
	 Cn2j1fjGc/oXpZiByt9v0nXh8W9kMWH+sneDtLi/XZea15jn4QlS74hQc/xDgGCCk/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jv+UFYTz;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860F4606A31A
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jv+UFYTz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2176297f8f.2
        for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101749; x=1798706549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
        b=jv+UFYTzq40ZoLgTPLszJSVTwZPuCswq46tSMqvd180xixi7J5cFdOLYAmZsMYZKaJ
         /EFIVa2fCQkh2pZx3KfiSyeLJry73TlFy0cSz8KeCnCk3UvKF+/OWGGszLaaFbgihXyd
         Sm4/JFB87Ix1h8qz0sCmgPVZaWnf2QCMP4709Hzw+Oq00CRRACzVnllvBpnqt81lkhCG
         5j5GFbrc8q5v6lDP3B3SekDqKPb5kVq8GCxun2Lr1gyFX1Y9CSUghOaZ6W0eFLhqGcz7
         H1JZ+Ie8h1pkqz8KzNOwYWdBRHlFbOQgN9mVovyPN1Jb6QVVvwUXJIVmVGXwuiCxY03Q
         mbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101749; x=1798706549;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkNCjgWBYXBcukK0ZZAo/eYiEfoqz/w9EZ6BgaZF4P4=;
        b=F4yScoUm1msEt340TJnBKz+AG83dwB6jHaxr5PciSt5jpjME/c4QtRBea+ROAA7kyQ
         r3HvrTuXptNyCQwDjeD0vIvj75XJj5mx/K2B80BB6lX1EyDWJ7PR/i8cZUtI3yA313gn
         zES6kMnU99BQfngjs1e4e043d7aeS8GAXG4RIYrp1Lgju7eq/ijbYM1hwA7Ov6mClTgF
         M9dHtwuQQ7I04thIM5rGOo3HaFpCa6bJONS58j85NCDYIY9TchGHkOeMTxLokRBeoYWv
         r6RLI1jP7c7KcnterCZfpIQZ6++nch19ZIddRFPdYW1xaR8MHtD7P/7CBsLhXKWQh6N2
         R51A==
X-Forwarded-Encrypted: i=1; AL+hErHV2ntT2djQdiHjpaANOuG3N7FWnHqI6djwoqv0NyJAmOPeSAtFbQIT0YC1xP+XwpHth50gugQHb4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw1hCA1wsrdslS8IWkXFTpuENRHbgqNtsfAWtnMje0veJS5aBD
	7/aDNhVKWqoNcRFFftvV2Nn53h4uns5q9fuKA0cI5+hG5H+6ePOsJQej
X-Gm-Gg: AZFdTZcajrfq2Rj/UB+jqZtDaTUj130taGGDWdM6218hL573Fgezfj6PaDx2sh1TId2
	Rhsz2RRsiUzAsAANMg26IYOTfM75enl3zWqV4V77b6AJbDSTsPr2ZZrCGs4/tEX4ehwTyRPwKc/
	xA3LRjyOsr+ZqwDaNRnu8qwOzljTgz8tQkOl43G4gL5/2a8/TCKzdYPpbvdPjQnYq2My4t5jG3M
	8i9LvBrmqXD11X5k24WjebVTfjZHCwaMDZqKd9Xjy4N2H88DHkJq2dA/r17VZssVQBISp24SiO6
	OU6IwLKNfyyF77K6Se6H81HKvhnKO7lCqUvu4/KUxL+VOdkABb2ec35O2AYNvhJ23YPGnEpV65G
	j01P6rVrxNiFd7KhnXsuSg8hR8a39nMp0MHkI/5WO60e5JFdxnR64Jd5QuYilLO1PBH43yVbx0X
	okbUQt6ppejf9R2G0GspjwEwMQ8gHQl1WYrrzfwl2WQIEPORx458vqp65DvajACYveZXV2akhiE
	BLaEFbyORudTpTx5KCMWS3SPkR5Ylm2PnxraTmuNshdLlxhzAGcOzFy2p+ySR0OSsm1B065p8Ce
	O3Gozu8xFpXXuwZYlwIYoJuiDu7mnz9gtMjd+RG7y8SDy+7GcFkEkjUSHSQldWLcO+Na0NLEViU
	gQ2nnAdVlGBuxO1CY4MI=
X-Received: by 2002:a05:6000:4559:b0:4f1:4919:da4b with SMTP id ffacd0b85a97d-4f14919dc86mr4861003f8f.16.1798101749039;
        Thu, 24 Dec 2026 00:42:29 -0800 (PST)
Received: from arthur-elite (248.239.19.93.rev.sfr.net. [93.19.239.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm34457592f8f.30.2026.12.24.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:42:28 -0800 (PST)
From: =?UTF-8?q?Arthur=20Woimb=C3=A9e?= <arthur.woimbee@gmail.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm8350: Add camera clock controller
Date: Thu, 24 Dec 2026 09:41:28 +0100
Message-ID: <20261224084128.205-1-arthur.woimbee@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261107173621.3538964-5-vz@kernel.org>
References: <20261107173621.3538964-5-vz@kernel.org>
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

On Sat, Nov 07, 2026 at 07:36:21PM +0200, Vladimir Zapolskiy wrote:
> Add the camera clock controller device tree node to SM8350 SoC dtsi.

Tested on a Xiaomi Mi 11i on top of next-20261215, capturing from an
IMX355 sensor through CCI, CSIPHY and CAMSS.

Tested-by: Arthur Woimbée <arthur.woimbee@gmail.com> # Xiaomi Mi 11i
