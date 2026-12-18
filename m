Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632406;
	b=Rh2BaQmxPN5H+ChD0+yoLjUIF4rWNKjC/it0UfFqGFvdl+khavL+v6++4670Myl6BZ4C
	 dteaB14QdUTDCQrd8xePrQAyXMjwEPkhHecHvT6ZSJwG27IWjPVlW+xeNCj0GpXBypIIE
	 cKPOS+hhV7/u2WTWhJdTWYEXyFhA4Q+kRxpIAsjEHoug2kL3BGDn6R5DALCba8iMnhVx6
	 LAIbzZG5HZxlGRH5oPFJ01EBldmFq1t8k5dnrDDCJnJqv1HiOBv8j6rzCwesVa8q+04ju
	 8/685YrJ2Y/10ybhd9eHN67v/17sXDMdvhd3QPbytVNOd7oJjSNX/uvww+PaFwSHQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
	b=qJ6uDfAokxNRW9kPfZ5M471L619OrVRI8/ZSAvcoJrOvbx43+hYgW6wMEshcCj7v9LrS
	 GWsWCUFLuSQ0fRGGdIK97ISZHnFV6CYD/CtdudFzrsI5Ud5OxsPYP9glWQ/AWXYGWEvP2
	 /Hi8jSykepvWxWRVNMteQWa04x12SuAgldnkUGnBxKW5Rvjk/0N82E1aKdkQa9hzhVD6a
	 JE/VJZCe7u2N6+NLafsdZ2yFgZv3SbtsOZByb0H9kndT5JKDmg/W/SUOZnqKnte1sr7JC
	 r+rhZFuFfZZsvxM0BtGn5YVvCcP6thDFhQ821IAeg5z7Ef2Xgr9PIIdzKaTVy+uWdzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KX8XEyKt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHHMAUOO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37200606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 22:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37200606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KX8XEyKt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHHMAUOO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQH3Q3499854
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 22:20:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tPsXmmhm8be/kmFvGvbe1crH
	jWFDBgAGckXfq4F1D5A=; b=KX8XEyKtPBK1n19ZXFnzHjlZhbVDkWbRLY0SA0cA
	9W96pigxsSYcP3zO3l+dQuobNNq8TJIy+cJgdWcqKt5gPSGfzWA3eu7fXKKhzDax
	3zArd2kMJ2YXEstmqnY0k4CB+VAW3vnjvI+99fy8Ncq+XsXWgdfG1kaBrX5tEt7T
	qfAxhDpVHU8ErqfJuXR8Tn/Neopz0HPfRC5PmltQblrIpMSRoM/XpWrXfHfZuX4J
	GeKufmsI59pz9yimF0+CoAtgy9QfneVpjs4cm0tiU6akIOP3/tawIakvHUho3uUN
	lkyEooWQjZILb50moP7kgHRliDw7poQVI69U0OcJYGaX4A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jna2yrrqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 22:20:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so208304785a.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 14:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797632403; x=1798237203; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
        b=LHHMAUOOyZP5XiD4APqsi1aUkIy2D5+uRAfdE4ORab12liHqTslkvt+eRAHNb1ZqTq
         zZ65xE+ddzknDMPQOFe5lvwTfcooX3Qb+byKvq6BMJljm7UScEn7RfFerDChwUoqh+9W
         RZYZmFdwbTQkfAzAobULj603Dym+wyoBp5z1vrx20CMtKXbx0Ev6wsk4/DL4qSjv2HCE
         B8KxfogHrTadXDEqjsboPTcS42NzAI1fjBMLp5QR0darD4Y8ZLVZOcb5CE8kG0gNugCg
         cndX/V3KGhr7ojAo5TN0Ok/gbH9uTcCPifgTDX47mXgVZ6fXSKSA6yaancGEYD/ZbWs+
         yYrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632403; x=1798237203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
        b=AesQE5ZGsExPbs2SBzlj2KzGXaALGjFmQ5Ji/GtGOoX8CDhXg9Id6FVpzp5url43x5
         ATfskMhdDqAjbvSKpp8DRcbBG45oRqWI8s6CEDPTDU9khzyYntAzwWGCaHFAfAXaL/1s
         LciVpIJ8YJX6qEb5y9xYBaOJ9x9oTmvrFvwMo2oDPt+y+KQ4N8JfNpCB+kkUZpIfbaBd
         sDRrVeVzUdw49VPuOAZ5tS8J9o6NHJQMO+Z6mQDg9a5QPsO9NYZG90eHfOUy+Bt7JRQv
         SrLu6D7soTpu+eaUAEh7QxUPC4FY5IUknx1XGthjxhBs1P2wNz9TB+VYcZhgaPCOKcWu
         +XWQ==
X-Forwarded-Encrypted: i=1; AL+hErGOdCySGnu9Wyc/z4NnAbRLyEoMFvTQeXVtLu0Qq4dxJD61DL+eOKAzBqLTT1op6EjTvvAGpfT6ku0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+gJDvOOki/AbfAUVArTse1RJcw9CsOlbSNwZJfafKoAgzCsiJ
	fZPm6s+uyk0BxO24h2EBw6q5YMNBJaavJEvUyWe8fVUnmXXrXbh2pr1KwsXy3KcYfZHAf9UmZZo
	Edwtytn1uaYGwFye7+efiRH1Wcu7zDIOd+3u9qgCJ5RlVBa8YzfMV33fVyCd9nUk=
