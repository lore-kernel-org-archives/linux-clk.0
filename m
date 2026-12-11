Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005109;
	b=d8RjeLGXzJZezxi5f30Y3bm/u8kKrMe3DaQanvEnsX+ZgwuLElEfzz4fFlp/Gg6J+iu0
	 H8T4PqdB4c/q5ixCKl5lh6K+vyWkTXJhBuCRkSypz3Sfg7hfFDpLl8NIApRqWtF5vz7Md
	 J+OYoO0i7XIZC0i5VpLlhOM0VBUwb2jOwMqRgiIQnuMz/2vuhD3LS18h/KLwZ9jzgBass
	 9Cg+kmWRQZZwLpwZIls2OGVcbTIAPBxfAY1Adago/+J+pOgXpNPLZ49o/fLOVMhxfnXL9
	 TYtMOiuvms3QZfOda5xZxkg0fmnrDWIfvtc0pHwBOFeNnEb1HkRd3BrA//PDNcEmwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005109;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
	b=s9ig6oE49InPy30bv3y4shYiwGk4WXYLe9eb+1bxDgpNakv74L1CRk7RUD+lHCOIWXAs
	 /ZKg2UPvqIa5jjL5EhNAwcBmnfGFyOXYTi1jJhlg0iLXTYEK1giP8Y6x05ch3Yvgm7AiI
	 gJC+Tzy6pkB/k96V9QexmQ1rr37k8YUoRkxt2Lvi2v8x6k2RV67I4wzUXRqwtOD9N1xVm
	 rl/InKb4YaPAjsRcXVsbHPZRAuoMlPUZLZ3MngmYoQQ83DMN+ziP5nP8lB5aiYHEV0Qxa
	 6Dl4JBFjPsUjo2gYa4yT2dxaF6P8MX76B1oihaEh/93tGHGaOFsJXQkSY7EHpra0plA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eq51hTvZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELgz4jWX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3B1606A325
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 16:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eq51hTvZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELgz4jWX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvOdh2304148
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 16:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=; b=Eq51hTvZ2csAVNQx
	ot5v4MENhfgC+i5klL31Qrz2qg7soIHUVbHcgrXjMe1uuNceaZWDDXwLzd4YXrnf
	hHIznEXxeJvD252apRZr8ZKLybpE9LBycg6nrnbrnUGa2n8/auQb38N+A48ZzK05
	GZgDNoO4bhoVsGA7SrJoGTwWhl0QECaVcKTyVGBYQtnzQkSyQVy9LiS/njgvTiix
	0KMJTwfID8uTsXMGQaBwBd4wd6hpsmjWNBGuQHAq9TDKKOUkNdUlELgf6H0plJRu
	yG20FcfY+ZxmHQNPKnGPdtXWGtty4ricfRaqq5FlkETiBd6yNq8hczdOtWD4nKBB
	2ZUDnQ==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukj35s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 16:05:07 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57f87428ab9so214357b6e.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 08:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797005107; x=1797609907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
        b=ELgz4jWXZs86jZgaHzDBfqbS5GhhQF++r/jPLLRzgmp7eWbPYudenf4KPH+vJMfqRA
         Sw6eR6AqpoDjek1O1qMhreTmZORWK1mWka247hTvTvPLkrWiZiufPvw3azgRyidGWBqH
         8v70cyF0CNONkBMDjmxiqEkULN/wf2NqTa2w40Sanu1maxRLFf8eHHohbtvyGNwJ4TKS
         4mD+JAIaIAm0YafSfUBNhMBy0d2sVozJ22J+2EDB48JI9CDmGiwh1/U3itu6VH6xRZAx
         DEw1yGbdrC4FhwzQQspM5m/onwVG5O18hymS5k+3kAe+8XIo88cDz2+5cIWRfKOoMZ15
         PGtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005107; x=1797609907;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKbnP/UNQI9ysHmsTSmBeYE9ZswVunKQMyY5rVXYWJs=;
        b=2RO2yVbR3us0OlnnxCp7QBQZmCuN5svIFqsMC/IJPbBsDsUkmVxyPYKrrd6hBxSIdi
         fEkKZkqVfnQ0PqyaQsYatu4v2gCqTzxbVYIu9hKX0ZKxzYvfRL4fzUiyScNCIbOerZwD
         zuzMshxDsZQJ81UPUbHX3gHYCeVQ2IW4jbEGJSK5k+xhEhynzlpjuEg1kJktJElgCkve
         aR0upcUjgVuWXqTcW3CJv1nIjxTenu7Mkg535WcLrm8ikaUv2zApCMKSvi3n3ieQgSZf
         Loc5HmO/FVwINn68E12Wy4POmjDrE8Md+Ii5hSiS9rgnDuiD3XJVRjhs13+MBkoHPfFy
         S9NQ==
X-Forwarded-Encrypted: i=1; AL+hErHy7E4d00dByNanLOj9IdNKB+Pp19rsgv7UqPpMvf41jwk8dLbTYLrmICMGK5L9340LbiA2J6DD1ls=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pq6WQsLHWhIIyDExADpXRLlY0aI53+BnZfHkoFZR59FTNaonm
	zEsgaDyvh1VitexSqNnIJogw0LMsqyQggRB7pukORR8pZ8Y+gNvdg6JGu2ZgbKkff0bCF1/xEKq
	0PF/+2QewJHkJKbLtDbnzLsQ6kQS5hrnCIsgq3S9VsZLs5+8JQEiicuRi/1Gzk84=
