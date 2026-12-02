Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212548;
	b=mT+Dz8kmlmkto84lK4F/GWqqM0MnpUCLDqCnrqLr+eAd8vGFs7/6LQrTXdtz441T5Yh0
	 0RCdvJlbTS1gIUQ10wWu1ePApbYJ8DdehqAXtJlY0JQon78oYcot+LRCZkumxUUKWTmfc
	 RK4neBGhNnddO3Ek3vohebKS8GK/UdoYuFLeccRdH8FfvovGro9PoKfXpoMAj5kYot3dL
	 75FIf+/JFMLuMGNxs8DWs0r5jOulfdaLKAuelzWVSUk7ts57oDYzK9wGKhpv6Y9gNVAWT
	 KpbTK+RElWA9wwCHcHa9a67Vt3+0GN94JQOlsofgzQCtUZC8iN+6Y+YSNE4jmzUA8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MLZRFqzB+bxwuPHje2UdABdFwiE0/tWgxvKhMLwDIRo=;
	b=2w/wgWsYhTsp+RWi60ex6KMz+BConzzB+5wV0i+blD8B4cvTnF0a/8PO7A4u+GTn4Fr8
	 kwo/lVqO93kHfsFKaVOwY/37jTWtgzmGfr/N4KoZ3kF6xUnY3vozDAHpu672OmE0bF6z1
	 cAFsuEOHoDB+HmJkI8g8msezmsj8h6Ob5Ko2bdGYV6GsTMHSFJDen8XP7Zbce4EJYdSYr
	 TdmXaBPHqkaSR8NRqXA162ZZELqND1IBgzGPtELP/43pVis23bDsaqM0Yap+VPO4ssUSL
	 AUG8lM2h5Hkfgiyo9qoodJY6Z3kfOIjduOUOkgyAPaDKmBMUauLp1qmXs7Pseks854A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ehamqi92;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ISblst/l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFE0606A31A
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 11:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ehamqi92;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ISblst/l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AB57J3653783
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 11:55:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MLZRFqzB+bxwuPHje2UdABdFwiE0/tWgxvKhMLwDIRo=; b=ehamqi923tWcv/jt
	NixJcD2o0Bu2SwI0WtfbRBvH32QGyz7LDTrxyY1LlUSXVjvc7PEXeGMvuzpynPOg
	LK8xnneGH79dV6CFT8ApVjrbqmcEQc7G4iMUd2783pWJ8jZ/aXf41jhlfqSPPBlD
	FXbx/t0OvOFODgriN9tu195WdmNyG5k5sZdvUpdy8x9ViBs744EPcjudrPl1Dmmc
	FPzHdENQWd79XNchz2ZXZU5AqvKCcBCdJbmYCvJ/Vh5lI9a9yg0tGqzWCi/UfvPo
	YrjNy9vomqO7kPOvoCgGenRcDsIY5NEontc7lgCzUeG5W5+U03UCu5w1xWE7KKIQ
	CHL5aw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx0csk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 11:55:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso15474931cf.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 03:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796212546; x=1796817346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MLZRFqzB+bxwuPHje2UdABdFwiE0/tWgxvKhMLwDIRo=;
        b=ISblst/lIDhbPUaieKxGK8GzBD9b60u1vSVbVW5AF5WEzmSiqVZH3meAbTT5Mif0Z6
         yzPIRG66to6MxqypjrBjFtlXucd9M2fAsfEeA3R7LZLn4BXz8ifJwft4nW5KNSl+AxiB
         EwKEQtIRS48XHk7jMRTIGtLnszXQ8p/kMEcy1946FiH8I/+jqmbkY/ZLVuBGJWWsxZke
         7RzlwXN9FQoGCnIksj14RVyVN4bQytrv6JZEXi584DH+Ku927I1n+VUObkjZ/Jxxf+Pt
         GmBVbOTKSPKuUzNCsiv2Nhvs1kQQWzyIuvmWwGpOOSXW7s3P9JlLbY3pn4IDSPzIuw8L
         H2Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212546; x=1796817346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MLZRFqzB+bxwuPHje2UdABdFwiE0/tWgxvKhMLwDIRo=;
        b=OUkhLhaC9s3OGmpmbvobCAp8RdWe+w9CBO9skhdbU3blP5IEja0rCH8D5bPNtb8BJW
         xt0POipIfuPuPOPVkk6wCdbDbhGOWq2rV3fNNLeguwOLRGBex1et5TGCEGiV4mpJCUI8
         bkPuJgI/Qz5BdX6+NTkDgSZwYme8CmW07/EBuGc7uc4R4Ipy8NgXSnJXCfzUGa6gIVhy
         UmeN+wVMa/h4QWQe5rmihTcJ+by3SB6Al6gnjfDdc0jSbXy7UodWeNGuRK+DMd4YJ10n
         dZ1u6bklKt66HEuTrG79WK42FsFWJiyv24jS5y7vAtgzkGdd8o29qb/kOLP3eljSzYL2
         oSVA==
