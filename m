Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284856;
	b=1P1tznzpqpBI9JwMQ7mvNFiJ3FaYwr77R/r0m9gxfIrVXGdx62X7cg2Qvk/Ii9SaWUrA
	 QbWdWjAQclDL7AKuWv+9hrJbdXhDLc7uIrzi+AoqKI7N0XjDgP4W8y9VnunkSoo3GdQ/u
	 cW5ma8JnB0bChHGhR2Gdih2PP6d4XSJ8W6Ar6ktHyCUmxitsVS82CBFrSIWjIFPeHhBzs
	 BvprfI/6YGzcP2fomzAM32/8SW95xnu1LdZub5loyu/hKxbhcV7K0ljS5xk3MYHUokY9b
	 HMQ8A533OgO0nockT4x0Lz8Yq2trtm12dq++JK/CUddVrW7glUa/o+58eFltwgWd1rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
	b=E+znwdIIpO5/YkGrXzS9xhn6lZPlkdZBddFFzXKLyIFsbWefemhq6DxNqKrPzlLEYwfx
	 6w+rXkN62/Fiv7hsNrxCuaob+hRBFx12QnAk9K8X8BHXMHXvqqznPhNbEq/EJhHAthKes
	 1tpG1gD5GwBKonjHF76UNWVXV0Cf7I7WovkbiDY/sYVM1ovCofE6NL8t6SDOll+ZUHz3G
	 tuQ42MgKaTRoo0hnvi8b4hqKKohsR5UN4rfYAwk9tKTiS3jkTD3A09dGb6UIcUBi7xeSz
	 hYlrunblBcdS+QzWjykIwJHcorB+EofD8CK2dnbzdSEqUCEWq4YGWymUFiHvKBK7h5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDzq7tYT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffj+CrzO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FF7606A322
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDzq7tYT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffj+CrzO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9Oco314310
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FpgnWrPkL+ZrXfvfPNaajnar
	wHXvVewom3D/Z1FZV/k=; b=FDzq7tYTiwMDxZCnmcldg97UzkEqdBttGwfM89vV
	9QKvnvjQjqM6uoxZQnwNv+3AI+LcRH9A/AOKao65kSehfSbZHLqUAhtATnqEJQ9F
	q9qKDfhNfcrDUQQ6FJdrNrt5LNsIWVEm3EEhF3UJj50SzX0xrdRVzflnvQUzRgJo
	dLZI2Xu1j7vnZ8TB4F9s0ax2KmaBmTNIX3QnTnpbkedo1hhQbh7qUYMeX6KcEuPu
	yIcoQKXkUizXPDWoO5MGl9Agxiltj/hJvslxyJzNkkPIra7S2nR+ydwNgjAvlcRv
	EO15uovY5AkbEEQOCYYAxzqqZcHojlLwk7k6mF76GUA97Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9b0xh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8213ca4so144381cf.1
        for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 13:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797284854; x=1797889654; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
        b=ffj+CrzOuBxSfIM6uCMiUEIZXdWomn2AkrHog+HZIJS6fCh/7CxLDgQrBFSqtds670
         B5cex/2MqORxcfA2XdJPU3DRCi6mHW7DeTdt9t5LO5eq3BrGyRNnSxL0wQ/hI8SmOs1X
         dXsmmyUHxVwSzgL3P3MP7shVA5qZjHVCoySpUeA63jM3EkHX1PuEqDTIAYvUSpnOS2WI
         KTr50w49c/iv1kFGGNtCdW799EN8zwRIvycQsfJO2fNMVoW5TA1+Um9/qLR4MgwAmeoZ
         6pZ1mhgV7VErPx+9s59YDiUk+YfpPJvvIys3h9kIi361yDhR+Qv4KfCpoRC+4kcPiB5v
         Fjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284854; x=1797889654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
        b=A4DILf4io4En5T7CFi02B0vqpGM3KLPqWF2Kk9mygc2h23dDHL96+38/Hz88QQT5j2
         zhIDf22tsROHEF37IMvHqcwkM/OD/C8iB5ThJJy45331Jw4ULlDvQZfijPs9ECYbg+HW
         DYmiTjXm2/2XY5oWKFsA3TULemQ6D26XGz8AU9JhXqYHi6/YYbn1jTvlaFXAqx9Y7KSZ
         MJol8U89FfX1p8+5O4WZaNhYzSyn2m2EwauKVZ5ItehOkfa/2yYjzVHur9sfZ4gXkjkk
         U+4g2nHvsgxEXMPiH1SQIl3wa8uE44APZOgePKePfqbwOCX5ehRLsWRIBHnnSUI4qly0
         O1xg==
