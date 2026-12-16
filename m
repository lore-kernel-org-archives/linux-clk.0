Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420875;
	b=O43el3ADdEMWmAynUVSJPFovOlUDFeoCQSY8XThHSz/zydHKaWiULWJuDVcZVnX1QkYP
	 D3uiP3SaUg+7HD5ufYEWTel3uYV5AjhNVQSemRB9UI1WPTlADcTjkPTeYbwx63AmkEULy
	 hTA7pgzqS08pRmSmmmYfSdHYoljcFiyUP0ZxW94jWQHZ2THuJPXoDPnI/bffgcx1GwJhL
	 M9yqhYv91OLYOzXd4ce8g6nDsgThY6l16oGQ+tc1tJhsozga0xnQ2y39XZH4qKkMBXpo4
	 gpdazV/Sq7/0rmTvBaBnDC/m4P4r8RvemTUWHy6mJlOOvaSRPNL9G6KFlcXx8bazpcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
	b=WoLTaJ76lC/r02EwRd9NZE78I3B1YUy4L0NnLzPdsO5zLIWQ3hIS3bxIiHKO5D267UMj
	 yNxiMkg/FhgmesT3yPNT5irFK0IKpY/Qvr8guyPG2vgBvxNaTD0glZ8za337aqPEE6166
	 NE2mGsGI+j4Xrj7OLLHRJxnActym1gNMOfmgfjvj5JDKsafIQLqygsbE6dZdu8KPOoNy7
	 eQ43g4LcMVFfLxQ3Dcy6vXFu7lmX4H1c5CUR0dB7Znmo1c9vxa8K/CYD+R3WG6bCqWceE
	 Wdseq00NwgccmotQogJ4sDOvy4GFnpDJYSWktgnACxDyq+nY17t7A/HjPYzq/8zARJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiJvUZ0t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC5D606A324
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC5D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiJvUZ0t
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Bs4E939631
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 11:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rhZJTQk5uPz6hD+ml4xvZHd+
	5QMT5lyrZ9MZQ8vLiRI=; b=BdKy329LsKYTuvLmbku+TbGWXRbPDeuovkz2ezIs
	1cTcbvYJSibmjXdSX7T8YIKsM4OEC079SjQqoAaOqlObidgDhPWv/OHARZYgM2Yk
	cgqRNP11Eie/PSkl04FitH24CRHnavTRTOxCUBLc1uZn1pXoJ4E7EFFzjoFHvNOt
	NIaj/RJlQCzwQFkYVsN6NTEPFG6sp5KqifsD+ks6956jPCbnmthTedUiaeQa0/em
	Ev0XLtK9cL5y6lFZZpXEGYmDooaxRDun+G9j0CFOk+JtsdxWUdqkR5X0ssIRwcPi
	jTb9tELeGJIcZ+IHXAB0aU268tKfsRRPbA8tp7/kbWm49Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bgqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 11:34:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54af6c38092so21716801cf.0
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420873; x=1798025673; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
        b=kiJvUZ0tJpoS/WeFEewPDi+uzdcuDgoMZfZDVbb66regOHl3zPUifvO6JOSadvkYvV
         cNQQODYVIyQj+Cp7vkbzMozb/y+D+ymh9c4jkaqmjL/UCN+5MHNpShNbpl++p8uCEpxZ
         ycTSATxyTapNoNJXYhseWQHKnSFM9ar8N7bPBU1TIBCUXcLRbRVy74G+LbhpO0XAo2UE
         iCN4wLqQSitk78EipHoF6OcnPNntLFa5nXY8dBvHKZJx+Juv+Fd4CXJfsqsdSbZrXSsy
         TVKukA77rf5yDcu6aD00EPIawIJxrZ1/s9rBAQYZUzzgvu3GmsZ4LQupGalLAHJ2q/xi
         yEjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420873; x=1798025673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
        b=rR8uFG33fAWQCfXe/mvSKi4IHmChv8yvkPxSCl2Tidd1jkmWdZfsaQogtrFLaool4S
         EAQDq7cI+T6L4AwWUGzodO99jjDLGr4s7g8Fl1hBNkRVP8E65Ivev5emqv75VEIw/4v6
         zBfphtkk7us9xX5rGZmXMsLlL8ru5yeMMnjBF54mvWqgZ1bcJbwnb4l8WPzhPuJ/Uh8a
         ZIjxHUVO30qObcZ+p85QogHU9mMeKWL72vKWpo+FfKYPVCoHu0IuFyEYn2T8gZS6sa7j
         yi+KrXI+qEElCYSg4ktE/hgYNlvAF/YAsB0c2gABlT20VEL/nFxPJhiZXv9tUFpnBHr/
         Ew0g==
