Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515219;
	b=nHdh8M7L9zLBDIpR3gekVt+0NVQtCXhmdbOW7g9ORPxd395KeonTmqaRcZD/GxvwllEm
	 kp12K17Eb32lhOley0Q/laM5VoniEsZG7uin1/8+CF94lwzTzVrJThYHu3Pp/1Pos4tZm
	 3id9rywYAKrYEFiNnC8HgGZGNObbDPNh9QoczY5dLkRg19TopHl3IQMa0C++jyagn+FCb
	 yTYKO2x+CColEnV1cApYZudAOUtGn66q4luHyFXcTcQZIJ+Smweseh8Pi3BTsN223RjlD
	 6ZrVOIeU342/Fp6TRCM/xQEg7ByaqXMniCK5q6jHJhE4hxCDDvPxm0kMx1yJQB3Ibig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
	b=0Qdc7K9l2o6jCqmz5D/IwqGGwppAoLHfpViDncA8aUx9ARB9UcaN75XC6Bb3fLHVebG3
	 N8VMN31A0XVoohCU9DisEaVXgeFDTqZNS/0mkQr41wznZHfac5IbehuonQ7F02lGeBZXs
	 oW2IrRKlpv7h8VFi8q0LYO01lUmag0gYsXxs2nF+IDvNJp4H30AdH6ruOiaRNMiwLVg4H
	 vNCyk4QSjGZgfkpjBKl9vcWaqOtwEt5OkgMal23st2XOvC+H808k+GIyGlhbXTJSVkeL3
	 yyCDIrm25IkjyyQdm3yPxgApbpm0E2HufY9wOLRQUuSrJfCveUzCx8lfUB1CQew+TaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anHufddX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eldwnJkU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CC7606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15CC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anHufddX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eldwnJkU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQdxk392465
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IR2LhO4BbSL3GcMIxE97E9F4
	Id0v3a8nvZTUheNf9cA=; b=anHufddXwe55o3SgVOCnS8/lbX6ITBcXW1IXTdlN
	7HxZBMXKQgnncc4RsQMk5ssQ6qbvHSIfzsVddygaD4uOFYprNTL4DiebLY+oyiDZ
	rFd4diUKPR7C4p7zVS/SPvPZYE7T7jhd84/yWbJbGsO3GaAy4Q4qZrCQjWAnqW9f
	8bjcKgyhEfFnb/Oth7Y5CDNySlEnS7erQOQul3zXr79GBshKJn+n8Wntda86zlwy
	NxpkB3F3wsBsRrY6qQ2H/csj3nqN30htynOzsJqdx7O8BTf+uIVo5bjBJRa2qJfS
	QJ1dqhfx+HJu+6KKx1AIERcMyxBoajAfrkVuHO2z/+SluQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrqd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f040f23d0dso241655e0c.2
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515217; x=1798120017; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
        b=eldwnJkUEi/ABy+acPvyWt7aGzcdyiDHHGwUD7sNX54E1gZfhlFGCE8U9B8Tq9I38K
         xSrjJXLd7PCTq7OD7P2wmwHSDJzrnVSvMcFB3boDjxNICx2mnSC9rP0pC+mLmvn39yj8
         kYk/awEulWhJJw7t7PuZ75puWp/NVh4ASwPQvdoAHUiXIMxD364PkgQsSXNjjHmRONXH
         floddYZMv6hNIJDaDA9nFp8O2bk8L6Ogo7pQ4u19gGOGMgrcd16iHtZhrYg4SMzHZsjZ
         aXCW2lCe97mXxF+DKbmRedVaz4CHpeaOAwbGAXcVFbULrbkMknRF6rochc2jrHAVjcGR
         4R6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515217; x=1798120017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
        b=ILBXf+k7D03foj2Jw4ZWVvmlNpF0Bqp90yQj62hgk0zz1SfoeqMflY24EDoG6VG4KD
         WbExNIeJqzT/jlP228WpVqqteeqE9Q7gfyIjwNubcExWc3xPyOci6cbrKlstnFx/Ru+h
         l9mD2howCjDXeGU54Wk0sl1sRwloOIbo4tNdkml6hvsrRmOLPjwUkszbp1ydeNNqhXfb
         cdYZKOz98V17P2vN4w6KjRvAjWy9AolOvah+G9y0NhVPeOIVyyZzqkOMTLuulXK9VCAR
         ML5+Kgnp8jTPSodWHeIysd2yk05VFflST3uIzeVAFoEUwSbeZ0YMe9s1ZtMJbnIla8qv
         s3zg==
