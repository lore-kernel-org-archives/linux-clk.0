Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358216;
	b=JJTPioGnhvbRQ/zUw7Kv2uZBcDOkQPGEV8/6cNRM/ZylBxypozL5WOVfbtm3otDsBLxU
	 dr7j4N750HbFlJuAVRum6gwEbrRSnTCoKOsLjt98OoQ/XMheL4o3FOsgK6aqw2lda3rFU
	 5OoQrz7lX0rYsLH/ikNp+G0zUe5zpTBZz1Lsroi7dTBhj7B3yfYScHXXiX9g0Kn3/sytJ
	 bOFP1yaP/fLHDhuDxfNO+hqxdJ1wV7ZEfVeJVsMiIS25UoQi20EGIHtSUY06ANcxuUf+9
	 9fyomn6KUMND29fRC82zbYCdDhf808jnCgtRViIrfPmRFVrBYFODf/eqNCOmGLTe+MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
	b=fPasUxHYgWdde5nju0z8r+r7lUeWnsO1MOpp05ZH21dZRH0d4RJ+LiCdHGKt2SOz/nxw
	 uDws0FgCaappu4yCOMki8P5uwFehopvpsVgzrAaQQmG2Oam9xKfgu1OTwkVr0lIS/J/aP
	 cAYtpcUFfAS/BcCZvGldH6ZeU7jDYX6AUHmRsV096CW1tdwnBhUAoRDJ6B5UfGTVrOqjx
	 cGYuAYo1aAyzvB/MoWUeNtPIQM8x4dW9Jru7y2X4dM/Pu9QR60jHzrSvao8+Awq5ENBgb
	 SyEQ5/QqnJSSeN/Uht3XiktI7oI7YjgQAPkGyEC/f9DM8B+ToQT7hzG0f2caWjOTsAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1ab3X7k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39602606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39602606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1ab3X7k
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d59aa5d2so7317956d6.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358215; cv=none;
        d=google.com; s=arc-20260327;
        b=Ed76JqO26ezgpaA0mlx+ARrYoEbgmvQJO83tE1F5un16kMhw00pf/vSuSc1nRyHSRQ
         98CNp9N9RfyPWhlqLjjv3+yF0i599pefmdD6K6j3ZoHuWt0dceBeLxPLNVt2H2csDtmV
         rDnTp2JcUBkDlP38lEi5eJ7Xky37VGDnkNumwRIp5XAZXKjXG2qLUaGM9/ExggHs52S9
         FZoW3PAkAyN/EVIVcOHNPchCrwpnOrlA00quLtzfmPnUWk4If+/f4G7PR5A6hHz7xvZu
         y0iEErTnsWZQecrSf/M/iD/jKfPevDfeanP9ApSgct8Ct3V4dQzDzgeFx9jQm9QVPzep
         ltfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        fh=mX9Qptos54ldEI6jD3bDG8VXD2VN7S5lX2gsjtmXFXM=;
        b=MAgdQMhok4WueryNL814L3izeExi2xPk9cp3Yjylh9BGwyWIVPkzqS6aRGx8CrbAr0
         ZuV0fSxBX8YbvQgVvqCa9XwKlrDcV1N9QiUFygCmD0j6hm3UM7eEwk2xsdJT6FEMINj4
         6dg+MaO8GtjKdCQaj6B3ejnA+/NsSBDl38akGqk2A+pnVA9h7bV3b75C+qAVLFI/wqMx
         ueAi0tRZTWoORHu9bQg3A5XQgIDu/kl+H0oqQqsTTfA995Scj9YyEO1wO3qGA2yS5YBZ
         1F1KKGDg5CI8BC2iedNM/GBBqPaqQisSKhShlqNOx9KQjOFEEwqf5q3XS5q39cM1eiOQ
         Bj/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358215; x=1797963015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=T1ab3X7kRj43r2mztPhWRAzI8Mex8n90cecFrWJk7E80xmx/d2LOySzlSMeyN4K8S6
         RxrU9Z1bUZFgvyHij5iq3keuHWl74EoDfyPK2zzf8ZnUjrDU92T+t4K01bbsfp9+4tE0
         P5PbPERvR5G/z9boP3ErhARa+O2eT1nBfj/5h7YCiaDNIqUOM5ayxGo/cProwuE3jLqA
         QvY8P1cmpV75dinYmwApjSOzONiAwBZi4RQUajhk7LysnKCjMMWoVA+M7ku8S5UIigmy
         PXxloXMjf8i8U0c50B8EZAyLHfU5zm9wvp4QIpVR3wbEu+vt23KOjFX4wJEzmpMajBj1
         qKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358215; x=1797963015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=Xx5av01a4EkliVxu6K+t/Y1/TXBtlppgS1M4w2Ky4by+VLeXa3dPI+OssN8b1fYKae
         txVu7/3Z6sbBIopnlgxP7HyCY7STZE/guJOyqBsxIOTTJWjfvph4dNKmy7w+FcTNtf2n
         mwE047cPXA8BjTvgNs4S/FbGNi0Kbkhtub/qlUW5mNWaaOCP30eYQdPg7KtvmYkpUq+w
         CCT5+OraHR8dL2bGTxc87PlSOGPbe8OV1Vx7ht9TkBtK6rxxySQB+aYtgBknbj8Ih+Y8
         xEvtti4HnYp+CDNlYWpO33pc4ttOEA+AfHo/KQh+OuWIPshSsUSrlRUf6jlmKz3CvPgt
         agBg==
