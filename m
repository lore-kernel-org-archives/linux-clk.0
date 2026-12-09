Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799579;
	b=a/gH2ZPf76AS9HE+PlSd+PluH6tugpVh265UVxdq6sVhk3tpJiHzyZJVkWBGEl25aFMN
	 fpWXHKj66te839dIUJmXpJYV63PIFpAjLFyr76PFjaly2OFiFLtrQD+ALZBswOqMmE2Dp
	 LMjxNJPz+I1eJbsDEl394f/Y4Ca6gd/vgYLJnTZ6TPXqGvV0vMupnlLihcwJRi2qqZQrS
	 ei0STZCvGoCDu1AXHbIWJsMTpLgmbNWAUeu7mKFML9NWfo1rf2wihlnMPcfQaSJwBA9gy
	 /EztXgOMYs+HuMczQSLpO8h1u4C1FBM4trMp6M0a3jwyxK1NjGCHxAIPOqI3Mw4pnqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
	b=S7ffofMLLscZtvN2To/dnQc6gstxVE2P2bztlZ8XjDSONuqWdteI+aGEtamIogdv03Ns
	 f986YMsO2Nsbichwu5Ivh+eSTymPtD/u0obJTX30kZ226XJjDs0c5rwWGHF0aq8DUb/QS
	 U/m+xjUdUvR/wyjOZceBJRe3rljIwD54pOPsRNtWqV1su9Eq0iKIw4+KRmChnLz0wg2qH
	 Z6eP29Yb1oWjyfMdl/Yzw23rMwYJLADRZiRmlylP2WlZSesDAX4E8RUX8sXKlqWAUQueR
	 lEtBwNtd+JGqwrRwfjyVRLTJSisXfcF/h+QK6g5cE+QWXzjcRgfZCN+/2glwgZ/qoVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jolvz4fP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0391606A33A
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 06:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0391606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jolvz4fP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xR2Q1092469
	for <linux-clk@vger.kernel.org>; Wed, 9 Dec 2026 06:59:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z+9fVhB51eyHI9BqN1m8f/z8
	TkS9wOGmOqDpTaISC9g=; b=ZpNFJOskouh6p3cLgSoS+PEP56ksc+ITUMh/dqBS
	sarx2dcr9hbKJLsAXDqWriQcwy2+qLtqCPACss81OHqDKASwQbXUc6Pz9iDv77lg
	GDgDquQ/ACTBMU31BoBMroJrC3FuLyfV0W5qS/PmF8VtrXUwfEbe7DF6BB5HaKDK
	tBaJXYbRpUWOMN7Glk6ZS/ptl+oUnbOYNh30+wX3W55Z1lMO0aZmu6ue2QaM3PXY
	kBdvx5T1jV7TtONmAVg5mqUK8nEAPdLx+IITUVpEVDyzdOQXKAFM25mY3q+8DbuA
	LPkh3oo9YAeUQJ+2ALPK3Z8ldaIEdESCfIl2xdq5xNIPgg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcgxd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:59:37 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so6576415ad.0
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 22:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799577; x=1797404377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=Jolvz4fPQjXm5eSZUe5mwUbnuSNQB0+L5F+7s82zx/40tMKq0R/Jc0wi+MrO+PbiFa
         9et2/B9Vtgnf3GR8g8jm4aIgRv0foWICNKVtTXD0vXuRZGO7e/xyMjw3fD4gRvAp2i6v
         Q6ve0W4SW3zHUukAbMKInE2RFrC6RjFfwCgyCSLldskh387Luj2mQI3y7HgykahBWw4T
         FfAbWrjjrmSqXr5f6aK7SndDRGOur4KBEPbcNCtT+Pe3lBzjkV4ic+NUoI1qwgxtAn1N
         m6KKIsqPBUqGQxGmX/uy0xg32SCXQGAqQtbMQYBcBequQKR3kJMS7gchEnOtcgkhuXWH
         m8XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799577; x=1797404377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=0tVDnhBIfeImRWNNTes8erbobc6UYuW5mLaq811j1zQP5tN8OYRmhk/Ne6K34WLhFq
         i7BopwQKrtzq2khtQSpumR1M2FF07XSV0s3ar07+/NA8e3Oqvkq064zDuq7FEoWK3F3X
         fe9M9iq/X2Q18UYaW1q0m85f8yPa2KPFXgiI7Z9ZTDp+pqWFizdLjj5TNWc3po0gZ4Ck
         9sOajyB7izJ4wdO1+KJH09uSSJU7yovodC8OpOhcX7rVImNCXoKlGAsCnRqoN1kYnRln
         sQGp2zyLppiw9x7lPc1qQGs8ntbJNbWM03lr25IiVaR2IPhHSsqdfHm2iiigceDfnmZg
         mgkQ==
