Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341864;
	b=Y0EloFGehYjNwi34Wf8qOs4gGTddKxA5Pjzu2QfjXM+Hxlzx6V6n9JvFGFBJRhol66sA
	 1NkqXpmrWDkknOechbXd4GHYnNx5YUwFSQS7hZ7VoIYatEvRRFe55uVHl2gEb3lUAigOi
	 E0nUsv9FJYjGFFMIZIs7RIvmvuIjXvzgW9sX1+WTmAFCBnMozzkeAz+R6kNr9VEZLq4so
	 +zqtIGh/ItXNOXieqwzk2rH6TlwtUIhpDz84oZK6Ip1E08tLLmFKGr4BbXuHFolbmfm5F
	 /geFrztEz07DAQLUmETRYIy8Xo5Sp4O7cro7jMde3CK/+KEq71vPkBJ2eh5y1vblxRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
	b=crBLR1YrCZ0hOkv7IW24WWTmbDk0AgSyb4TNTdr6//4LzdPJ2kaVgZG0Bz0CEg0ipMet
	 cIVc6k1Gs4TD+YXMIVJzcxE/z1A0P1bLmwUxB4q3K/6HsCVuD285hIJvQFLAq5aefoWDS
	 HAAIxNzpCPJL3WZbX0a1q4ig+LxJBcVfrKlj2MefWoFg5496bCqA83R4ZZo4tuUe9PNWP
	 /Z4K3kI8SNqSZ/HEt8dSnhwsC+CzIBJUxaWHHvIUVAfnMC4cMXckXzsnRChBpYDC6jhGD
	 m3YimQoEArxyGPCqdcJ4+KS2/7XRNKoYLlcV+77ui8utMuIeQ4g/V241ImqKd7qZvcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HNQkoi+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rw19pGc7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F97E606A327
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F97E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HNQkoi+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rw19pGc7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15D13191582
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HUrIrS02tOScvxE5hfe4cwfo
	0xl4WD2Zojkl2JRC7es=; b=HNQkoi+nNOA/XQwsqNxRMEREM+zyonJwmDXiUu6b
	dWJ0g7jhj8BbXNmjj7b4j/5IwRPlnZ89MVXzE3SL70KPsB0mRZEejFaRVglbuqYu
	WUdq2SDj62WqqZqG1IKZ6VhQ+EPdD+9eb1f3DG62Dv+dQEQ41KfxQmRoGu1O1tLO
	rBnIkqM/iw1PIKRJJjk1p8rrKbyQEK+QMtDhvGL2ZcqApUAXG3o5gskkebwfeAHA
	eO+56Sybq3nFMQefe3gRlE2YSOpTGLKqwd4nalcFZGUpvViJQNuJMW/U+ZdKKDKs
	a4ByoSGXoqPK3HipBY29CVH0ZHpP26CDIGIhLVq7xJ8qmA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1m80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:37:43 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99c47fe8cacso451654241.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341862; x=1797946662; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
        b=Rw19pGc7SbtGEtyd4N8SXUyxzwlEMoF9XepEv+Q8LYYRxI1sKhngwVsqbjHW+MfZFw
         tNiNRqtXbLu9b2d8ky92daXQNRO+HsaVm22JgqV1n1mI4E5vYgNyFhPn9Xy+5irtUNVm
         sNYjGDKVjUSDWW6YRzjTZHc8rBQwkHCDmjwtnIARjGoPLMMP0PLY3uSi1+EmefVucuOB
         6QzXD2qnULhna3OIRYIa28swEGF+zW8S9OWas0NM3S79+8FywpVy6oc9UYU16I/dLNbQ
         lxW6rKWG4sktGwj+8JwZpTbKpRD3bl0D2BTq3+7axdCZIwqvzU/oEjcNdx0u1Ju2mhRH
         3RPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341862; x=1797946662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
        b=lkzFZqqKP4J149IXWZgQ0mJPVg/x+9idKXj+VNs+BlxqPeFrHVsN84su85Duf0donf
         vFaJh4hIAq8G9mcFETI3nI1KJ3LSO8bBv6aLWg1I8WQnQtmI4xvjetQ7AQX0sDesULa3
         1EOwEuY//ZFLJyyL3FrW7JKS3n9pSK4iC14PTGlodCm8aVLSHQPQaVqSYJXYKemL9gL3
         ZLT8CYW87WSsxUSTQC0uvXt6w/wcLj5uU7U8ski2KOvFC6O+kZMrk5KeB57PSAox9d9z
         9v3Y2gd7O7Wd9U/G4Hlenk92nCRbw/BJmfEdOdaCjS6uaXOyOGMKryNKHO59JookXmin
         BY0Q==