X-Forwarded-Encrypted: i=1; AL+hErEtaolz/Mk+8OSsWv/lV0Ot0YS9Kr35uSNjMVG01zbVqs8lpjqnjS/vlVindP/TUQFq2SaxwB6a180=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiY5/LnxlBnSAoX0VKa1O1Ht5Qs7b8vKy+lv4tSqQ/otJh8n9d
	lDE0Yt3PDp7KJhrZeEz5b5wjFPbGEf+Q4To03UqOpcwKidr94Lrd/C3D/Ns55s0JJCXZM8KwIGM
	Aco2S89IJXaMlAI55HO17AwiSxfTjx3g=
X-Gm-Gg: AZFdTZeAWeu/uo/6YGuLf6SAMMBL2WPUJ2o2XixurDeFwredLZeSTi3opL69lWkdL9k
	ZFtM9ipaaX/WeKgOCTbSXzifQT4Lf8yJoNOvtLQ4qBeso019SQDDJEu4bnOeF9oZ+3vTzV+qI+n
	Tx8XejHAbikDcQIjnls3T2VQWhlyd3CuT6ciEUJ63iK0Jw9xSFCXIxqeZ6HPs8seO7cGg7x6G0z
	C7J5+PZcer0fqBv76z1pEEuHeWAnajqv55V5JL43p5agO459tWM68UYelqx8nFvjFjT5eTTcMMX
	6dZygN+RteFweDKdpOXi71/QEGH4fCBzIpGoW2c42dCy4KT1F0rjL7S9ZObsNIk8F+8FBcjCSzS
	lRXFqS+AmVubTCDsqxqrxIEZoQVLNwMY52YZ+uwB8aOGKiZA7N2J+CdE=
X-Received: by 2002:a05:620a:4505:b0:943:e946:8c6d with SMTP id
 af79cd13be357-94b00314657mr2031829385a.72.1797358215157; Tue, 15 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129014745.3375923-15-akkun11.open@gmail.com> <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
In-Reply-To: <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 03:10:05 +0900
X-Gm-Features: Aa3M54phskGHR5hJ_avnYX5sRs-bHJn9FGUUcVOW9WtTwIlpHwXb2bECodjWnyI
Message-ID: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: angelogioacchino.delregno@collabora.com, bmasney+clk@redhat.com, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, jbrunet+clk@baylibre.com, 
	krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com, 
	miles.chen@mediatek.com, robh@kernel.org, sboyd@kernel.org, 
	wenst@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:56=E2=80=AFAM Ryan Brue <ryanbrue.dev@gmail.com> w=
rote:
>
> On Sun, Nov 29, 2026 at 10:47:26AM +0900, Akari Tsuyukusa wrote:
>  > Migrating the MT8173 infracfg clock driver to the common probe/remove
>  > helpers stopped using CLK_*_NR for onecell data allocation, causing
>  > a out-of-bounds registration due to an missing dummy slot for ID 0.
>
> Tested on MT8173 (Amazon Fire HD 10 2017): v7.4-rc5 with board patches
> and the mtk-clk-for-v7.5 tag merged in, KASAN on, two boots each way.

> Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez

Thank you very much!
I've added your Tested-by tag to my tree for v2.

Best regards,
Akari