X-Forwarded-Encrypted: i=1; AL+hErFrtUvkh4GYej3XXsmOLuJ1PaEEg3OkJypW4AQgghp+buviQxqWNiJaLGphvROqnz/V3Y6RyeZcryU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Zb4rZMkbuXz07icc8KkgUNQ7IxwFc4pe3d9hBT+YShcWGEE/T
	E7dUvTCP0SmK4AlkqtZGjs1bdG40bL/GrzrHSmTkT/EjwFLhjbr3s4D17Kty+uLt1fc4Cswjy1A
	0DlrlhX9sWQ6bkhAEPWyt2QDy+hSY7so4GEa6pBv7MdAZdAqyahrhB2OCKkdWMzE=
X-Gm-Gg: AZFdTZf52qO39kHFTL/PdzXq4eZ3NeauNgaC5M8279RScW/5nA43R/21M2T1JV59F3e
	COkrY5yz4ujpoGjwOan73Xt4qadU9FtRuR6SzSQTE/bfuOIhaXtaZgmJVVSYqpgJswrNFmIQzFM
	sXIlVJ+0zRTwW24BBonMlIWYD4YKT0eF4CWczbHMctYPyoiusjK+hGVrAtqwo8LFaLtNVkJy4v5
	Oy1YRf80fZJFz5D5kSw+0bu1DJas08fEJKXMumCB8VCqvaxL7YHrnT7homkLMoNpr1K7W0Tnnxc
	SddhBlS/Y8bkSlsjR+do9gc+2SmRYhqNP6Tchw6nI0B1jJ4hgsmz8eBQ5F4VS9m/EKzfvIhqvqE
	ycoqqagtYCLHMgsEBRK5OqXqhDbK6PY5OXdZgz2Us8ehyCVbCSg+2CWyX22WGxBneK5iTdw==
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr681366901cf.3.1796212545930;
        Wed, 02 Dec 2026 03:55:45 -0800 (PST)
X-Received: by 2002:a05:622a:ab01:10b0:55c:ce7f:400d with SMTP id d75a77b69052e-55d769e9f70mr681366311cf.3.1796212545334;
        Wed, 02 Dec 2026 03:55:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe01a0sm1345671166b.68.2026.12.02.03.55.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:55:44 -0800 (PST)
Message-ID: <640bd0cd-5a44-40fc-bd22-4d0e9ff153ec@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:55:40 +0100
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
Subject: Re: [PATCH v3 03/10] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b100743 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=7PGPYNrE4DesBUSPXOsA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 5y25X2RgP6fDFCixyYqxFAi2RePrckfn
X-Proofpoint-ORIG-GUID: 5y25X2RgP6fDFCixyYqxFAi2RePrckfn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX7NNy8y8SKyq8
 buQ0xtBoaD3cggiLdo+AAPGEUvT+Q8V3a9NXd+4ZyfBp1M9hbj96bA7v48oMM6DI1/0MBueWpHV
 l/DiLi38N7UmKfTzGv0RyJCz2tTvwF4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX0q9ADVG1YvP5
 XTiiwbWaFOcdL5vsQB2XHmdS36zvrRAXGz7sfFHgCeosvy0QDIBktRl8RJgoqOX1AueBFMgz7sx
 uASrugowsJcd6CfPAjzGbPGQDS2oFTvIBmms8zz++hHiDw6/usKDTzlV3bnDBEKL3uE6V+RmshL
 ACr5e12fmeWBG1VmT6FoWcqO9ZvPCtB+isO8Fn4J7uAmm9a2R8MurvgdVGDLVq32y/5sEsXsSe7
 9lSWeJU4mCu3osAnk+K82sqffLz8fI7QkhQJr6VlNiF8+/R94RG725XgbClB8w2iYxFLT1EvUIR
 b2Saahehqat01dCWfIqtXWXOOlYKnC3VxDMDESIBXv6eFsiSsOpyagsNj5AfRzCCvT6lKaI85Tp
 eAW01PrA2/gejTfY7ugh68R1wKU+LdM6pPvCz9iC7EBvDFRDMqiJXQiI1IZqCynvd4PZm7Y6g+u
 svAZxCA+0MCrypOqH8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020047