X-Forwarded-Encrypted: i=1; AL+hErHyyK2xPRpjVi4bX8mLpWpcfCm5o6qGZ8AYK8bp7tGBkxQO26DEoDfDkriXBKILOYN952HmP1alCRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUml8G5+8Fs9971DXcoiE9X0Itr5vRGpAsWyDLSS0Ue4Pu3LHl
	FJj05sXmrhPEL+TJoURxm0Q6K1qskeqHKx7uIlXgPirrVWxrpuzpEb6HXzziZ8T3jSF3onqFMJG
	WP/KVDH1mkA0Ne/9vhvZ89qqQQmCC73KVSOtpyhz+lXMbV0SJY6MJ5zRhd6KU864=
X-Gm-Gg: AZFdTZcxa/dzMp/tQvAjRBZzPyNRPf3GqLYcKbZWrdz+argzHD2lOB73CODIwsY9VQ4
	G0/ew5pmZXo2SRpEE+teSKTpWRO/ie2ADLnjHGIVTcxm4NBT38XiaJJmCROyshQyELlgd6p0Hoy
	UaAcJzdjBB739sNkZz1rnswPZmnxEJZ6tDTN4G+gaXD1A3cLdjzKmLEsfiLdHnsM9xpRXrCptR8
	px4fqMPh+KQ31EuXmzfHGlPVp0eKdJeGtBQKk02nec+x8hMi4+WUYXEkVREd2QEtW5dlxP9Z3+V
	slpk3CkJXwJTHvdnxu9XWxkSvYGn5ftxDUp1yBy8k219lJnIMvPAXBEVQ0PfUB+94WmFJ3twJw8
	gfMxWpfoEVVc8GJmM3QTRT01yf4K+QoB3vZBcT0GIk9UDYzAvjCv9qFdUs+dsUZSmnj/i/a21bx
	M0
X-Received: by 2002:a05:6122:885:b0:5f1:a8e8:8d37 with SMTP id 71dfb90a1353d-5f1bfb6b13fmr508605e0c.14.1797515217239;
        Thu, 17 Dec 2026 05:46:57 -0800 (PST)
X-Received: by 2002:a05:6122:885:b0:5f1:a8e8:8d37 with SMTP id 71dfb90a1353d-5f1bfb6b13fmr508529e0c.14.1797515216588;
        Thu, 17 Dec 2026 05:46:56 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm13067555f8f.22.2026.12.17.05.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:55 -0800 (PST)
Date: Thu, 17 Dec 2026 15:46:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
Message-ID: <kw67up76m4ue2co3254wotfo5vwfq7qsod77zojhfdlnebukv3@klpqmjbpfprj>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX5XHGbxmebd0C
 eaVuC9KMP9DUgYuQUMVDmsrHINXPn9UlfAOpQ6Q5XEs5g/bulUN0NAcfBJaU6nqUxps+o3cPamy
 pBf9CPsW6J3bgND0UTiizLNPPqjJBwc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2cAqIzab8YaC
 Oy+M94G1JtEuLVf60C3k9LaLxRbUfH47vqhEqZHtHHv6DjtVXzLtszwLsm3gcynuGNtG9bJo4jt
 CYGINq2RCywaAgXcc/Jyl655Lq0EdZBMGTM4cNBpSttzEgoAroxneRztivYE1kYo74iXFTY/lKP
 N3Hmkb6sOjcDSdr4OF5ubj5In9ufJnR4sHz91+2TrBxXs6t6inkrwvuB+dC3GACBgAZ/QBY1XXl
 boZY4yjlns+Wyp21UghIwtlU62VcXNA7s5VRHys4dh0vyuq6or5+uqN9dEvUdqymaqYl2iXhSIj
 k1skqhxQa30PSPMxTs3Dd1yzZDOeQ3YdrehaJ8JuSvEWHN2AqUj6y3sznN0025CNBH7NaV1Kxdt
 Z7+4q/LfWSa+PevzCCacHwEy0oD0I5w5srKYQ2H+xG8zIvFbn4//bBD4f5C+i9olrF9SFoidViR
 ZwlofibWzqeODSX4FDQ==
X-Proofpoint-GUID: FHqwYEKv5dJvMIujPx7qCzoJafXdXiH-
X-Proofpoint-ORIG-GUID: FHqwYEKv5dJvMIujPx7qCzoJafXdXiH-
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23e7d2 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=d0-ro9qWe17rWg8CTgsA:9 a=CjuIK1q_8ugA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:10, Taniya Das wrote:
> The graphics GX power domain controller on the Qualcomm Seca SoC is
> register compatible with the Kaanapali GX power domain controller and
> exposes only the GX GDSC, with no SoC-specific differences. Add the
> Seca compatible to the match table so the shared driver binds to it.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