X-Gm-Gg: AZFdTZdw7zCgVj05kjKyPciILS/18+WHl1TBn5oXal8/wVmtPoz5RR9D+W26NNOEoBL
	Bxd5ES6YsaJzksGXqV/1tilKDDxys4xjShgS3u01FzYCkul++8DM+Iuo7xBPEZvMFFKcEyri9iR
	rmSKM56jBNq4AftkuWW7z9N9Mhruh1NLUYAKRTKEzumjlfw+6HUbdYSHAioXlBCCc59JI3nJTVg
	jpUCZ13qxx8qnuqt6nL1TMD+GlMMTmsH7z6ctA/3XBQgO2Mo+0w+6ZbR+SFenMMMnk7hl/uGos4
	aAtet1bSuoJKSu3PJXvQ0oCb4CnJpJ8U2Yjq+MdQVbJvAH+aCF9dcnOwpRE+ITassRFoQMXG4z/
	yIq8EKvHkGYXMePkcfX6SGmDtT1vGz3OTd2MWCKmBXes7YD7LJHKxkpziTDQaheBr6IhwGzgsbu
	5/c7Mv7D8/zNufoyqTsYxlncqjQoMMnYuqt8qc7hN8hi4Fz40ZuZP+wa1HdGyQPnzMzVIjUhuf
X-Received: by 2002:a05:620a:45a8:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-9515be6f18dmr249514385a.9.1797632403264;
        Fri, 18 Dec 2026 14:20:03 -0800 (PST)
X-Received: by 2002:a05:620a:45a8:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-9515be6f18dmr249508085a.9.1797632402652;
        Fri, 18 Dec 2026 14:20:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b26280sm251631fa.3.2026.12.18.14.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:20:00 -0800 (PST)
Date: Sat, 19 Dec 2026 00:19:56 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
Message-ID: <k2zgfadvayzigwfxykupdjsvkpqdj7awuegtialkfjf2lpdey6@spjdkct3fxe2>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
 <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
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
In-Reply-To: <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX0Q5DlQRkfk33
 SpTYP1HpPSJU94McJJXyfXXHPJgX3wP/OROdEC5OXrGfgh5LoVp9Yj4iK/qVLsygplzlD8modP2
 A3VE2VH2eCGzrvJkV3YP5GGd7GwpxUw=
X-Proofpoint-GUID: hoPwmRwet-s6OSXbyGnwZlnrYpVlsYn8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX+4CXbH0F2qbo
 uN2EVgwJFFModFszeSdaR6W5rr2iCmQ2W8KZmPm0JazVyvCDnabpjTECCUSSRNh9jntG8O/Ac3B
 ZsMXIEzcTyU/duPLazZy8fcn92COK0XToTwXqNUHW05rFiGBaNfexNERUrY3ZSH/yb2ptAuZh4N
 np8cuPFw9sRKa8tYlKyuUDfmeay/wx0R2WzVS1hECtIN6rUzjRab5tyUmaE0gNb630Wv+g5hNMD
 RjuSZDE4xuA+x2hD6fD/DUZaQ9o2F2Xels4l8bF0/9P6cEh6dtmYP/n3KQPBoNkufaFEW7/cTPo
 7N95ZjWpKQTCZRom79tCmmnD/SxBaLRPSz64NDhXcUhjbP0DzWN3c0uGx45duKqXOdlOJdJyiHf
 p+0oS/gHcVBITXK6e8A4R1ayCh9ViSYgZVOGPNSD8n69ewG3gyrW+Otzl48AXDYoa56Q/W8rXB8
 ANmirC81qnSlR7hYxyg==
X-Authority-Analysis: v=2.4 cv=H7dOUOYi c=1 sm=1 tr=0 ts=6b25b194 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=fFcQeCwrpzcM5r6iWIsA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: hoPwmRwet-s6OSXbyGnwZlnrYpVlsYn8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 spamscore=0
 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0 phishscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180088

On Thu, Dec 17, 2026 at 02:40:32PM +0100, Konrad Dybcio wrote:
> On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> > The video core clock tops out at 490 MHz instead of 520 MHz while
> > decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> > used on early (v2) MSM8996 silicon which was never used in the
> > commercial products. Both the video clock frequency table of the MMCC
> > driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> > and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> > MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> > voltage corners are voted for.
> > 
> > Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> > subcore clocks.
> > 
> > Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > index f1050d528957..6c5acce82a7b 100644
> > --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > @@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
> >  					  <&mmcc MMPLL5_PLL>;
> >  			assigned-clock-rates = <624000000>,
> >  					       <810000000>,
> > -					       <980000000>,
> > +					       <1040000000>,
> >  					       <960000000>,
> >  					       <825000000>;
> 
> Do we need this in the first place? Shouldn't we have a
> clk_alpha_pll_configure() (or similar, with the new driver desc
> stuff) do it at probe time?

We probably can. 

-- 
With best wishes
Dmitry