X-Gm-Gg: AZFdTZcapYgVd/C5/ppIAlaV5cqcRTRKFYXPdMJQFebSz8Cnm64aXZ8H2DSVh3lZKzo
	pExTAVrwa33QTWjxEsoFsLbXUlGJrB/oUWqVTeYcPbsN9mlSmmrAiZehooFUT5tWTpMKSkklLOB
	Dj46CI10xirYr+8ow9IpVI8yjf/dNOUsBJnIm3qiEIiF+nnhtn/IDx/IhQ0Z2t61ZVui9NVsBO2
	2Hx8XZMw7LaSTSnFqr+e/xoXbRIgCUrwT2kV0JuR9FHWECXOpYPYPIEsoXD9Wl4o9BYuxhIG+QL
	uRKId+hrLAzMOIulQHnPMJuq5jhlHTyWvQmoAPHv48BN8GdAsSP+TS7/VnSoxX/TB8umVlQOPyY
	zG47UTnHgNYlSinnFOxJhRb7gx8QWyxNzchXwBHCsZGbzK3e3V2wBqlRHznhAxlWasqQrn98=
X-Received: by 2002:a05:6808:8011:b0:53a:5069:cdef with SMTP id 5614622812f47-57fc614ee67mr4236942b6e.4.1797005107187;
        Fri, 11 Dec 2026 08:05:07 -0800 (PST)
X-Received: by 2002:a05:6808:8011:b0:53a:5069:cdef with SMTP id 5614622812f47-57fc614ee67mr4236899b6e.4.1797005106712;
        Fri, 11 Dec 2026 08:05:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bf14b3sm96103366b.86.2026.12.11.08.05.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:05:05 -0800 (PST)
Message-ID: <90e24f40-92dc-45e9-9759-286e476ad093@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:05:02 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: qcom: gdsc: unwind power domains when registration
 fails
To: Jesse Casco <jesse.casco@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261110173354.41274-1-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261110173354.41274-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: dy0FjqtNrb385IhudJHxxP8z1R8B3nSr
X-Proofpoint-ORIG-GUID: dy0FjqtNrb385IhudJHxxP8z1R8B3nSr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX9ZC6SDaYTgqR
 XrjhmG3BGdkdkzjlNqdtkL24S8T/2J5l6VB1YIYJo1guIpKnu4ZperzlsY5iIpj3hUIOMR4DPrz
 M3JoZzcpuwpf2HgCzV1pr4prcxfSZx1s3aV9ZtPM/GqZIJFdLd+pQp7xP0wliTV9lpr9kTSti+B
 hWYNB5+DalOIZfGhG0Fpuz+F6N6hhcDXMes52735EBIH+A4rpig8eOqPHZX+ak/wRwcfKKrjWcg
 /ESa2ZX56WpBgQYXIbXR0A69NOs+NtSpYRL1bd7hG9Wm8ClhoBIpgRcQQD8RDraxn7PWe8stfks
 8AJ7QGKe7gHBdO9/pmNpHtylg+myegudFYEEZPFuAuuuGRTNZYiWeqt+oj8W9z1ZiNfKQ3wZ8AA
 NL6N9wM/94wcbQeTMf/CtHD4ZqmSXzpHWhDPmfdR+Ffep8yOIpZEPuWyp4VymTEQ4TX9bB/k9PN
 oUJClGPFeFTHuQqm8RQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX1ORbSn08hV9A
 QwqKIEAzX+NablJIHqAdMsp5DAh1SUG1ZBJ6GFXnri7s5AnpZ8w6Q2KHaS9V0w8W4ynK86eDgkZ
 uQySFleJWCgzxzgSK0/u9cViWKd2LsU=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c1f33 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=wT7DeRT3O6BQZuhCp8cA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/10/26 6:33 PM, Jesse Casco wrote:
> gdsc_register() leaves the power domains it has already initialized
> registered with genpd when a later gdsc_init() or
> of_genpd_add_provider_onecell() call fails. Callers only install their
> gdsc_unregister() devm action after gdsc_register() returns success, so
> nothing removes those domains, and a later probe attempt initializes
> the same static struct generic_pm_domain objects again while they are
> still on the genpd list.
> 
> Commit 86b23609d5e1 ("clk: qcom: gdsc: tear down per-domain genpds in
> gdsc_unregister()") made the unregister path remove the domains, and
> commit 16ba98dace9e ("clk: qcom: gdsc: Fix error path on registration
> of multiple pm subdomains") fixed the subdomain part of the
> registration error path. Make the rest of that error path match
> gdsc_unregister(): when the provider cannot be added, remove all
> subdomains and domains, and when gdsc_init() fails, remove the domains
> initialized before it.
> 
> Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---

[...]

>  err_pm_subdomain_remove:
>  	gdsc_pm_subdomain_remove(desc, i);
> +	i = num;
> +
> +err_pm_domain_remove:
> +	while (i--) {
> +		if (scs[i])
> +			pm_genpd_remove(&scs[i]->pd);

Do you think we could introduce a devm_pm_genpd_init() instead?

Konrad
