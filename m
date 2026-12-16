Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415369;
	b=qQZL0rcILsEPzUfGoOX++g1X+n9u8tMO5SCtQgW1+7BeIUKQLXafxc8IRNNa++3GiNdn
	 2PWvFp2pku/jf+DtXPcf3DoSS4cZt53iCx0IZvmTaY0lJZTus2AXo5Wa09v70eAwO129e
	 AQIkj2gZ+FxZEAiif2i1Yhqe7pVMXRU1KUpkOEmcNTkgX0vTFqIEqlR5P8HapEtsWGp8x
	 ccYMKMpS+ucZz/5zaUhRuMBMgcBnaBXMF7XNT/LP6YEOyMCLBUkKpwDExRTHwfcuJME7r
	 /VH9LG4N81+a5m85GtT+1ZIGrY4WXKxmhL/HPjajDDR651Kz/OjWfokgVU5PMOxOOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
	b=xz2Qx4Dyz/Uec4gyyxCYoQQZSlJla8lPnAbW9PWX59Ui5zqKNGSNFPANvPMU5LnUhRAF
	 kmhDEgi0QEAF0n7o4XZUrRYuI21e6wpsiwKhm9p+HUJm/gdxT8H4WdaHnSeCZJaAfMbz3
	 YcIhejlYNHpTaCUljQg0o7Se85otM7zOetypsnrb5Y+wVCfTCHuu0vhZvI2S6HNC0ZUlD
	 oyk+YKfgUgpma1j63KxUgIcPzyAjO6dA5LvJQWF6tvfL7Q139AfVUuEcCiCCjid5mQkXr
	 QtQbxycHfhhKx/Kny9zofh4WKvqJtjmxhf6ka71Rj4STLagoD+dRsZpmoTQkBOgg29A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27F1606A322
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AwQb3435763
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=; b=eV+kCCzeJiY1ASD6
	XnMZ84RBFFgJzALtOWOs45gvpvT2Gbw0GMIVdZV/c29KvoN7HVB39ol+XyAal2S6
	Q+8V0iQ0DKyQy2UwWvLevyeOsV+IU/OPPcTt51u8QQf9ZS/jwm3Otq16BODywK7h
	hnRgcf4Bpoq6NmsETpJsY+CFS9vI9+PDboygCYozO3SYuGaCxWPqwHOnulpQ8xuK
	PjVVZLf0DRowsjNnV+votpc5flGiviXn3T4oa94Zw2UfFw5Iz+DQsIpyGDgqdbS+
	48xi5Yw4j+yFMMp17NuoK9tQcYOnJUSc0HDrlNHuCISIuWTriw9XpWN26XZBVYwS
	hVDDqw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh21kg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:02:47 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d3747ef323so69562137.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 02:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415367; x=1798020167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=AYjcbzlKU3hUDZQiKC/z3udnPYkgoN5pr/cLAhYGHYMk7OsznC3d52hWBakCBnG1KS
         qZ10k+rU5+GvFr8I5RJJw0sJw5KjuI1Sby08vzgdTiBzs8JVW7WnrYTqwa6VO0sLzPl2
         nJtq2Hg+8R9vBjpjDeR65Y4aTPPnxBdxM/k2QjO3oWSLHaTymdDwgvEZf3jBl5Q3H/UL
         lfwhD7vdRGlRqoRqHNC6Tw3Kpim7iX4qlbb+V6GxLeYYp4PebR+O5BFQMI+wNVlhr/eJ
         s2MuD9Kx2IliHvvtGQsjH5yLpNYHmk1jdjgX0h5eyM9uNxnzyN+kW181sGkqSchjHNr5
         CLkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415367; x=1798020167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=b0+wVsXdi+WzVK22aZwaz81RrxAthkbI9rRV+mfOej2iz+waVgpl8lpfGJFezmFBDf
         03ZEF6pwM8Y35qMSENnsrZRXrZEHDRizwzB8Q/MI6YPL5MsgbhRrNVUH/M2EdIgHV4Lb
         nuis64h8Ot/wIfaQ1QNjlKzQwTq7VA4oDwd5EvKvosof/qJbw/0BsKjLH3sbq7nCnDKf
         uqK4RSh8xQI4uRhQQP2pEkq1i12FMkS6MjUvPCLx/7V0z7/KMqWiiz49CLuZHIznUfuc
         IYtqY9sJUqlvvCjbfAK7TDfWDWysy0BODYBRgiglZEeMADANAi2HaF2EbXGEjv8Ebi9r
         8LZw==
