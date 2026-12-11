Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993992;
	b=vxo4NRcNvP3Ar28HFKNAN1UwLxFyTyOnR57KPpAvQJij6z9jcPlz35R3GNsyj86yBGI1
	 b6VUWCRpNyMQmzWAMXtvBSaEJg6W89dDSvLy+lXR8NaVcNuwMip1CqPNwqFeEtDNE7V8v
	 A7AwT6UFYoIQEQ8hmN4Lh0BY1BxKg2HbB9zI+FNo/mxSFUXA157/nd95ioAHGZHRDMJ7y
	 aEJuEvADyvOpKBYIOeqIyfNi5rYpv8SuJK1aBoc7jDbJZzCjfWC4ZDvRAW1hmTsepj9Iz
	 6PGzhbN9p1UvDm6NOD54MwJwnDFl31CnxpOwuswG3+uA47yk8sJDtOa4TjoJHuh3neg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
	b=eeart85nuKHordxA503VLKSt1FHa6ahW503J/HEteiSg+DQOfoMNZoN40Ie0MAsyYNJD
	 iZEx5i6mTBeXWnZOJNJO1LP4EBzk3yHEXki7DSV/n48vVtvUvqAtkP1k1TdYv0azDnHFJ
	 J2XD6KEwXrFLu2cvIGrp01v+DgsPpHDy2NvLaY47VgI1h0bKWaSbThRDdhe6BfKURu92H
	 /khAXDrJhJ48u4s3u3TBJfFDSj1gQJNWT+qgcKLetn2fu4x3jlkKHNinAS78CwOj4uvpV
	 E/SbFhmBGg0YCmzFOquwlx/2hrbnmPadqpE4SIkkSUF57vHW4/QRGJK6WNvXHen3QzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AN2lhdiS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CE6606A327
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CE6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AN2lhdiS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCXs074233
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=swxVH44UfYIr5I869WXU7zpN
	VdZ1GToKwBQazlq4Cts=; b=oXNyslaK7fhMxPnIlGF9Zm8cL37plxoF6kccEXcy
	x+rBXcPiuvCin6rQGH5Z5xFZOg5UI2QzhrKNgBChoXpch0qZd9ZqxjnXEel/yWiV
	7/PsS2uK/e8pR+QkPmO+S4KoEzGd4hWAkkxo3tpnl5m16UJEwZcgNuGeFNbP9yap
	uz83xkODkLsk7J4I1AxXcPKFAdePQV+NO8L4AAomBVWjoOhbjzGQiPWbbgfxXguX
	0jkvIdrYTS77C/sydd4zAMrISHCVfTnIY+bhfCsBgUfczCVL7hzYSSvqedVM3oMY
	pxJHtPYT3sf3thQ9WjFcJi2ar8o0RvF2W4qxslpASl0Pzw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91bwh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 12:59:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3e7ba879so12940791cf.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 04:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993989; x=1797598789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=AN2lhdiSpoWY4hoEwTvYqeqkkh7PsAMeY6XCIH7h6p5XKFdXFa7iN5WnEoJKDtBDnO
         Lk84YrTxUaFPZ/zWdSu8GUnB9TyQdYfomk0NRH/lINf7h1iuHQ0sKqvFmO8UR1+nyE+d
         WOXnLjJhwrSV1lYveYvRbhPUDHrpf9pF/o581ih0/PkpK0A67Rn+QeUQ+G60yCGe7zFB
         5cOKWFw5gg3ilcm7LLiS13NMmz8fDAbDnphqvVlse/hMwaXU7UgUdjnJh+CexwpFH7yh
         AkHbYSBW9WgvUtGc3m9gumMJ/OJ6bJ6QkjnPiVGedH63YIDLYOC8cNhCSKnlTlu674UF
         PDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993989; x=1797598789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=hGUNXws+tIoCb38+PJQiteCjMwRXZNweR649gGirfD5AAYUoV+bRH8dgJpW5VmR784
         OZFm+XV/varuCsITFjdxfe08mgcz0VXaMbrwCf95EgAmXTeVj/PgdrYP1ZbaPJArU6cn
         zqyzvTdRkgQDPF7Sntx6dW1vAn1ejRC0p3kmWvjVZNrQHWFXYmSu9oUccTRBFhNTsnSl
         bo9+lDBEA+o8DA82Zmwn97iKy40vH4zS2V9Goxz3cU45rHwHv/i0BMIYHY7ha+7JxgOq
         QsZm8emfoyScfMn76Gz/o0XKFyh1I8O1TJKSe+WytdAF1SF09bOj8tKGjkrCu29dFmmd
         yXyQ==