X-Forwarded-Encrypted: i=1; AL+hErHbopoXAAztLsuAbqQ6HbYSI6R+H2HELqSBLafNxI/YAWlVO2QAPrj3H7oGheLkv2qPudHarI4OVUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCPtm5EJvtCqfpT8q+1+qCUAhS6BO46TgsLVYsTsMfZX/apgUD
	1KigOyj/+B6BdX2sPcibkaECOB1v1mpNU8p7ijCMYverjfBj88rxJ4NqX9QszqYI9Kzelt5Mbmg
	9zyCOmbdVA3srTqU1THBokmVyglvD5gdi+e8oB7nuJJvyTnz5PlNVKqnTIIh9zCY=
X-Gm-Gg: AZFdTZdYfofPn4skuchuAbN9zXUTaQg8vJZjg5EFqhTkozIHLibSZPERlORT8kK6Ihm
	UbIuKQ1tXvOz6y/eX3b2dtOC/aWnl95S97BTgz1xaNUSWjb8TrTqPREyPMe99SPLQ+sLJdHYCKF
	eRvaOIIPWm7BptjWswIgReLIE396RTHTpSIlwkX5kY3btXm6pozqzb/cUyZC5lzH/PpW7y3YjWu
	+5iPKZpZVFMIqrx0jNa9BRXk8YCMlpXgbRmnIbruep+fW5Lhd3n1GU4xXT3+z57JT1jl18edktM
	l/Jvd+/qKCq3McuoniSJfBckgJpA63/hCVGuFbeWpuSNNtlLeSjA3q1FdxB7V/CoFnSB1tiILTF
	ROknvByApcDMGP3FiccB/QqIygwr7j06/rPeVOJoswyNKMN1iye6hhMhTcUIcjPahK+b+XyQOD0
	Q=
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id d75a77b69052e-5603fe44ec4mr27209651cf.29.1797420873045;
        Wed, 16 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id d75a77b69052e-5603fe44ec4mr27209021cf.29.1797420872321;
        Wed, 16 Dec 2026 03:34:32 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm115733105e9.3.2026.12.16.03.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:34:31 -0800 (PST)
Date: Wed, 16 Dec 2026 13:34:28 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <hc5lq2u7d3neekqstmbnqazblzfvlilelbckelaaebg3lwagvl@pv3gm5aawppp>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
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
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX8p4+/LYcX10O
 x1Oh4Pxtdux4Lqjg5WmbOvnC3U4zX85HBE+G3VDUGXQhu0IDBCICae5ob8EknVyWoeUk0fxKNJ/
 L5LHK8PW5LKCmQGpYho7pkamPm6yPVE=
X-Proofpoint-GUID: oWf1MXWKn56hUCYkNUrL8z4-C1GDm4kT
X-Proofpoint-ORIG-GUID: oWf1MXWKn56hUCYkNUrL8z4-C1GDm4kT
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22774a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RinT45Mr5fC8sfKEf8IA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX0NY06pFJ1mfZ
 um1f2j3GxPMkUmsF6n6r1BHLnEgLlmXGIMGkaNUD5ocQ+taPR9i/M0wXUfXa2FYjKu2F87gR9sb
 goQZnJyLFwngQBTlR5FqpaKXyHCtC7+1iLqevSk/Wrfb0e2DS8HLukhzMbj03gHvTb4Sszfr75t
 Wsxp7YIJPZl8giq0M18iuBI/SIvWTBiHCvK0NEnqkaRfshh05ZRgLlKb8Sd38D7vXlNbdIpdZkF
 o0OomRQ/qi5Pnt3vNgHrT6438hdg0ccbKAIxNRkEFfibLQUTZn+UuU8vgwBoJFwWV307ZbCuZKF
 8CnAAF5Rxyt5n7oO37K/0ve+tlWiLCXB7Bc1rIc1ABy3NCZS7ecNAMcqXcJMBsnrOGPIDhcBiXv
 9C5eaMdc30TB/SsjFv/zpbzjqvH0NIqkzIjKWX9IXgbG1JCV7zj6DZoBD+QHix4KZdTiZ82V8zV
 S9uWZ+ReHv619y4IFWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 26-12-16 10:07:39, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
> > On 26-12-15 19:00:36, Akhil P Oommen wrote:
> > > From: Taniya Das <taniya.das@oss.qualcomm.com>
> > > 
> > > Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> > > Kaanapali fallback compatible so the node is bound only by the
> > > Hawi-specific driver descriptor.
> > > 
> > > Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> > > Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> > > Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> > 
> > Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > 
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.

Really, register layout difference doesn't warant this fix then?

Or do you want a better explanation than just "register layout
difference" ?
