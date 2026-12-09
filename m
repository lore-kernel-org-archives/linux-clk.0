Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819431;
	b=laWrM8m6RyDDbuncAOHip95PJzwux93lPAckLIxJirSN4R5uCZuBIOCkYoBq+NARq2Ac
	 Z61VO8fhnNP2z/7xo8ZCxv+9OWwuySawjvKoI5/AXmtyDC6rtzdC0gqYs58QEUnu2ezoz
	 kg4/YbD6aq3D+2iB8EGTiwRTj/z5Q8MtVlYo52Ox/KzSh1aNjusuFbbiaPLrWMOeA2OS8
	 FD806wIZ2vx7etWKG2g4F92QvyRNlc32f9ay1MDWmX+P6jwPJodLK107d4O9wD+jQC3kI
	 S9shnPP7EFsiePINdpaKqsqUDd0C8hJ7jDI8q4+bWLLss/bU7oaWXmZuu6noK3+4i4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819431;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sb0QuyTsom/jxYR98OLng8KvkFpKPSHIHQKtAFZNREI=;
	b=LfVQ39fp46CYFBZTlbpRvVDD7uTZsjx7GV7J/pfqoKl8HrajUyYWe6yWkd2j3JbbbHB1
	 3NtKw3n5EYAsoECIwTH6z1qyKT80SpaTweWPy51EUa4z7qXuoghxgngmXeOrYKXJ8mmMK
	 NkRdEXx4yxgZ6+V0lfWZYZCKBTyBbGI4OH1JOtl0sg7dMVV/S7mIS80yRKogeQOrBuiDP
	 i8NAtMkSssAlddEvU7x08FbF1A/4ErJ1ZZfnAo54gu6N/1fKhoNR68ftlF5bPyVcrF2oQ
	 TUlCfrkVQs3d0pj+iaXz5zND5fnZ9C4ryM9IMSeMzaQocLwSy7ujdqIcqXdWtBLC4Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=cX+ij51p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.41
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011041.outbound.protection.outlook.com [52.101.65.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE72606A31D;
	Wed,  9 Dec 2026 12:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=cX+ij51p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZElm6wDXLCKNkNCa80g5rmbAJcB40UxEWgiwWM6GCBJvOtZGQCc2Y7ONR8I3HEQTp9odDoz69lrjYOZ1dNwOGkk4XXV4Kttou4+vX+rr0Q0fhLEIGcs8oGjYuSMG4ya91Dw2ecVSHkHukQTB6dvcxcSo19tH5tlJNHuZixSXIxG+6/jSbc0RWZEbuClXKVLi0oZrDs6NDIa6Eb9znGT5uqLlqbIJ6QtbWWhpaV1Soq4BX5OyQJWE32Iz9Dg4RoKQ4qdgUSNXf9rPSQkkYhlPsSbUboBok5i1IMW4NYBNbKJP2uRZ/0/VBl/ZzDKLg6EIZ1dbqjNfjsG/nVYkmCn+zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sb0QuyTsom/jxYR98OLng8KvkFpKPSHIHQKtAFZNREI=;
 b=lrIEiVeBTCr804FIveOmGEf0PGSu+EuJ/skKp2IycTsqc/PPYpwdqqbYchZ9JSlyivc/9XtZgCnelACfJIyR3x2O8UjEp+0RgWpoOIMbwsXdvSmEzzMcwKeLaSHRZJd6fmOHsk2AP0IpIgCfxNTkuYgm+ECViaxJpq2c1EWQAJzYIHjy25jEIEOUkw3VYm3bZAMN04oRaSRtKaRzUD1EIEH3FNfM96kxHsrSSQwqF9iP0+WLVbUFWg2LNejCtX0Gt/haJ08DYOx2FyX/Y9lskwMvG2PUrMniaJZIFOJgsomd9Jmq46ESxPJ01b406ryMv/6zXqGTW0lxhvcQERU/nA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=amarulasolutions.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sb0QuyTsom/jxYR98OLng8KvkFpKPSHIHQKtAFZNREI=;
 b=cX+ij51p0Ag+VYwhsEXYkJ9/wbnkB1Djt+COACWYc9GjD79LxDMEhWKQn3mBduAQQ9LgIvhUY7xuatEQsDCQUMHcCBJ3JV8FE1Dsinrv16VkvzBjJ+xIQs+PNtpBSIO3UbBQVlDjz/PzUjMyGSWDw9Lmi2UE8Ic5P2xtFWSydFCejWtLiERBw+/lR6xzQ+9G4Xzv4EeHmfzDrNVbbS6dzVJI/OE0WBuXMcejhBj/oGxW2yJzsq8YkkshHytmrdHxXkLbAsb83nyEbNg4t+kNo7gLnBjq6w1ZKqdaUDWdJMVwqNkm+EbQrljWqNaS5w+BYLWepdqvCOaDufJfjBTfkw==
Received: from PAZP264CA0047.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1fc::13)
 by DBAPR10MB4025.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:1cd::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 12:30:25 +0000