X-Forwarded-Encrypted: i=1; AL+hErH2TGpgTwkZWexkjTiyO/R98QZa+8bnsnSkL3irCTAFG6DEYtjTjOVrPGoUcPnDTKJ5UiugcOBYSG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOzi0Ylin0548yx/gNzHl68ONrIBavENmsGPBj5Vi5GoGCTo4T
	i1aswU8oR9ApfvAW7i50hc51gHu4sCvTe/1JexJPkPXVVxfUClVMG+yJ6eNOTAdeyZsRpOOu9kH
	KaZnJXKW/LqMXm6VsNlg6j2ueCJyUsx6y/v3kIr8s5/Y8t6sKErbEMUcDxf/HeJw=
X-Gm-Gg: AZFdTZf2ee04Rs528qN2Fy9KWD+KCloRPsHUwVfEaa9PatuSRC8rx3+ulvn178kNmpA
	M4t8nD6iO1enAQG+lOVKOLhSEp+iN4kzA+JdxdnPE9Z8epT2xKX2iSbsQShZ42v7+vci9j43uur
	OWlc6TNV50PDgr5zZyzktW/W94Jtewckqj75gBocC4fQoWysqVQYI2MMRNUSIMB9OtMGYJgY3iF
	LnF+PfsRnNFcZ8Hpvmi70OVcBaTpFktMbloL1rDZHNo5cBnFrkDs5BBU36ueIHMlq/L0G5yhxoj
	vEYwc79aerYNfrsan9y2gJTNt4bb/JFknlcRXkhVNkug4QyEgjVF7OUEtMSBjJepiE3YpKtJMXX
	6WbpPJsjZ12Xhl17l602dfKRqhAPzpNIh+oFjdsXxQy+UEnkanFKjx35/jw5SFNNGWD10XCFn
X-Received: by 2002:a05:6102:f82:b0:7db:d7c:d5ec with SMTP id ada2fe7eead31-7dbbf32dcfdmr740735137.19.1797341862050;
        Tue, 15 Dec 2026 05:37:42 -0800 (PST)
X-Received: by 2002:a05:6102:f82:b0:7db:d7c:d5ec with SMTP id ada2fe7eead31-7dbbf32dcfdmr740722137.19.1797341861411;
        Tue, 15 Dec 2026 05:37:41 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295914sm3465323f8f.53.2026.12.15.05.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:37:40 -0800 (PST)
Date: Tue, 15 Dec 2026 15:37:38 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
Message-ID: <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
 <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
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
In-Reply-To: <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX2cjx/2EkXYlb
 npknAQ2D3QH0HwMDBuabXAVJOxXFgm4+UG63jjTdbTd1sv/yEGXD2W16DQDQyaoFf+1gsTjgr9S
 cnXkFzbyCbzXqH9TH2S00yMU82uL1Ug=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2142a7 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KEG34obdrwROiC0j59cA:9
 a=CjuIK1q_8ugA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: sr7JQQR1EKlITwj5y3glE0Pvz0xalN6T
