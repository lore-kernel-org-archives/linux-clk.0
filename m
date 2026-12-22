Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975065;
	b=ZJ4O4x6vQDb/0ZMdkzccjumfDiC4wSY369zFw+dDMJtuIQi+Ef02myOhuJP8+N7u5mlS
	 251JkzmtVx6UipWS1dOWmELKk5n++gaMahLtCbRPLTPFa1s+xag2RSN1/Mle1iOAnjMIR
	 gEikuF+KAjVfRil+vpJrKzCqaCtWCQ4R4uSXofmR+eqf2t9Z8ZobUJzVUPCiZsBCjU6br
	 UROKCUnqiiNHx3IGEoh3RjJXQIhEcjn31+vYHGOqkAdOBO5RcDnPRWp4NkACXoEsCqjhc
	 SbOJ1Wpf9QImLQTfLzpKnjd6psw0IlrWdt4LzQCBUjohZfTR5kfKSjZvZudYOa3Tj4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
	b=OXgHosvqA+n/WICCDTSq6lPVWk74ynQRAYBEcVBwlrl5wsHiVMBythBCSMqpqETkCssr
	 9Ux63RdeLSyKFOML+BubYgryJTmNUOKX7ELik/r1pp11bKpCAbKBty23rRJifGVFEHSCJ
	 AEMwa9OOe4s1oyWR7TE8jRVKWv67/ZeFQbEaMNJ2y3ZXQXd88ZQIHwnhicCsJOGuzZXAl
	 Sl1O92J6qQVRKlbEDoa9YLhMmQywQBGszOtldMTrGSxeRT53jo5yOZSk3nyYEw7B9HNb4
	 fDxHUgj8EgnWOc7GMcM2IIZEMsYxdtRCgpfXeMUeqrivKrI9i1AA8EPt8ybqw213YpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ebaz7q76;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF12606A334
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF12606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ebaz7q76
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so806550f8f.1
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 13:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797975063; x=1798579863; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
        b=Ebaz7q76sx6o61p4QfLXbsovECvWkcwi/x/mA3eh83Mf8vhXJFoar0g3hewXifMB5M
         /PupeZ0dvkPgB2xR7bkkmCI8S2WdSHSAk98Z/mIKTdNngOjzdeYns6OE0tc9KAEqi+6B
         r1hUcK3Oq1kNvfz4tSjTsDem1fKDKwHf2FVw4ombe5TtjI722BO3WjH3bfyDKoncBLkL
         Na7+dRB6+P5Pnw7Pffmi+tFMwRP+KOPmIdgq2yU5o73eg3JdZ3fsNi8GaucPEprIBRzu
         1HlAP4ByCdCAcgcCG4FWxZcBdNkKgR+KxKFq95+xn34jNmtmBqAM4QKjC+EyxYHcwLzi
         z1KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975063; x=1798579863;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
        b=sGUAcGqVa7nmiAQPszc/b29DKyxShN0EvHVsz/TcdqGKw1jFCUp8GdhOZinICbIEa4
         3i7CdlIZqtMmnrXEk9u1vJHxPNINHMNrtPXVrr/9cytXn03VmveN56f84NyYeH5WrSF5
         aKBIYB3x2V6Q3FIANoi99IH9rPx0t68ruM+Yr1UQDUTDrubu1+rWx/Nx+b4pmWQVwM1Y
         xoEJLB2BQpEechmnmorYYDtzXpT/cKYJ0+9+RIykd/1CGu4Gjhkv9I8pAe+BrPD5ZcJu
         RKuyFl2M1B0PBr28VBfHnCyos1/E/PoJBiOgJjMtYq2cUJxY+dDQTMLbdxEEd+KpFJ5e
         daHQ==
X-Forwarded-Encrypted: i=1; AL+hErEpskXf88lDFPVjWGjsmDaTcysKmCX2f1AwPzQ5Cb0QnwVkEygkPd41jaM1Cn3vcSH8bTn3EwoTzME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjEcLrDfRMg+cy7psp2tZQvb9Ha9UrCxTPqCuOLNGsTUYmC1zI
	q8k5R1aL076WshdxT9xMAGMaeMIrMmALB4I6bjn53xHUzjgegKcSBLMkzwgLhJEBOTY=
