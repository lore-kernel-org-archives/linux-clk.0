Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902093;
	b=5ABNTn+6h9KPYVW47+WV8a3fsBEi2eHqCDQ8pJXF65LNlH9V5h5DtekU23AEXXfAjdbw
	 nwSRBz/RaFBTNQB+bobCUVKMfBjo7OrgQRx5cq0VMRN5mI6X/aeqH3HZDo6za1cwBvGE9
	 NXUqd9EXVIMhW7k7fsxtN8ZAYk6h0Mjz7esMoNRjh7TZuUJ+IPwHX2kGGcXUnTgU35Myq
	 u3Rql4EraMU5ro0Qk6CfL9nv+g3I2bNxwbl8wzCiVq4ix6ZeGOkQoxPq9GOOiJbKI8cxB
	 ijG60oUNS46Ddjus1osQYvoxeHzM9XTZUcySCBTdV5KmsvQcgM1enF5X2tlB0WVRp3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i702wbKn9a1KmL355kphdtQYsJj2KE6rplBv02vFTAw=;
	b=Ta6HjfUZbioacDo05mKPKY9OvgfggTEODPersupH3UOiOK5jFLjqd3ToKMcY08o9gLcq
	 wzCvBabRiowrTtwMVsvBcfrhpPEtMG5OHJr8Ee12yd6pryCGPNao+1X5vYfp/633vQNT9
	 igNVXCytKoX3d8NHAUSISUBjWNHUuGSFDNaGC+uNDChxl9vpz/1sz4H9Zi9xa2AnQokrc
	 7oyGk4eIbDl+Eh75py+tYLxn/nt9GtUWrQGQ54won4mYp36Vph2Kls0y8ISoaJGY0viF7
	 eJigRwAPOy+JFD6OX8a4TXlcl3lGrV8XwxcRXJXpOB5/ROBp9MxJwQ/oNuZWmuetyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EobLODYX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WahPO3Hg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761D7606A325
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 11:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761D7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EobLODYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WahPO3Hg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJIID2667661
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 11:28:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i702wbKn9a1KmL355kphdtQYsJj2KE6rplBv02vFTAw=; b=EobLODYXiaiy1xs5
	xOkxQQfvDU8iHCRwxfONwjBxDJioOplGhA2niSUWQLC7lBW1Aa8bFle6QfaQPzba
	JG4TXswilPS8tRcf5jlgewxHplpOIxon9KTZeCUv7XfN61cyLD0mxOyU8T/456ue
	Ws/fcelIpv5+tNgYucFjejCnkuM7T5mvAejNOe7KAeTgcybUMCT0KQt0SXgApLBp
	WWuXIUSofK0G0lANHRdMzTIRIXWqGga51g7/hE2+TF68QzuWGsP7AOkBibRNpkf7
	fNmEdtdru+nOWYkFwa68cTTS65GKEUSRqwLUHUJ6Ue+wJ/kHzL2Yn/UlBmT6mMTh
	NmV9iw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s079c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 11:28:12 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c4997063aso3717071cf.2
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 03:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902091; x=1797506891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i702wbKn9a1KmL355kphdtQYsJj2KE6rplBv02vFTAw=;
        b=WahPO3Hg4gcjz8dPeuVrqWjb73RcTxYKlKDpPH+/DyAMfrsKka5NJuCTLmXhdYYLOy
         iHMFxhtzwbVCGWsX2IRvb2RodaLSe2+g3zknpxXaViP720FRXGphQET7A+hYVFkTVfCu
         f45Tsk7NariybTroUoIkmWd4GSzEbhborEapQImt7+I0Nav5Q03nhstPBx80h+UXdCC4
         VyT3qkpU09TSosXFgVv+biDSCIfmMELXzqVtS202q/gHlpXIsr5xxptc5bPOTbwqaHod
         rFxpWlOdP1fqiIj3VZgKe5tNDtkSy+SQr+ens+qOXOr0HQC++kakbQ4Jf/VR27PC8m0E
         Hw+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902091; x=1797506891;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i702wbKn9a1KmL355kphdtQYsJj2KE6rplBv02vFTAw=;
        b=JtB7kAt2pZPl0ylSbToQSMmfb6U9KqWfMCMBgqJDBMyhZugDNEl4sPw74FwPapKpFl
         WxW4XmZXfLMewhU6a0TPrsTb6lC49A9z6AlawRg+CmtzqYSYoPlp9pQmrSOcguQkdcFc
         5G5Z2Q+caOHuBcmRdZuXSk0+kb4F/VmbfXbhyQJZj2kwhb4QKkxkGK1P238RbTTUfT7z
         XF/yxt+60H2A7iWO+IAUmgtrxHhMtbQq7xprmvzeh3br4yA7GqaLYyR3uNrbrtphLteg
         L6/UwGkyc+LKs3EtpgJK8WHcMZr1k1WYlPReWXrZXVDdhuWzUkEYlJs1idikyCZzaj7/
         LfJQ==
X-Forwarded-Encrypted: i=1; AL+hErFGq99Xq5xZBOQ2gZEIuhiUv55qihKbjMLxw0RrubHEgUidlxps7nWFs8gyzz/kQL62GkEdejQY6Xc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NsUddHsNuD4JHHX1nD68xC0vPvMytk/jpp8DNwVp1tn4cs1Tb
	3qwdDozny8w9F5x/rokU8DOd+2lekQCCbsHA32Z16UWYDTaDgRBGKaOqwu/x7sLCnCqFJJ3V5AV
	cdbip0m3vo8WgIr7gNeNMn4h63fbizamTbV+N719lEn8rAWo7x2gv9Yiw8vgY+1t2Nf1Da5k=