X-Forwarded-Encrypted: i=1; AL+hErGKLQCKlZbkNFD6cBM34ebMr4FeJ9wtWyjQYbHIz81r3PGDQO+I7GuN7ct64uLN2Sfbpz/kgd95r5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yguGCzZiU/O4AX0PEKY3XvRwjgMTByg23IFd3x0Ce2Nm0wId5
	8oBTcR3tSYRxpebo247U6a+SlUNZ3Xfgbme2MbIqNtv8Xt+QYSw3Nl8+XEsr5NlAs0Z6GxYgJDw
	wK8D1yY3giHsCHKB33kZ3z3LD0z+gEL4vxnW686N7Y0pyzziBeHr0zjFBhYrG8esdDb99TL0=
X-Gm-Gg: AZFdTZepu9rMmC3FJV99oLOCzwBsnqaB4R8dzqb5+uTMHTB0oFWPZeiCmWmBfK255qw
	MIc8ahLkqbGd/j6E9jOZFv1fg9lRs/QmUrDYKhE2Dmwkis4KgB3Dh2GdKcAF9QoieTr9UJs62c2
	GptUuHo988h/11c0AoFkmUYMtzXwWre/vUjBb14QgqXwil+LNNfjG7RkCQVQ58Tc9HzONe3dN6L
	t6VIAohQ2mMChq5UBaQal5ip0yEjZlPBGUqpDHnLupyQo36BiEGpT4UUhXiEIhRj99goYcJZ3/g
	FpBJxIWG/MmwF5Skv6E5lIvHTaebTucI1+OA3+qIz8dvvihAmnWxhz8AT5ovyo2w2f7dCn+H5DP
	d6oT70Di9ELRIfWzLf1iogaKRlwm5VtW9SthjNwrzxAKPHPr9jg89yVL6+6Mks2Bj+VuYWkdz
X-Received: by 2002:a05:622a:1a8d:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55eab5df90bmr134668531cf.68.1797284853862;
        Mon, 14 Dec 2026 13:47:33 -0800 (PST)
X-Received: by 2002:a05:622a:1a8d:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55eab5df90bmr134668081cf.68.1797284853231;
        Mon, 14 Dec 2026 13:47:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm1518935e9.13.2026.12.14.13.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:47:32 -0800 (PST)
Date: Mon, 14 Dec 2026 23:47:30 +0200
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
Message-ID: <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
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
In-Reply-To: <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b2063f7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RG3RvxeOf2Uf9bMwX_8A:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: mhqZsbTtvKR_XStWWxaAhtqh4gHFR1zh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX9WwgC597OkCB
 +N2ogd65ZIg+RUtYtmWqX39z9QuFxSTUV1SmL5CXhhlLvQ06R1jwIzab0xviyDY9BCM3xzMqBck
 MSXjNmS5VTwR3WesAyQYeLteapREJbp48562dsjRm6yQW6ZPMZv6o7xVnoGFhhf7rRzjiSPzA9T
 rpFkUvcEi/uChBnM5TBUbNQHfMmTyCTd4lpCBNARKV3Zu8s+07XyjWRp3gtVIP/IVcTRrdljTsz
 p2T3pniRR+wQMlOjVyF0l1HmB44SXWlelZuGepEyK4DhYDMjlJfdSQ16b1ZrqYV2NmixXY921oE
 t2sjhHRp5dReCXlvxt2Jowql2HlNpxN8yfgLzp6sDbzrMNvD984ZQL7zuMS8NmFWrHGgc8n8siS
 qCcVfNDWe3f4LQ8maJoBN+VuSLVlj8b3dVpnbLzdOnSIrScoNmzwhEOR5AtxxfCL12HFyxdm2Zt
 mSQtId5lCFEaxYBBTvQ==
X-Proofpoint-ORIG-GUID: mhqZsbTtvKR_XStWWxaAhtqh4gHFR1zh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX2+rfGTx0WVzg
 8h3Ed6hpqIcE7R4ayaQRHOOSfr1OqeBglpO9fYl6+ETksZrkVGLQ4Juf8xiWWRLhjhnbxGJk0X6
 AN/uMXuglE6Y5kuEtgnB5kezsjOfx6A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140086

On 26-12-14 15:33:11, Konrad Dybcio wrote:
> On 12/7/26 1:12 PM, Abel Vesa wrote:
> > The alpha value of the Zonda and Regera PLLs is a signed fraction.
> > clk_zonda_pll_set_rate() accounts for that by programming L one higher
> > whenever the alpha value has its MSB set, but both PLL types use
> > clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> > For such a configuration, the rate reported to the clock framework, and
> > so to all the children of the PLL, is higher than the actual one by the
> > parent rate.
> > 
> > Add a recalc_rate operation for these PLLs that takes the sign of the
> > alpha value into account. Use the alpha width of the PLL to find the
> > sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> > alpha value, which share the Zonda ops.
> > 
> > Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> > Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> > Cc: stable@vger.kernel.org
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> > Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > ---
> > Tested on the X1E80100 CRD, which boots without new warnings, but does
> > not exercise this change: the registers of gpu_cc_pll0 read as zero
> > while the GX domain is off, so its rate is reported as 0 either way.
> 
> You should be able to test that on an x13s if you have one
> (camcc pll2)

Already tried.

The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.

For camcc pll2 to be used, it would need a different sensor.
