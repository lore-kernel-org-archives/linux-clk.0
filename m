Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797176853;
	b=bU4KWCC7Rtj26ic3+z2p1jbHGSvsEPI8/fef3Om3t29Z9MPaExn+0JAAGaGUECI5oswf
	 24bUdAqxjHE3DnB+5/+tziXnpKyq2s0D2G8Qdou39sGd+qFPa6V/B86BDq75rv5vW03qj
	 lL9472DKEef+i7EhzLzIiHHH3q6rmDNaLFpR/SsB6UqE0DPWrpMRN47yltkKBzy4KZfgk
	 fm2NkKZvoNGevTXXczJdAazzivJdOP9qz428vrVtgxWziPCTsv9EU98pXjSxHqrmD+i2s
	 Kwk8xDD3ON69mpeuDwh2AX5Sv0S/4cJ1bTsdwhP6X67cFSWwIS/g51i0M2hRyCpJzDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
	b=YJu0brJdq7qiTc4hQuwIOSCTP1N4WcReSCv8EBgeXGMAzqf9xb42Vvs8wmnEexIOdyu7
	 E8ZMzDO/1Kxry5aOeR9G5Q6QJagwxzhR6Ht8FL/x7xGbxqVlZRN0+zEkwiQiQ+OY7CT+Q
	 X4l0e1sGwZCdK1vI2rtEah80zP3gVgEkxKvmqQpe/76zqaVEL4KHGoT07l1TfUORsUvnC
	 nkfT8tEEZILvjpJRhC1OUYx9Mm2Rcx89c/iKQMXyHLjXt1L15x7KxFoo4avuN9NTYp+VY
	 Md5VeIL6Mf0Qon2p82xy8hWkRdTyZvtgw85WwNZ498LihOU2b+ieBvzKv2yquIlZQkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu5t3E8C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE30606A31D
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 15:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu5t3E8C
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b76a7ecf59so13222307b3.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 07:47:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797176852; cv=none;
        d=google.com; s=arc-20260327;
        b=b800BM4ZS4Ex+oGKAV3T5BWc7BIT67QVq4ShEn0cWy4uVX9ZAGpZXkNtfrUa4lyjOz
         ufZhL30EKIYQW12992NjlAZb6wyuaaHUPsd3fDUU8tAZ60hgabikBpfJcrEwOeGkSxjo
         j8lAfqP8mOKiEfg5Mv/jZx5komYMeTdcmSwFRAv9bjrogcNu5qnZeBv5XPd7r3W7w5IG
         zGycIaET4FU99n1rQ3jslZJ1FhlnfQu2TcETqgiWHYDQ34aP+Br05d9YXUOjuhTqMqdm
         O6YkSfLI5eQHDGv+q1hbrXu+tEQrxozWP9HHmsQDQ7PTGrbeHheT4gQU2m0uI0o7cTsE
         UUog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        fh=j/lRWFH7rZrXQSh1iw8RQiOuX0ltZlpX89nmqtL+q+g=;
        b=E7O8ONa6HofRMhbWBNM1N2yO5eSYaze4EHtkxDsPcYJoq/rPDBWtv8kDqRaF3Y2ykk
         3T2dAHQliQBDO0ffIB4HQyvnpr4n3ik+RxCohMQT2dsZZA0WjP1O1QmIa6obqjAxL6tX
         aOvj7gDmGZUB7UpwpnEvnNUOKVKqeH2mSySXPbsOBE3R4wPbeggAZXId7KDHQ7wprLZ6
         ymzDk9v1GMCIg8UKcfcrmyi2eOb1VSmHm3uLVNdX4aRKpKWq9w18s4GDvcJ4uDPd0ZFl
         Gv3KTNIm4YWjpDw2SkX7kVq9AYBmXlfHGAzEr9AjOtqGeq3TyL5sPEujMe6CCHdp4VkD
         GpFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176852; x=1797781652; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        b=lu5t3E8CJwUDXGiqB8MCCauFvV47EiF/KrQupjutG5k/Nd697MEIjt5n6Jkl2vbQO0
         P2dschBEwOMn58QVOrDLp7tyO3sPReadrOVkTTmsCyNnKFFWNvSkXmuepbGXIWlzoXui
         a0R31ycZfKrDiBrE6xBYqZF18iB+jul+Z/CmVxGCZkKI+/b1kSZoRy24C69YltBwwfMg
         b72AqeniPXgf12bLDTDSVBfJ+dI6UhdciBCMLLfVp42k4lG2biJz+QU7Bd951pbh2uDA
         TQvJE/FPsBvKIUv3BLspsQBTG/x+59aaJtxYsxDwAuHrYkDuthAmru4zls1aUGnWjtWC
         K77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176852; x=1797781652;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IDS9cj1a0c1jEUF5CTW+gNd2zPEP0sLETvuw8f4Yw64=;
        b=ESuEFPukq//2JoqpWYUOLoe0O391sE5NF76NrwYTTlyGDjCKltn78F7+EOL+QoyL6p
         ViU45b8P7VqUmR8wfXKsZ0WO/ZKQwI2Sf+Kc28nhrqJcYzrzkuRfIiawWCLyP+ldgecF
         +iY8DFvhxcdXOHnKedfEe48A9psxcaSAyJspsxNn1SiZBomn78J0M6dnZO0nqf6Gi79t
         1FotHJTntBzMT0DtRtafCGFNGrmFjqGz5QxmZ8iy/4PHP/h5EchD2jvgZV7m0ZyDjUFm
         EUVkRtau7ato0Wi9JcWwRV9vKZz/Wo4oKTywn2U4UbPlKIQQ5zCkDzRMifFwtMBdlXzK
         4tdA==