X-Gm-Gg: AZFdTZd2oqMICjLQbxVog9fdI5uNAHWJydsShAwR3i8YJczueQxwVKLV0zRalnbCIF4
	4Ts2QlRMiEgn2ZnANFEwU3u3aEp0QHu3osSx8v8Sn9ZLsJZJlC3b4LL8Q6GaZmBXwrgUenfcuAm
	WuXjbzvNpAs7SGKXr3ea2Zx4TFYtIm8QdHrPGreuC8PufH6XpuYqEEkaX3Sw+R9naaMxwAItjjM
	wAMuqw6AjzNbnIoCGIZFUQxAMmeUyQkCGxEfmrg4ZZKUzJjNZs6JSKFfFRoHZiM9aPEeYxznHaf
	1FkoKITAtYswLN+kogdVtEwadOW4EOON/4jm5rWgjefKPppKJeGcQK82CeakRupM3RzGqrMSqB3
	6fEV1V8m5V+79ZwHULE+CbOZvUk4MXw+bIiMCP9B7S1UseZR/3L+GjkmnwFNxL19TggaZDFk=
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr59156391cf.4.1796902091509;
        Thu, 10 Dec 2026 03:28:11 -0800 (PST)
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr59156111cf.4.1796902090995;
        Thu, 10 Dec 2026 03:28:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70d5sm176800066b.23.2026.12.10.03.28.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:28:10 -0800 (PST)
Message-ID: <04d8ffc7-8fea-4897-9f2d-fdf61b5ee998@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:28:08 +0100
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
Subject: Re: [PATCH v2 1/2] clk: send abort notifications when a parent change
 is vetoed
To: James Hilliard <james.hilliard1@gmail.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Brian Masney <masneyb@kernel.org>, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
 <20261210-submit-clk-parent-abort-v1-v2-1-5f2e80614941@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-submit-clk-parent-abort-v1-v2-1-5f2e80614941@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX1Nrg25z5EBhb
 B2/+gg7LwEXSq/IjdLNW1cqc9ZOdwzBwVsej/JCyJu9PnVNQCdmZb42ApVSM2IJC8YITUEP+N+Y
 YIJ1c4CFYRNAKU1vFP66mS4jOqLNrZQUSCzL3QXpMhQn3ka6mBZefB2UP/hRI6+ka0BeZopjG/w
 1tR0+5Xsr5LlVxDupefdNae1quYiyf5HVBalOb3wU2PecnSGRwFe8DBnkE7GgSICmh0UhL9CZ6Y
 6GFZuFp+WPxcQ1wHafYepMrUIQ3mAah9bHEXPQrhmnGM6cBGiRhazmUIVGUL82lELKmGWJkw0rY
 YL4YVx79fo6zn7HnaGnxiLF0OLq9ftrnI/avq2VhU27GoFCK5tnI0z/fWFh5w7R2KJ4Evl76jKL
 3O3uCJkvpAMLuKTYANb8VZzG0DNTDjfY1G6kEaBiMtJ8/AyJLblkmpk/V6UWOD//uMorDh8meF2
 8ggmpqfT/l0EeeljGUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8RVIudjvrDE0
 HX581gaoa8j0etMbxMNNhdzZLjn4G4/olXvfLW0IWpKDwcG1ZoZiCeV5drGlvZDDXPb33JcXre5
 nZOFIndSdBNKGijU+pfFP0fJn58DrVM=
X-Proofpoint-ORIG-GUID: Cu3n_oScR4980OniQM2NWsPFPzqsf2xg
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a8ccc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=wI8X8pGnlX3JfDpDBf8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: Cu3n_oScR4980OniQM2NWsPFPzqsf2xg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On 12/10/26 11:42 AM, James Hilliard wrote:
> When a PRE_RATE_CHANGE notifier rejects a new parent,
> clk_core_set_parent_nolock() returns without sending
> ABORT_RATE_CHANGE. Notifiers that accepted the change before the veto
> are never told that it was cancelled, so their preparations stay in
> place. For example, the Tegra PMC notifier keeps powergates_lock held,
> and the xilinx_uartps notifier leaves the UART transmitter and receiver
> disabled. The caller also receives the positive notifier return value
> instead of a negative errno.
> 
> __clk_speculate_rates() also stops walking the subtree at the first
> veto, so the notifiers it has not reached yet never see
> PRE_RATE_CHANGE. Sending ABORT_RATE_CHANGE to the whole subtree would
> reach them without a matching PRE_RATE_CHANGE.
> 
> Notify the whole subtree before checking for a veto, as
> clk_core_set_rate_nolock() does for a rate change. After a veto, walk
> the subtree again with ABORT_RATE_CHANGE and the same old and new
> rates, then return -EBUSY. Every notifier told about the change can
> then undo its preparations. No rate is recalculated, so the cached and
> requested rates are left unchanged.
> 
> Fixes: b2476490ef11 ("clk: introduce the common clock framework")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Sashiko has a number of concerns regarding both patches

Konrad