X-Gm-Gg: AZFdTZeZqqKDJYvlK+lU9eNVP66EO1hvJq844NgkIz0+/Vle3HhY+s/ru0eWy3S9TFA
	kMFbyzJ02YrtX8XrZ9tdP4B7516JV0vVUke4HB1fT/NOmhP4wuM8yLFvFIXwpYEL08RSZTa2ceb
	peCEUUmw+AgJbFLZZsOMv7ws0Pb0sYTe3TengqYbj+JZO8/YsmJhjeO3XbGqT7IAMFoO3sFRWo8
	KVpYr+ApmGADpmSuGPl8FAL3M2BU7KIL7GvECiinY+dw/vQp+LLBnVmE+/WBdHcsB2Ic4HndU6R
	fZhwTMnilfrvjdoAp3y58MoIo/cgmDbSN2QaReaUjbQpU+WwLWliv0q2aRpB1hkChKf9uJHcA6/
	RkOKdj+9HV0wxcUqvB5c06KSW0bO5KwLuX8jIh1bqpAbMMuA5UHVqQHVltBkVP0qX7JO39CYHRb
	GPP/V1ZGcU6HFCJ5TZvj6Lq1LWlhpXVQPuQ/wkDirMof5ir3TuJAjk8LUUFoOag6nwhbr+RiYM+
	K4QSnrcvSn9pZLM423YKHzAF7Q8Wks0pSPMCB3Cex2UT4X17D03apOAZOhQ+e8bGmzpkXabOVtK
	FPM2wvqfGrw6cbU4hBqFWggIDP3RaPgdlzAU1PfvvccUYv5co3kSqlTJJvrZbCJ8op7SqnzebBY
	aTu8U1PseSLJvbeIFXUk2F2ErlvwUeACngaKoou7pOpVrGf+4rKiJFbVZEdzoTkFEko8YKfNpPB
	qdUgH9VXKRYJYQ89waay6tkZxID9ejpsw6RqFj3V+z5QwPb7KkTiCYizq3xtUKe7zmldqLPg0Rf
	6hnuX0Tlst1ISeMLFqA3x8fsaTBKGRkYeV5zigveUkCAT/EkxVKO6icl/u5UOSc6JI=
X-Received: by 2002:a05:6000:144d:b0:4ef:69d9:46b5 with SMTP id ffacd0b85a97d-4effbcba456mr6046445f8f.18.1797975063290;
        Tue, 22 Dec 2026 13:31:03 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm21526312f8f.58.2026.12.22.13.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:31:02 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 21:31:00 +0000
Message-Id: <DNRKYRZNTI68.IAQUFTSOUNUQ@linaro.org>
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Thomas
 Turner" <tturner@lineageos.org>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sam Protsenko" <joe.skb7@gmail.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
X-Mailer: aerc 0.21.0
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
 <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
 <20261216200820.3705962-2-tadilhusrev@gmail.com>
In-Reply-To: <20261216200820.3705962-2-tadilhusrev@gmail.com>

(adding Thomas to "To" list)

On Wed Dec 16, 2026 at 8:08 PM GMT, Adil H=C3=BCsrev Tepe wrote:
> Hi Alexey,
>
> On Tue, 15 Dec 2026 10:35:54 +0000, Alexey Klimov wrote:
>> Well, I don't see any data that confirms that APM is Cortex-M based.
>> It looks like Cortex-M though.
>
> Agreed -- I don't have a documentary source for the core type either, jus=
t
> the look of the firmware. I'll drop the specific claim and call it "the A=
PM
> microcontroller" in v2 so the comment doesn't assert something I can't ba=
ck
> up.
>
>> How to reproduce this?
>> Or did you manage to pull ACPM logs somehow?
>
> It's deterministic on the XCover5 (SM-G525F):
>
>   - Leave gout_rtc_pclk gated (the stock state once rtc-s3c has probed an=
d
>     disabled its unused pclk). Then power up any of the APM's coprocessor
>     peers -- WLBT (easiest: bring up the Wi-Fi stack), GNSS, CP or CHUB -=
-
>     and the whole SoC warm-resets about a second later, every time.
>   - With gout_rtc_pclk marked CLK_IS_CRITICAL (this patch) it's gone: the
>     coprocessors power up and stay up, and the 1 s reset never happens.

Nice findings. I am too far to bringup smth from that list now on
WinLink board but I think Thomas already was playing with Wifi on A21s.

Thomas, have you observed/reproduced this? (there is also v2 of this
patch on the list)

> I couldn't get the APM to emit a log over any channel, so for the "why" I
> traced it statically in the ACPM firmware image instead. The routine the =
APM
> runs for a coprocessor MIF/power-grant request does an APB read of the RT=
C
> CURTICCNT register before it issues the PMU grant. With gout_rtc_pclk gat=
ed
> that APB access has no clock and never completes; the APM spins there wit=
h no
> fault reported and its watchdog warm-resets the SoC ~1 s later -- which l=
ines
> up exactly with the behaviour above. (That 1 s reset is in fact what I'd
> first misread as a coprocessor-side fault.)
>
> I'm happy to share the exact image offset / the register access off-list =
if
> that's useful for confirmation, or to fold a trimmed version of the above
> into the commit message for v2.

Yes, that would be interesting and useful.

Best regards,
Alexey
