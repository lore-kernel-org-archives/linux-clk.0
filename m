Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797238848;
	b=cy12voWQlOUOgwaVwo7QbK/xsT54Jg+RvGJ9YpOWFxjqgeUMgcpQoh8F0oj8GFE4NjjB
	 wR9/ZojLxSqBxifS6bYl1H+eczv8JCaegFpZfNryheKwoDE/n1mQLiXAVWHt2SFvQFUK+
	 zZ8fnMBetRla5f99/H3JMWES7yWUaQu7/fBfCMeLeMg/67Qe5//JpSnHhB/Cuz1Exfvz4
	 8OXZ/eHkDP7qodanoRbPng2/WTSlEJiWBdtPpQSQMJopTYRGR9Cq3NLk0oJ3wlEV36tR4
	 zExHa402ZrOz5b2E2DDr9Aqzs/pWZbOAihmje2fK62WXe94q2s9xQyz6TVlq0hGAsLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
	b=oSvHCpDTVWN4I/6mQ3VhUanvcPwIaFb1A2WGnhxHPKCqg8jvgCa/H8AO8CitqiOgTwn7
	 Hz0xkxbQ+QOI8tMVopzz2cWrTpRW+EHd5KGjQB+zolRxo/NhmXnf04LKuH6/puN4mL8wi
	 MpaZg9Ga9yzjck3n+no1Gp7ts7znLgv4KsxgAwHZonEsYKtnbiBhbMjDR7ToUCfSwF9/U
	 mGvkDtStdqI/NWx0kyuUOgWkmQkS5rnyzbQK8tEu+bymRAkAu9x6CdFTNREoDg4iLcGGP
	 Zc5BnaQDJvqLRfmRpDnpAp0lumM0UtT4SkzEQ9sjP2W8I3+s5Fcej6tOo/WXg8YZgew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3ONsJIv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DB6606A327
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 09:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DB6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3ONsJIv
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f2049ea7aso226959085a.2
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 01:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797238847; cv=none;
        d=google.com; s=arc-20260327;
        b=cdjdCsrz/2E1gf9jhzfQ09om0N4xQd3aIchUy+v45Sz+L2dVb21+8qifK/TPG1D/0d
         auxWpbNutDjpr6YqZVvTW1n6s1Elkx9+77sHl1XbN7bJbwKOhOB5E4uzwxcHsqSnApyn
         Z6RB+6BV0hCIVTio8754g1WDfbwVmA1GlKH9TaFyZcGnmnqMSGC1aD1dhifZIoLlu5SB
         MgYhs7q6iDWOBihTk2uf/UMXA3tzL4YEEDz/m2Pi+IqtiG4qOMp/rNviHQXM4bVtGQOB
         fUPx9IrDS8quWgYDaySwwOorg2bLzlzfb+Ddtwc2kFoKKaK5xNxePw+L1Vr6J18wH1mf
         Bl6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        fh=/c7lOeosNTtLR8uP3nHEK2qThCcL6xYgyJ22QOfm5vs=;
        b=EtuyjcUmbR3xgrvgMdb2qq3Ei6l1V2OIc/Ge3UUr85zMADw8EGvmObHg9eh+hE/1Yj
         vcG4Yd9UPylb/2tGNQk125a7e08dLavMu9N+y2hvWcGN4U/1i2wDR+7W3wVdLS9j0BbX
         4AKqmgY/Jtq+p8rcrzS1pgM/TVwkvIithcfdShfaErJlO3hml+0RWWjW4aQ25vAr1LCd
         kzhmVcTuCZUtF+p6o4UL0cQR4eilXDD4QZemawDRnFoJcx2t2Bq8KnSr7xccJCSfe87o
         tUw03XVIcN4bN1AvifVyB2r3EI3mcRoz8zpwZznMxdpfHKI3kOIt38JdPIQvlfo1hpEp
         39fQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238847; x=1797843647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        b=K3ONsJIvGj+nsMtiLThg0fdcKFi76uTR5rtfVY60E1mo4xuZMYW6EWurUVRpIuB0BR
         vS2Bg9Fj3SLATcf5py44r0uAqexSyKg7wH7EhiEjGI4cB1ShHNhlEjkVS5qkkZFPbS9K
         iaO8w08kGcp1BDFRUx9W080T0YSST5NGeX4wbxxqV1yEovBsU4toCVjOfmb+pYaBGkvt
         7eMrYuOYq2nsLfPAp+qOsK5Hpiq8Fysb04jNLF7317ZSytmo6/J0gWHigVCuiecUYLI8
         6evkb2hijsmM1roMf6dwIW0qG1TBA9InhovCuzd/kBeTMJIIUeRAMJEdA2aAfJtpt3Dp
         I7Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238847; x=1797843647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        b=hkB3pP8Bojj7jWCWj46Hz+bKxRcqFCVqz8Z1EWQPCQdk1jOooSKdea1/iwQpqOeTzN
         yV6GTytm4rCQ8AP0tc6TLjNDhmb1WItW76zoIgSVFheDx12OjUASTgZfMc8Wvxp4HJ3f
         uyoxlxE6ParI/ukogEw6a3N7TCsIAhPqv9rNSQcilJQmqSPsLfq20gsZCubJWS8VXR8z
         GCw9m9IYhmAcUkyBRi3/ZI1Pu+usfpFrScOVTi7UStM6hqxvMqRkGxgEgrdtuuIvMoGG
         KyG6XV6ADa/bqo5PuRS/FNjAfyL5IJ5tViNNHXYpLl5jj87M8Eyl1rXf9OrFeM1UWH0J
         bitA==