X-Forwarded-Encrypted: i=1; AL+hErGN1KwyJJCEZpbIdW2Au+i3bGIk17ljaS9x3wrQvVAl1TmNer973f+59GZeq3YOaWW5Hfgkfmy6ZSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs9VgcVm/7kHlXkmUffceylCCJPw7Gf2pDVK5itoPVNf6SUxWY
	mfwsqLGgmF5ZdqsHSJWbjeoQSfNgaz9kaiZNmFXcbWux3tpD+pCRMvdzR37A1iyt+71D2QWRKqQ
	DMTPq6GWvyL4vxusJJkTxfrWKCrvcvmges8ILaLWxDl6vP24bSsGEqn5nMKzY76w=
X-Gm-Gg: AZFdTZc+3J8+MuLu4c+yVlL7gVTK+T8kdXZQzFa9IJvUf8O1VRVci2wyfAdGDmng4oV
	Cgg9b2H4wpP8JgreE/fsh3mBSYkqxBW4Bz7jbXM6l14hUvdeO/TaHOZO3y1LLR3xRgqkrSoo1UP
	K+k/IBztCkUAJIunSfsskjnkOBl2v4asYIQuGCdctTjO9aDFSAdVOqAPyTDopfrh+xX/t3K4rDd
	MHqOzWUMNZg4nGjYZq7LdbRiCCQUHzcIy3T0k2ae0wjNlGuQj1kw+cs/Auxquhu+pDupSN08JoN
	mWTGYFKBPXzqS0sy5Lx+756TEcTJl+HZnjiduTzX+Y+lSw/28LaHkJmLcDpR6AK2kDwYZghb/ug
	G2sL5Y6Y+hft21KAoHfoWuPY6fWi/6CAZ08+Vwx1lOGojAfNy3A3jyh3OrYKhTIUXm+Yva5rb4R
	wXTJpCKA==
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928781137.0.1797415366908;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928764137.0.1797415366340;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm1698465a12.32.2026.12.16.02.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:45 -0800 (PST)
Message-ID: <1c9b6855-f054-4c6a-bada-4fe44920701d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:40 +0100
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
Subject: Re: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power
 domain to the GCC
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8-LyiUo-btBHH2mC5Q_RyRy9Xgxv5Ux5
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b2261c7 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=-fDpiLDfHT6FIZDXnaYA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: 8-LyiUo-btBHH2mC5Q_RyRy9Xgxv5Ux5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX/rNdHQM9GMeF
 Ec4gD+zAl/3Im+TDh8woC6429XqTrGM8awwyIBY6wf97l0zx9uSi9Osly9UaS5s3tCEIRp1QLGi
 xJjnyfkx8XS5m17z80p25S37pnqExbs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX5os1nweaSGy5
 WO6x3x3/RWNzFShvZ+PIG0uHoLhHU9LqMvJhjBxu364xuZkDebOM+YzzhkdYnfz3jRmE51AjwRT
 +b/Kc1Qe/2HR/Kt/6oBU9wxcEWkmDlDq3oDxf2FRQQPAII/MS3hPbC2IpznCJGajPIQ1YYZlOSm
 NkbDtZQlhml2dkebsHcsXZLcoTa0Nvt2rYesbiQtk61/7wbPDQJFZ/bokMtbByxy28DjRYIF1X6
 z71SV53D0e+NAqJBZtLkDisvbCJEk0BDA9GKC1bH97RsDC4GW/cKrc2sdrbgBusgHJe34Ke46e6
 fXz5u77q+QcEBwrekCx1SIWuKOk56cccibZaKyGKdIL8WGTC3HMAfo6aLoHRr/W2qEJbu/T/PlP
 TlZ4axVPr/82dYl7xeFS8pMs0hazfEKnHqoayb4Iu3XmouW5MsVULxzBi/EwTVRi3Aj9VQPpugW
 yyXN76mxr2wa+yaH7tA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
> the GCC node carries no power-domain link, so consumer votes on the
> GDSCs cannot be translated into VDDCX corner requests towards the RPM.
> 
> Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
> propagates the required performance state of any GDSC consumer up to
> the rail.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index f427c92eebb0..4c7a46e92d13 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
>  			#reset-cells = <1>;
>  			#power-domain-cells = <1>;
>  			reg = <0xfc400000 0x4000>;
> +			power-domains = <&rpmpd MSM8974_VDDCX>;

made sure to put it in the weirdest spot in the node not to
match any other file ;)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