X-Forwarded-Encrypted: i=1; AL+hErHsxR15adYV2MOlpCyZF2L9To5opJJJYXg0BrvKyP+Dg8yshxsPs+W/UDFE34Objl7vzSxWtNzNC80=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcT0eLNtD1NsDZyLVkN2nbnbt0h9hJtgZlYgdcpIxaL0x/wN7m
	ZfTqLoUolmgPKkBjUfGA5WrFfHJjR5oBayIqIUZuKmHIckFpJk7kQKNhDF8R/ELCi7ni2KiIX1F
	y5jaJNQL04pNMx9WUSVZhH52J3dC7ck+8dNO3sfrg0QBPb1sxEf8MwziR1Z4CRRA=
X-Gm-Gg: AZFdTZcpdGTBmJRTU2nB83+MeTLZNsL1qLDFS1QXVC5e6Mz7aIX2Zr+1G8Ae2m09D7E
	W0xelEoh+TGixvr0252SA2NgXjUFt7J/vJf5cZvQqXw97KPTTfONiP+9P/wjGiXGXt66gNbEaXD
	877uM5W65+oevMDLptLXxmT4q8H6PSGYZrFYbgtQ1Nu+u4wRlVq5LSmlRL9udFHji1dGPrz/AbV
	17z94aESUpj6QvDF7zbkhNnZqfEAqsZP3jIjF5mKn34McA788BLKi9vCKnZtD/Oxj4fY5OkeAIL
	2+sTmiwqM3JezXXQ652I7uvcMLlCvGnbw/uvBuqNq+/lglMOtXY7TX+3vsRRlE5L8wX6hey+3yS
	SGFe2TEX3HGQGUxkyyFvtbNQtWdcoB+fsvnxQ5PwyZ/LzrD174eE/DrbC0GwFxfBjyvF42byBYf
	p2XZbaBYa25vTx1g==
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685875ad.60.1796799576505;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685725ad.60.1796799576063;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm9287265ad.23.2026.12.08.22.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:59:35 -0800 (PST)
Date: Wed, 9 Dec 2026 14:59:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Message-ID: <axj8Tzw0zqHSzPX6@QCOM-aGQu4IUr3Y>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
 <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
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
In-Reply-To: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: sKmN0R3_Eql6cx0zKNJYo9fEm0uOSwYn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXzmIbvhYi+K2e
 d8iJtlQ5ujrUVyK4SWV4ymx9s/6h39SG+yumIC9GiW6tGGv01VKH0/Sgk555+eytHgQ1zD/nsXX
 F/8ENFLkGJm7rjSgKidsSglwjoFtyFw=
X-Proofpoint-GUID: sKmN0R3_Eql6cx0zKNJYo9fEm0uOSwYn
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18fc59 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=_6UmqAuYYrxgAQ3xH3IA:9 a=CjuIK1q_8ugA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX6vGVkmZHfGjb
 ryRPN1+UWePATnMmoVLZ3K2VKYzW8z8VDh2K+f5p/nN9+hmvGMEBdogLBv43+rFjpNV7XSPFuLS
 UJtzAfUSVgM/6PepmmeW1aax+sEDgwzNm9JSBcgvPX0KhBrhX146M1DEgpvvFscdcyNgNRJ1Fn8
 U0gJsCxr78E+yUXUwyqw0tJ3E1Ad7PPtM9iw6w0altPgD6tkDoHDxXYZJDVFeiBE0WtjSyaxBpv
 CzGZ3tjDLoSXulSa02wdNedCfKpu0tba3My8QDBRRoP5EqPGG5ByZZrFkBkeycgIRxDTINI59Cw
 ESZR2O2I7tvx5OkqUkH0HVLQ5D6u+4BUMuY3uiEBakcpYZPWv2E0h9TM9mBhGVs6q9RFLlviElM
 nathWKe0YgsHGyEFENSuWh2oe01LqKFr2EiEwUVxd4h4fzTQHpeNziabTpp8E2xjJPiPZltq/0e
 ijZEOwckWSM9WeZHsxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

On Wed, Dec 09, 2026 at 07:48:25AM +0100, Krzysztof Kozlowski wrote:
> On 09/12/2026 05:44, Taniya Das wrote:
> > Are you trying with the latest build combinations? The policy is
> > updated on the latest builds, so please give it a try.
> > 
> 
> 
> This was reported as of next, so it is latest build, unless you meant
> patches merged after that next release?

Taniya sent me a private message saying that I need to move to the latest
Meta build, and it helped. So there is firmware counterpart change
needed.

Shawn