On 11/23/26 8:51 PM, Taniya Das wrote:
> The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
> contains a GP_MN clock divider that produces a fractional output
> frequency from a fixed input clock (typically TCXO4):

[...]

> +static int gp_mnd_clk_runtime_resume(struct clk_gp_mnd *gp)
> +{
> +	return pm_runtime_resume_and_get(gp->dev);
> +}
> +
> +static void gp_mnd_clk_runtime_put(struct clk_gp_mnd *gp)
> +{
> +	pm_runtime_put(gp->dev);
> +}

These wrappers are totally unnecessary and confusing, just call
pm_runtime_... directly


> +static int gp_mnd_clk_set_rate(struct clk_hw *hw, unsigned long rate,
> +			       unsigned long parent_rate)
> +{
> +	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
> +	unsigned long m = 0, n = 0;
> +	unsigned int d_val, n_val;
> +	int ret;
> +
> +	rational_best_approximation(rate, parent_rate,
> +				    (unsigned long)GP_MND_MAX_M,
> +				    (unsigned long)GP_MND_MAX_N,
> +				    &m, &n);
> +	if (!m || !n)
> +		return -EINVAL;
> +
> +	if (n <= 2 * m + 1)
> +		return -EINVAL;
> +
> +	ret = gp_mnd_clk_runtime_resume(gp);
> +	if (ret)
> +		return ret;

Use PM_RUNTIME_ACQUIRE_IF_ENABLED() to shed all the gotos

> +
> +	ret = regmap_write(gp->regmap, GP_MND_MDIV_REG, m);
> +	if (ret)
> +		goto err_runtime_put;
> +
> +	/* N divider holds the 1's complement of (N - M), N_WIDTH bits wide */
> +	n_val = ~(n - m) & GP_MND_MAX_N;

FIELD_PREP, please

[...]

> +static unsigned long gp_mnd_clk_recalc_rate(struct clk_hw *hw,
> +					    unsigned long parent_rate)
> +{
> +	struct clk_gp_mnd *gp = to_clk_gp_mnd(hw);
> +	unsigned int m_val, n_val;
> +	int ret;
> +
> +	ret = gp_mnd_clk_runtime_resume(gp);
> +	if (ret)
> +		return 0;
> +
> +	ret = regmap_read(gp->regmap, GP_MND_MDIV_REG, &m_val);
> +	if (ret)
> +		goto out_runtime_put;
> +
> +	m_val &= GP_MND_MAX_M;

Likewise, FIELD_GET and ACQUIRE

[...]

> +static int clk_gp_mnd_probe(struct platform_device *pdev)
> +{
> +	struct clk_parent_data parent_data = { .index = 0 };
> +	struct clk_init_data init = {
> +		.name		= "gp_mn_clk",

Is there always at most one instance?

> +		.ops		= &clk_gp_mnd_ops,
> +		.parent_data	= &parent_data,
> +		.num_parents	= 1,
> +		.flags		= CLK_GET_RATE_NOCACHE,

Is this really necessary? i.e. do we expect the rate to change
without Linux knowing?

> +	};
> +	struct device *dev = &pdev->dev;
> +	struct clk_gp_mnd *gp;
> +	struct clk *clk;
> +	void __iomem *base;
> +	int ret;

nit: please keep a reverse-Christmas-tree sorting

Konrad