X-Forwarded-Encrypted: i=1; AL+hErFSOJPLW8UcQ6fjBQwjWC4pbScTnPp4Yi0wmcdVuOP4OODI5Frpeq7EFOleQl8G0JBRekYGRcUz6fE=@vger.kernel.org
X-Gm-Message-State: APuU4Z98tXLLinlxHeClbyVTZiz4ien97A0hC559VCvDVOTA7qkOGp0g
	HqL1Q1uYJGFniKBk2/+2lXuZrcv2JSrStP/ZrY/0349SRWmJX2HPCd75a+hD1rfx9eGvZhbZUEf
	UWuX4c9sedPB2HKvpbDb9ots1y5uwAhlSpSv5N1/JyonVF0DLQ/yHBZ1Grnp7eao=
X-Gm-Gg: AZFdTZfQUmxQdIBnYHvDvdpY2zpwtdmJ0jxZLipexqLSmR5TguzUzNO6Gyx1AWkZ/EG
	vqSAbcP5cz96i9OH+TDf/1kHP24VPtvNfiV2x6yDPXIzGywp/If/2rHOwLcUtjMokfw1r00UKH1
	1f7Heam4ma/HGBDJtrnssbJA8HJ42SztoOWf4yr/164JEK1JTHhYCRRzxNHwDUsw5V4htdICSfM
	Tp2QTnQ/WfzbY2J8LQkfHcg01QafJ9oMcQaFDB0nyIOxJ2Ng4jFqEMeg0leAWWXOUfgsvQVJO6s
	l6mh5F2vO3MLAXi/vkmgRNW4qYQd8RgODe24Z1mrbTsCpuNU4RLG0PqPqR2z2v/tT73iSd/Bo5w
	6Wn2xlntcalQFh03dCJToXQa1wF82mqojAiHQQzoIi6dttSawgXTq+0cvib0oap7a5kGN11WH9g
	==
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44828041cf.22.1796993989142;
        Fri, 11 Dec 2026 04:59:49 -0800 (PST)
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827511cf.22.1796993988483;
        Fri, 11 Dec 2026 04:59:48 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm44327525e9.9.2026.12.11.04.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:59:47 -0800 (PST)
Date: Fri, 11 Dec 2026 14:59:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
Message-ID: <2cglcopo72dbih7dagkowkdzkoanwoqtt5xe3tsr5iqbaqdhbj@uvy7qtqxwgw5>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6EBS94LFVa6f
 IobbA6kixwsKo8aQLHJX2DzKCZeZn8Sg0Fw9RKyzalpZ9UzQn9tnTTBIEoxWb3ilVzPS+Lg1//b
 SJooF8QU66oeTbqHN4ARIi8tHYkRaOA=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf3c5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: HAcLs60ZoQrHkNBTC0PpFxqV7AMqtzG0
X-Proofpoint-ORIG-GUID: HAcLs60ZoQrHkNBTC0PpFxqV7AMqtzG0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5FkIFo9C+g4u
 uxlto1QQNxWjFXflEyRtANjbHmQ72+6ikThBKeqNXt3MX+FUPmu1wKKI70W86XO9uvDg8OAVD4E
 2s78Kc2hmrIQoRmOEonRsCppwOZ12uLCHkMw2g85YBmWFUEgGuMP4mKXbnbXWVtt8wookgz9av9
 DgQ40OaIA0Eu4PZWPdwwzGL/xXHhS+yjvWIOwSTgo2Nz+ZJtTvwEa5FL9oqRVwneWZjJjB+7t7X
 mdpn3wNTkOG+v63hvttblQai8+Gnql6ZmdDWUy4EoVbtg39le2qxDSCoO9rn1+MeCZToSqlkdbH
 lOB77A+T6FPdFoGPsbzn7b3Xk/HvWfuYqM4+GISfcg28TsSCw6Rm4yHbZNRla8VA7GjY+mkriDw
 ZAbKrwFX3+tWTpYfmcwl57hETa0TFlPZ7FA0UH/tUjfb+SaT5xWHFWHsASG1ZViSQd+nlyiMInc
 492Bsa4yhL4lB1z5rVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:52, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