X-Forwarded-Encrypted: i=1; AL+hErHTDY/tDN0dtg8oZiCwUdH9agFoRQ+5IOijG+Bccl6eVlgN/5hRpxiTnEqCgGgnnHTE4zDBH1JPGFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hpVmciTTqkLxHREIC5bQUWtLKNi0VELgv1FB7JY8VX1ojfsBV
	17uyDDIDWVwJBV5mIv2xkA15pbTKfsXpEG4sLe/u4lAgCt00YPveHrQAtLsgSdlBk+/tebvE30P
	qZGvVqrEx4Bam/9BKcSrumai/XVLB5RE=
X-Gm-Gg: AZFdTZdKNVjyMkxctJ1114YT6+mb//+qkunid4dnhry5NG89SwBK5GHV+QBXXQBpQZP
	/Mr8UuWjUvgODRvB0K6GVsJTvZca6eARu5treugeN/N6WC9mCAgjDmIdGKTRAnzO99Co+rBHF5T
	ir7/5FgIc1K0Iqw2+QSLYDlJYP3WjTOCNsb/7NB1NFxHLrZ4Ix6Cfa3nYXK9s0QYAtHypgQhURU
	oKvbizqZ4zhVcwb9D6MowBJb3ZA3gRnxyWMSHITrApERlkGygaCh5U5Uhnv8zeL8WzdhzGRThE7
	ZVUyb7mwCVAq5ynoyPSlBYYUQsEE866Mvcb9I7pWAqJiOqU3JrJdZrIGZNnWaamhAgITiRrNU6z
	65LctrwqZcGy9QgO/FtvER+hrEzRcPkvvZSMjDCUyFo61gF9XUuvdZ7A72vSxszDSOaHAlucuiB
	g8S7Q6cV4g51/MK8C1z5tlN1JMZLmQOqodED530efuTqd/6jsDvL3MVNo=
X-Received: by 2002:a05:620a:480e:b0:947:7857:bb7c with SMTP id
 af79cd13be357-94b003a7f4dmr1148324385a.33.1797238847003; Mon, 14 Dec 2026
 01:00:47 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214082318.3538175-1-guozh23@xiaopeng.com>
In-Reply-To: <20261214082318.3538175-1-guozh23@xiaopeng.com>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Mon, 14 Dec 2026 01:00:33 -0800
X-Gm-Features: Aa3M54ri04pWxaW6b2zjwYO-Rw8y36r4sFCLXygSI9zuDSim--c_h3H6bZYd83I
Message-ID: <CAMo8BfKm6vcOJgPwqG=GGiAH9rTAHWODEZDWFKEqodYwh_Awdw@mail.gmail.com>
Subject: Re: [PATCH] clk: cdce706: reject a divider rate that has no usable parent
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Michael Turquette <mturquette@linaro.org>, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:23=E2=80=AFAM Guo Zihao <guozh23@xiaopeng.com> w=
rote:
>
> cdce706_divider_determine_rate() searches the dividers that bring the PLL
> frequency into its supported range:
>
>         unsigned long best_diff =3D rate;
>         unsigned long best_div =3D 0;
>         ...
>         for (div =3D CDCE706_PLL_FREQ_MIN / rate; best_diff &&
>              div <=3D CDCE706_PLL_FREQ_MAX / rate; ++div) {
>                 ...
>                 if (diff < best_diff) {
>                         best_diff =3D diff;
>                         best_div =3D div;
>                 }
>         }
>
>         div =3D best_div;
>         hwd->div =3D div;
>         ...
>         req->rate =3D req->best_parent_rate / div;
>
> best_div is only written when the loop finds a candidate.  A rate above
> CDCE706_PLL_FREQ_MAX makes both bounds of the loop zero, so the loop make=
s
> no usable iteration, best_div stays zero, and the rate request divides by
> zero at the end.
>
> Return an error when no divider was found.
>
> A userspace copy of the function, asked for 400 MHz, is reported by UBSan=
:
>
>   runtime error: division by zero
>
> A request for 1 MHz picks divider 100 and is unaffected.
>
> Fixes: 0c7665c35602 ("clk: TI CDCE706 clock synthesizer driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---
>  drivers/clk/clk-cdce706.c | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max