X-Gm-Message-State: AB4q+uEtdoCqEs4eLjy4YCkx5bQDO+oL8T1Tmdha2KkGzaqXqU8xOUv/
	eSk/XetoxBHgdaBtN/rk8kKOEfKVIem5VmuyobtcIh6mTO6oSNE0zQaRQDIhG1+U+vZXMseyd6j
	+jSHP+Z8SFT4TF0HsTlU1na9XRihqLkI=
X-Gm-Gg: AZFdTZdKOLdFKuD27I3LGQn5AB0QpRLzwq8z0yNGWWK6Q3n/wxRDhKvAaARf2ju/4vY
	ZjpgMpA4nzuTI+TgEz1IwfFbbKbLt3i2Jv23MXI+gw0UJSQTDFElLhgDJSTMcbgCRLvQOtLmHCq
	hI1ic6vbk9eM+TqgZU8ykDsvmI843wEeoCBheiP9pwYQ+zFjhLbdXUmxBTUM/GRs1Lo1ZDLZqdA
	I7GGKlp7mCLF5AEOALXeuPoJZP1NWWm+uHfJWlfU6NAKMxv4UrtHCNQa/3ABJhNf7tIFHo+0ze1
	Yo1HoWpQHe/OlOe659Qp5vAODTOzVWRdp+Sb9qVI973y2Q74rZ6FnIURENaQC17RCf8udpKlOki
	7JdYyNVa/59VcwsQ9T3Wi8JOd90rTMd6NEZ95++G+Ke3mw8C/PrytlubT5sF1AHoWHMchuPT6gn
	gnUKjBQKRFTaSk/RvPR79PiF5C2dna+m+50tBfDU8oV2Or0N3SmvgYR1DXQzzgx+q2zSrEhjZyK
	VhCBIe5olTiNHPc1TU0bhEq/d7C518CjusGOjPCPNUsbxEX6oc9J6R12y1hl/NBOi0=
X-Received: by 2002:a05:690c:a616:b0:8b4:ce75:d141 with SMTP id
 00721157ae682-8b7776a56acmr5805107b3.57.1797176851429; Sun, 13 Dec 2026
 07:47:31 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213154414.98684-1-sidchintamaneni@gmail.com>
In-Reply-To: <20261213154414.98684-1-sidchintamaneni@gmail.com>
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Date: Sun, 13 Dec 2026 07:47:19 -0800
X-Gm-Features: Aa3M54rDafMFFbcFvv4kxGr6t5qBqIPDx9m87-a6M24IfkLnj-SciTgJVHt2gTk
Message-ID: <CAE5sdEgx5H90ZLm_KZANrvbRLnaYACrzshuCqiH5aZjwVLUd=A@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: tegra114: fix PLL_A initialization for audio
To: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

sry for the duplicate fixes tag. I can respin the patches after the
review. Thanks!

On Sun, 13 Dec 2026 at 07:44, Siddharth Chintamaneni
<sidchintamaneni@gmail.com> wrote:
>
> This series fixes two issues preventing PLL_A from locking during
> Tegra114 clock initialization on systems where firmware does not
> pre-configure the audio clock tree (such as the Microsoft Surface 2).
>
> Patch 1 adds the missing 564.48 MHz and 552.96 MHz entries (with 9.6 MHz
> reference input) to Tegra114's pll_a_freq_table so clk_set_rate() can
> satisfy the 564480000 Hz target already requested by init_table.
>
> Patch 2 programs and enables pll_p_out1 at 9.6 MHz in init_table before
> configuring PLL_A so PLL_A does not depend on bootloader state for its
> reference clock.
>
> Both patches were tested together on a Microsoft Surface 2 (Tegra114),
> where PLL_A now locks at 564.48 MHz and the WM8962 sound card probes.
>
> Siddharth Chintamaneni (2):
>   clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
>   clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A
>
>  drivers/clk/tegra/clk-tegra114.c | 3 +++
>  1 file changed, 3 insertions(+)
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.50.1 (Apple Git-155)