Received: from MI3PEPF0000848D.eurprd03.prod.outlook.com
 (2603:10a6:102:1fc:cafe::43) by PAZP264CA0047.outlook.office365.com
 (2603:10a6:102:1fc::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:30:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000848D.mail.protection.outlook.com (10.167.240.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 12:30:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 13:31:34 +0100
Received: from [10.252.16.207] (10.252.16.207) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 13:30:22 +0100
Message-ID: <44dae7c2-fdf2-4b88-b4ed-bdf610e4fef8@foss.st.com>
Date: Wed, 9 Dec 2026 13:30:22 +0100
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
Subject: Re: [PATCH v6 0/5] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
CC: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>, <linux-clk@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Brian Masney
	<masneyb@kernel.org>, Amelie Delaunay <amelie.delaunay@foss.st.com>
References: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
 <CABGWkvr87PqUAgP=XZB5tZVQT6fVhfNn0v1KZP7vPRyHxRzwuQ@mail.gmail.com>
Content-Language: en-US
From: Gabriel FERNANDEZ <gabriel.fernandez@foss.st.com>
In-Reply-To: <CABGWkvr87PqUAgP=XZB5tZVQT6fVhfNn0v1KZP7vPRyHxRzwuQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848D:EE_|DBAPR10MB4025:EE_
X-MS-Office365-Filtering-Correlation-Id: 5602013d-c076-4bde-08c9-08df55f03307
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|1800799024|23010399003|5023799004|56012099006|11063799006|4143699003|261009221227099003|261009223027099003|3023799007|13003099007|18002099003|22082099003|260925021311599003|260925021911599003|261022105027099003|260925022911599003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FoJ9wyfTj3yT8JdElvRRcCSsKczZCTZcKX+pcEu9LQbkXAf1zweHAQAK+pVh/bI8fL6Z758viI+gdTNgMYQacnvnF7X6Kiq9AF6HX5UCJf1vGm518WyPMm+mmtzkFc0uJZD4pfZDVyQO+aQ6Ylf/u1W6PPukoEKnDHVk6ptn1QYJT2mjYw2wiaZIc1esU/YOT87GJBK1BUJRW9Q2dof7WO1ZVEk2zuPrBjTsVdjAaJrmPy0ZJ+aBwIBFMopPcPaXbe1/BZdCbX2osQxqE7XtqfXuwRW85Qf5J3AU+eZ6hm79u4Gob/oFVP1Dm0NJe3Ms4nvJCCIpU/fWnGaE/87wKFaltZSI26WvyMmVqAbin7faQgZ21lJm4b2AR0XGBPEcqLecV2RH1Wo1sBufLXshKzx37B9SVZqEcGVuPC4HZ8+COoWZV9ky6+qhLb0fDgK5+XphLbbezt/uaHFWO9zeEoycfEM9Z+Nxsmn2FADLSAu2gkEl8rkpreaX4yFS0oAOETcKanzco/HCTKMyOyLKUzQUS13Om4BaZOc9V54T7kzP1WRT4VCjF57eB4OpmfHAnpLXVErNbbn1Dbkjb+N537tjvDnNvOUGP4KLvxjC76VEPhs0meZqEeaaZKR8vFFuqnq32nPaGXdzt1g/8QVwTQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(1800799024)(23010399003)(5023799004)(56012099006)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(261022105027099003)(260925022911599003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PxFp+VB4R+mxzktoKH8ifdSmo4Hjoov/ohlonEMP9Yu1Yrl7KVpLw4JDrjmRIjVE1gYYzkmlve/z9e5ohEhAfBVM6TohMSjMOfRim1mIQvqAGldmK2GwU0MVvp7a83rPr4jyp01acbpScQZHtC2CkHsI78YpJ2jeJ8Fq+FH/pcY/ZwqX7Kig+PCxnft/Rrg0A5dh76WildncN89JDIKNS0kt0oURshDlUL+D/MBGnCu7/DkoRIh7422P3qsGYIHbu39zbuXEGH0+e1Z+UwfFnzOelijSUUeJPgIJ0tfJ650I10asZ6dL9MqR7A7/FgHP1XF+vYcFnkR2jvNpySm7CwHeAHl5jauAY04X0ailXd/r7l+JDuJ/DJE467QOJkpoANxYbnoeEgOMcLprwmxRYd7/oB/nucALm1ymA/KMeAUHtfmdz2UPUciAqyKXTmPt
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:30:24.6062
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5602013d-c076-4bde-08c9-08df55f03307
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848D.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR10MB4025

Hi Dario,

On 12/7/26 11:39, Dario Binacchi wrote:
> Hi Gabriel,
>
> On Thu, Dec 3, 2026 at 6:12 PM Gabriel Fernandez
> <gabriel.fernandez@foss.st.com> wrote:
>> On STM32MP23x and STM32MP25x, the LTDC pixel clock is selected in the
>> SYSCFG DISPLAYCLKCR register among the LTDC kernel clock (RGB output),
>> the LVDS PHY pixel clock (reset value) and the DSI PHY byte lane clock.
>> The SYSCFG node is already described as the provider of this clock, used
>> as the LTDC "ref" clock, but no driver registers it, so the RGB output
>> can't be used.
>>
>> This series adds a clock driver for this mux. It is based on the RFC
>> sent by Dario [1] and on the driver delivered in the ST downstream
>> kernel.
>>
>> The SYSCFG node remains the clock provider ('#clock-cells = <0>'), and
>> the inputs of the mux are described by its "clocks" property. They are
>> only described on STM32MP235 and STM32MP255, which have the LVDS and the
>> DSI and whose LTDC uses this clock, with new SoC specific SYSCFG
>> compatibles. As the SYSCFG node is bound to the STM32MP2 SYSCFG driver,
>> the clock driver is an auxiliary driver, whose device is created by the
>> SYSCFG driver. The LTDC "ref" clock is left unchanged.
>>
>> As the SYSCFG node is a syscon, the syscon core attaches its first
>> clock to the SYSCFG regmap, i.e. the LTDC kernel clock on STM32MP235 and
>> STM32MP255: this clock is kept prepared, with its parents, and enabled
>> around each register access. The SYSCFG registers don't need it, but
>> this has no functional impact. The LTDC kernel clock is listed first as
>> it is always provided by the RCC, while the LVDS may be disabled, which
>> would defer all the SYSCFG users.
> It has a functional impact on the Engicam MicroGEA-STM32MP257D-RMM,
> which is in mainline with its LVDS display overlay. When U-Boot leaves
> the display on, v6 hangs the board at every boot. The hang is silent
> and comes right after the first SYSCFG accesses, 1.36 s after the
> kernel starts. Each access leaves the LTDC gate off and the next one
> switches it on again, while the LTDC is scanning out.I get the same
> hang at the U-Boot prompt, without Linux, with raw RCC writes that
> switch the gate off, on and off again. It looks related to ES0598
> 2.10.1, with the clock gate instead of LTDCEN.
Thanks a lot for testing the series on both the RMM and the EV1, and
for the detailed analysis.

There is one thing I don't understand, though. When U-Boot leaves the
display on, I suppose it enables the simple-framebuffer node, which
lists CK_BUS_LTDC and CK_KER_LTDC on the RMM. simpledrm enables these
clocks at probe, and as both share GATE_LTDC, whose users are counted
in clk-stm32-core.c, the clk_enable()/clk_disable() done by the regmap
around each SYSCFG access should not switch the gate off anymore once
simpledrm has probed.

So I would expect the gate to be switched off only by the SYSCFG
accesses done before simpledrm takes its clocks. Is it what happens on
your board, e.g. simpledrm being deferred by its lcd-supply, or built
as a module? Or is the gate switched off even after simpledrm has
probed?

>
> The STM32MP257F-EV1 with the same software does not hang, so you will
> probably not see it on the ST boards. I do not know why yet. I suspect
> the memory. The RMM has an LPDDR4 with a 16-bit data bus (half bus
> width in the DDR controller), the EV1 a DDR4 with a 32-bit one, and on
> the RMM the system dies at the first heavy DDR access after the gate
> was switched. It is not proven.
>
>> v3 avoided this by registering the SYSCFG regmap from the SYSCFG
>> driver, but the syscon users could create it before, all the more as
>> fw_devlink defers the SYSCFG probe until its clocks are available. As
>> doing it reliably would require an early initcall, this patch is
>> dropped. Please let me know if you would prefer this approach.
> Yes, because of the hang above. With the regmap registered by the
> SYSCFG driver on top of v6, so without the clock, the RMM booted more
> than 200 times with the display left on by U-Boot.
Thanks, that's a useful result anyway: the SYSCFG registers don't need
this clock, and attaching it to the regmap is fragile. So if Brian
agrees, I will bring back the approach of v3 [1] in the next version:
the STM32MP2 SYSCFG driver registers a regmap without clock, so that
the syscon core doesn't attach the LTDC kernel clock to it.

Unlike v3, the regmap would be registered from a postcore_initcall
rather than from the probe, so that it is in place before any syscon
user can look it up, the SYSCFG probe being deferred by fw_devlink
until its clocks are available. The driver then needs to be built-in.

Brian, would that be fine with you?

[1] 
https://lore.kernel.org/all/20261118-ups_mp25_clk_syscfg-v3-2-935de791a4ce@foss.st.com/

Best regards,

Gabriel


> Thanks and regards,
> Dario
>
>> Changes compared to the RFC [1]:
>> - parents described by clocks/clock-names instead of global names
>> - auxiliary device created on STM32MP23x too
>> - SoC devicetrees updated, Engicam board patches dropped
>>
>> [1] https://lore.kernel.org/all/20261028135915.2665857-1-dario.binacchi@amarulasolutions.com/
>>
>> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
>> ---
>> Changes in v6:
>> - soc: st: stm32mp2-syscfg: return dev_err_probe() when
>>    devm_of_platform_populate() fails (Amelie)
>> - soc: st: stm32mp2-syscfg, arm64: dts: st: add Amelie's Reviewed-by
>>    on patches 3 to 5
>> - Link to v5: https://lore.kernel.org/r/20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com
>>
>> Changes in v5:
>> - soc: st: stm32mp2-syscfg: create the clock auxiliary device only if
>>    the SYSCFG node has a "clocks" property, i.e. on STM32MP235 and
>>    STM32MP255. Otherwise the mux would be registered without any parent on
>>    the other SoCs, and with the existing devicetrees which don't describe
>>    its inputs
>> - dt-bindings: arm: stm32: add Krzysztof's Reviewed-by
>> - Link to v4: https://lore.kernel.org/r/20261124-ups_mp25_clk_syscfg-v4-0-894d95dffec4@foss.st.com
>>
>> Changes in v4:
>> - Describe the mux inputs only on STM32MP235 and STM32MP255, whose LTDC
>>    uses the SYSCFG clock, and make them fixed for each compatible instead
>>    of a variable minItems list (Krzysztof): add the "st,stm32mp235-syscfg"
>>    and "st,stm32mp255-syscfg" compatibles, the family ones being shared
>>    with the SoCs which don't have this mux
>> - dt-bindings: arm: stm32: drop Krzysztof's Reviewed-by from v3, as the
>>    binding changed substantially (minItems removed, SoC-specific
>>    compatibles added); it needs a new review
>> - Drop "soc: st: stm32mp2-syscfg: register the syscon regmap": the
>>    syscon users could create the SYSCFG regmap before the SYSCFG driver
>>    probes, and the regmap was leaked or left registered on errors
>>    (Sashiko). The syscon core thus attaches the LTDC kernel clock to the
>>    SYSCFG regmap, see above
>> - soc: st: stm32mp2-syscfg: add my missing Signed-off-by to the patch
>>    from Dario (Sashiko)
>> - Link to v3: https://lore.kernel.org/r/20261118-ups_mp25_clk_syscfg-v3-0-935de791a4ce@foss.st.com
>>
>> Changes in v3:
>> - Drop the clock-controller sub-node, its binding and the dt-bindings
>>    header: describe the mux inputs in the SYSCFG node, which remains the
>>    clock provider with '#clock-cells = <0>' (Krzysztof, Conor)
>> - Keep '#clock-cells' in the SoC devicetrees and the SYSCFG node as LTDC
>>    "ref" clock, not to break the existing users (Krzysztof)
>> - Make the clock driver an auxiliary driver, whose device is created by
>>    the STM32MP2 SYSCFG driver (RFC patch 3/4 from Dario)
>> - New patch: create the SYSCFG regmap in the STM32MP2 SYSCFG driver, so
>>    that the syscon core doesn't attach the LTDC kernel clock to it
>> - clk driver: depend on SOC_STM32MP2 || COMPILE_TEST, check the
>>    regmap_read() return value, drop the redundant CLK_SET_RATE_NO_REPARENT
>>    flag, fix the copyright year and the order of the local variables
>>    (Brian). The of_get_parent() change doesn't apply anymore, the driver
>>    using the SYSCFG node directly
>> - clk driver: drop <linux/mod_devicetable.h> (Uwe)
>> - Link to v2: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v2-0-624559bb8ec7@foss.st.com
>>
>> Changes in v2:
>> - Deprecate the '#clock-cells' property of the SYSCFG node and remove it
>>    from the SoC devicetrees, the clock-controller sub-node being the only
>>    provider of the LTDC pixel clock (Sashiko)
>> - Explain why the mux needs a sub-node: its inputs can't be described by
>>    the "clocks" property of the SYSCFG node, which is a syscon (Sashiko)
>> - Link to v1: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v1-0-667829cd290a@foss.st.com
>>
>> ---
>> Dario Binacchi (1):
>>        soc: st: stm32mp2-syscfg: register the clock device
>>
>> Gabriel Fernandez (4):
>>        dt-bindings: arm: stm32: Add clock inputs to STM32MP2 SYSCFG
>>        clk: stm32: Add STM32MP25 SYSCFG clock driver
>>        arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp23
>>        arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp25
>>
>>   .../bindings/arm/stm32/st,stm32-syscon.yaml        |  40 ++++++-
>>   arch/arm64/boot/dts/st/stm32mp235.dtsi             |   6 +
>>   arch/arm64/boot/dts/st/stm32mp255.dtsi             |   8 +-
>>   drivers/clk/stm32/Kconfig                          |  13 +++
>>   drivers/clk/stm32/Makefile                         |   1 +
>>   drivers/clk/stm32/clk-stm32mp25-syscfg.c           | 127 +++++++++++++++++++++
>>   drivers/soc/st/Kconfig                             |   1 +
>>   drivers/soc/st/stm32mp2-syscfg.c                   |  20 +++-
>>   8 files changed, 213 insertions(+), 3 deletions(-)
>> ---
>> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
>> change-id: 20261103-ups_mp25_clk_syscfg-6a4224156431
>>
>> Best regards,
>> --
>> Gabriel Fernandez <gabriel.fernandez@foss.st.com>
>>
>