X-Proofpoint-GUID: sr7JQQR1EKlITwj5y3glE0Pvz0xalN6T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX+tgK6XD0mLS9
 aYC/iZ4xZCXlK2i7D+F5AWOrCWejkcthOixGzazkB0k2xQIfHbuM1PpNgNaqrs6jNh/68x+zVLn
 OEsEi82EHDZdxl17DCZRSRizYnDQjA6rLDQx11XeyaTFvDLDodu/bKccWg5EtlUw4cwn8fugTB6
 HQdd1GogKMqIJYLLFV70jQanz7FsIeewsALclSrTEbLeYGr3X0A+VpUY4mK9lloGk1d/LPKBFqS
 wdssObamvskS7xIVTB0SFg8S9sFQc6jfWetaPHUKPZcPaB/wTxQ6Ie8ZFNVT8aki7cQNcIWnYCl
 BrWoRSz63R0jlBlyShjrsrlvgtKTFA1hrdNOeZgT4lgnTrLI7jOJ8K6hplWYNAa2JWaZTf0k/Dr
 FXL+bDARzZVfkDvemkeBZsuaLdoBRoiRcLGvCElh/Fo1jgflkM6AotQ9L8Kj0OhryH3rCJRsxYn
 5WwbjiF+yxACk11x9YQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054

On 26-12-15 13:27:26, Konrad Dybcio wrote:
> On 12/14/26 10:47 PM, Abel Vesa wrote:
> > On 26-12-14 15:33:11, Konrad Dybcio wrote:
> >> On 12/7/26 1:12 PM, Abel Vesa wrote:
> >>> The alpha value of the Zonda and Regera PLLs is a signed fraction.
> >>> clk_zonda_pll_set_rate() accounts for that by programming L one higher
> >>> whenever the alpha value has its MSB set, but both PLL types use
> >>> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> >>> For such a configuration, the rate reported to the clock framework, and
> >>> so to all the children of the PLL, is higher than the actual one by the
> >>> parent rate.
> >>>
> >>> Add a recalc_rate operation for these PLLs that takes the sign of the
> >>> alpha value into account. Use the alpha width of the PLL to find the
> >>> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> >>> alpha value, which share the Zonda ops.
> >>>
> >>> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> >>> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> >>> Cc: stable@vger.kernel.org
> >>> Reported-by: Sashiko <sashiko-bot@kernel.org>
> >>> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> >>> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> >>> ---
> >>> Tested on the X1E80100 CRD, which boots without new warnings, but does
> >>> not exercise this change: the registers of gpu_cc_pll0 read as zero
> >>> while the GX domain is off, so its rate is reported as 0 either way.
> >>
> >> You should be able to test that on an x13s if you have one
> >> (camcc pll2)
> > 
> > Already tried.
> > 
> > The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.
> > 
> > For camcc pll2 to be used, it would need a different sensor.
> 
> Get crafty ;)
> 
> - F(19200000, P_BI_TCXO, 1, 0, 0),
> + F(19200000, P_CAMCC_PLL2_OUT_EARLY, 10, 1, 5),

Good point.

But that alone keeps pll2 at L = 0x32 and alpha = 0, i.e. 960 MHz, so the
negative alpha path is still not taken. So I moved pll2 to a negative
alpha as well:

-   .l = 0x32,
-   .alpha = 0x0,
+   .l = 0x33,
+   .alpha = 0xc000,   /* -0.25 -> 19.2 MHz * 50.75 = 974.4 MHz */
...
-   F(19200000, P_BI_TCXO, 1, 0, 0),
+   F(19200000, P_CAMCC_PLL2_OUT_EARLY, 7, 4, 29),

On the X13s, next-20261214 plus the above, with qcam running, the
registers read back L = 0x33, ALPHA = 0xc000, and camcc_pll2 is
reported as:

  without this patch: 993600000
  with this patch:    974400000

So without it, the rate is off by exactly the parent rate, as described
in the commit message.

The mclk3 RCG still stays on TCXO though, since the sensor driver never
calls set_rate (19.2 MHz is already the rate it reads back), so pll2
itself never gets enabled. But the recalc is what this patch changes,
and that is exercised either way, since the PLL is configured at probe.

So I'll respin and drop the RFT.

Thanks.
