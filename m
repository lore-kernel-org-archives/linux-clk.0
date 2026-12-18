Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636480;
	b=r1DydnnEnhc8a/OLov25iJNf4uCxRSzTePD/wCHTWnp1ctR98gSaMEKc+uyJ4Jxnwzva
	 6Kao81NQsC2Gjanldtpmj9qUklOKb/YDuKb15OG/4geIod9PDW1OmSYsSYgU4tuhrotCU
	 yt7El9WdfX/RWXmGM+WFaNsKs6XubcdjVuf/oc3axNskZ9Eqeaid53huPX+8f4LDqorOg
	 4lANYhvvkX9tlxFLX43l746zzI61OlA2/5rGmYduF5UJ9wGTYkGIX6oDPzFOnbJrW5Jo2
	 oQwhX2hxFqsFAaIchyGrelPP0yu4MqnaixRlt/JClmllCXtsUgfnVa3fyc3vnXnJErg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XMEBOKJoFErPtaNMnMyN9XZOcAGHzsOC7d2DOaDvJ/4=;
	b=Qy+hv4pweQl/BiAGumZfhBdoH+k3+60X6tD0E4FUp3i3hmm3B+zICwRFxXu++cuoGvYF
	 wWnA31uHXHFodFOVWz7abxX41f+gRmYY3dfU62rRt5MdY+TWmQuvU4j5UYRqWHGoM9lB2
	 gFwd7UFY1dAfZzCm/dA1x/gRzTfOmGnc7X7JVSdZ1QYEhaXelGWNMCqjYyyOTfW2LWT7/
	 DgUxSSIa2ASsUfpkuJYGnYL6sQs55UfE5zI5KMmsOiMIp+Yj9MNwGFNzhHL63UIGvvmlz
	 ClETfkfrSa5xLhC/usZZydijvQVdkJouk6nSToA09QGdHmI8Z4HUgyycIeALlUKNWBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UHpWbB/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8BB606A32D;
	Fri, 18 Dec 2026 23:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHpWbB/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68BD61F000D9;
	Fri, 18 Dec 2026 23:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636480;
	bh=XMEBOKJoFErPtaNMnMyN9XZOcAGHzsOC7d2DOaDvJ/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UHpWbB/OLRqLvtF89fexgQvovQkDTPzoCIXAT9AySoamjTXLM2o03gzdj/CrLKXeN
	 JN8wTW1Xb5VM6c+JBmwR7YR0cw2S/ueUzl9Yefs/Ezshj8x58Ifj6rHVxM5gYn7k3n
	 XjPJgl3RcvEvU+uu6gtE2Yy9KwtGg8CCBxUKRzo6x0D/E4nTDS8Lup5R025oppeOW5
	 IgtBNAYBp6zTEJ+PNFim2pfD9GOeoewwNwDCSFP16JfO0yhEHqROqPJc5OYir4iphf
	 805MWa7V/COY/pqhLr4mOO7zZurQZXP2M1fGFfqgByxsouYZrZRyAGDsSZHGUS51rE
	 SRG+zT6z1umiQ==
Message-ID: <sashiko-outbox-278784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-48-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-48-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:27:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] cpufreq: qcom-hw: qcom_get_related_cpus() comment misdocuments
  index parameter
- [Low] cpufreq: qcom-hw: qcom_get_related_cpus() uses non-kerneldoc /*
  delimiter
--

commit ce046f0fa55e4f4693f2468ec1955e411413e9e7
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

cpufreq: qcom-hw: Add kerneldoc to some functions

This commit adds kerneldoc comments to several static helper functions
in the Qualcomm hardware cpufreq driver.

> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpu=
freq-hw.c
> index 2f731ec31774d..3f420677f5c2f 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c

[ ... ]

> @@ -302,6 +352,11 @@ static int qcom_cpufreq_hw_read_lut(struct device *c=
pu_dev,
>  	return 0;
>  }
> =20
> +/*
> + * qcom_get_related_cpus - Get mask of CPUs in the same frequency domain

[Severity: Low]
Should this comment start with /** and include parentheses after
qcom_get_related_cpus() like the other kernel-doc blocks in this patch?
With a plain /* opener, kernel-doc and W=3D1 builds silently ignore it
instead of validating the comment.

> + * @index: CPU number
> + * @m:     Returned CPU mask
> + */
>  static void qcom_get_related_cpus(int index, struct cpumask *m)

[Severity: Low]
Isn't @index a frequency domain index rather than a CPU number?
qcom_get_related_cpus() compares index against args.args[0] from each
CPU's qcom,freq-domain property, and qcom_cpufreq_hw_cpu_init() passes
that domain index in.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D48
