Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092013;
	b=xIFX2JHmCyKbU2NMAMSBcCr+3pf2RNjGpnM1aZlnogf3z2bBo4vBdugZRIZG3JIGPu4Z
	 yss0SXMYA/VnfqhHU7jmFuikXsb/M8cJ5ljzT0b38dYB+rsZ4fSsGMyweLDqTssGWXYoZ
	 HYb1M8QsBGYDMCmj8Sd4b8vJ6VV81OM2clW+uSXNxuxPs/4Wp3S1ZhP/OWupSaqf0OczX
	 9vsKqamd1UrqzuN5HtyXd7Y37PmW72LyH3l/dzXx8+t+8ZY9iJH75THEqQgahUcqylVN2
	 TCENu87geKbSK/JNbpEOGprH+RiTpSdj+rY7pADXvJnhucSBAhZE7krH8nqVvLNs/lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092013;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=baiO+oy6mMDMMzWwT4ZuwpxsXxbZL+zkeMVcP61ut3I=;
	b=uTfXdizP06eOZsHN6pfV7nV1Zz63budQ12sKK0jXZInY2GgrywpHEa/rABXGpGnUvmxM
	 E3PxdmpXM0BPfy241VeXImObHPXh8uUKhlW8OIrwCgh9dvqwMmE68Yd//Y0S8/6hbM3Tf
	 K8Vmq3KWtmBerYh/zPfCWKel96tUeZYtvgNOOkICR6UfK+8wquxeM6Rg2TC2UeuvjslQY
	 3Wmi+jbCBLKstwK/CwcBqXoEB6zQT70Njw2wKKjPHaRmZLy/4EBgU57F48DTNrBC+H3BU
	 dtNFPTpgjq25vEUPZfaWtLsJNG/yQC4408vfU6PabfgbCWKB6HONFSCI4kupNJHsrzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=nbDfJMMC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.89
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022089.outbound.protection.outlook.com [40.107.75.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADA4606A33D;
	Tue,  1 Dec 2026 02:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADA4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=nbDfJMMC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uxKp02ImGNYm1ven5JuBnA87bajKr36Ttr277291UH1i8RqBIHHqtAKNEJnSpd35A36Ep7ow7w0i2MdjvZJWI7Xy70R/SzaPP4Ovdy6gXHQeuqx1AilCMS7wNQ39o/MLs6R6tb2uuDl+5xqh9eCOsI9mFMPwpZRMGs2Z+hwAcUQ1HP4FM+DdoXYjC43s8hJILGr+u1QINs++aZGxZKMhTLnR3TrmE6IdxJUHlGRBMOCMJ9dj85WdVd8G8CA4SiEu+7Uos1BNQp6umUcMVFr7lVB5oDkfGYmRYjJkQN31botrPlu2WMbtV95dSEBCAfRA5pcFwUtq6HJS1BBux/mm9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=baiO+oy6mMDMMzWwT4ZuwpxsXxbZL+zkeMVcP61ut3I=;
 b=E3sXyFMwIq5kzguEP/xQIlRkDqT6Rp8i6sJUnjBm4CDQV6CYEis4QEdBxw/d2Yj+F/7HePbHxsK5t20TteQ4z8dGKcuFf5XQytAdDmYkljlTp1zh8RVMopPbjtOvE5bRPsbpeWc8N1kmgGzELr/GfpZsRt1C+vU+/CHRIHSQkjG/HAwJwOkqOlzq9KcPWkzhThqV3YuZaTi6THQjcLnvsTCnt+Feu7q3rK5/ryDwIHzWql0Q+7lDWbT9phB+55Gu+EQEWeMWL7nJvKxA0+zcI9XGafLnonqURiAcjnTGPAk6JvTDD6xqv99GEYzwUqQboTCd4apOQ6sIgL4sCknt+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=baiO+oy6mMDMMzWwT4ZuwpxsXxbZL+zkeMVcP61ut3I=;
 b=nbDfJMMCEbgwoDCfoEtH2kAQxQXlyt5/Ux3T+fR0D18cbzqY7gkjbJKYzqaGd0QyZXSyI5yPt2TO4WFLmY2xhgUpZVmew/qIFTrLJQwlNX//aj52ZqvL4WHeiBZagLBLEa9d5kOdMB0z2GtRIarHI3wl4DTDm5CmZXefd9NONxVQfv3TnUsiaFS/THntsCZ94S4SmfJnGjBPMR4B6VsVtycN7cVCXrE+fB5dtFCJRYnnnu3m4geIk5+qSgR//s8ZpWdpG5OaJesogJL29RXqOrF42oLYBgyfuKMDaNIRINDSBzGSQFAvT6GPNyxViHoMgJpk/x4SVcECewoqinAt+g==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by TYUPR03MB7137.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 02:26:47 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:26:47 +0000
Message-ID: <e3f849ee-2210-4524-8d30-bde104256dee@amlogic.com>
Date: Tue, 1 Dec 2026 10:26:43 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v2 2/3] clk: divider: add CLK_DIVIDER_INVALID_ZERO
 flag
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261029-meson_refactor_n-v2-0-ff4ac74e527b@amlogic.com>
 <20261029-meson_refactor_n-v2-2-ff4ac74e527b@amlogic.com>
 <179390104085.2573818.16461908615505096359.b4-review@b4>
 <1jjylusicq.fsf@starbuckisacylon.baylibre.com>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <1jjylusicq.fsf@starbuckisacylon.baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SEWP216CA0055.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2bd::6) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|TYUPR03MB7137:EE_
X-MS-PublicTrafficType: Email
client-request-id: b98cf387-a5c1-44d8-99b0-6b08b5f4583a
request-id: 289506c7-1bc7-4290-ac28-08df4f528c56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|376014|10067099003|56012099006|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	gVtUiRsKLrmaojhusVEm6qs5nZu3Hvku1ksuDrp8B/VPgqelmfvYbdmZr9ZP5W6k5ADTxgefoeiGyc664RoMSDfmH4p1EvN5BHS6AkyRfqb0k9aTZwDEHqfPrfCVWNbK8q06+KZWpa4dDwg0crbhySe6gNjpvBZ1soFQ5zztQwUqZmpV5+pTie4qtTm5dr0V9IVRcM2rRGKgqlzwCsOsfcFHhNx85D2IQefczRIqa3JfCymlmU++37ThJBpKIwFEFDlEK2ycqT4VCzeXNzCFVfNyhGkxY028DgGAIeNtcai82Tq+Qd5bANOrBkI4ty1Xc0pmw3LxrZmkXEh8g/rewaBSWx4SuTgZyjyOsb3eQl0t3TxR0JMG5qD2OvHUQkJoNE5Avh0rW3BwK652haWAPKBfpiRQdtc9nl/cvfD/FIMnvehJC1bhHIBkWJuLfHeYxfb/RKpG8whH+hGKhLHZnc1+VmA50IJzXQ7eded9ZGKkif0TzGsWcOCC+fkfTnt5BA24Ifi0gCE+Db5GCLpFfiEGku426IloRWwCtmBnw3Ileep95PEbrgjUYl5Kuf0CPN2ySTu4Ksaqe7w2Yz4t5J1PZG7erpQBupEwlSLtJMNHxBDpPI432XAM+qCfMmurI5s79+j+Gq0foo1w1gGo+F9tfbuiDXEdHpAykc4ktY4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bVBmWHFmZHl3Y0ppRUpXYkxRUGlhUm9scjlhQ25iREcyd2NucnB0SVBWZmQx?=
 =?utf-8?B?YmxyanQ0OFZmTktQemxXaEtOZzVKT01ETnlhakFJZml6QWdpTXR5K3NmQmhB?=
 =?utf-8?B?RjVVNVZ3Z3h2MUxzM2JxSUV5UjNrNktBMjRkQ1Z3VkhoOWY0WkxoUWFxa0RY?=
 =?utf-8?B?OWZkV2ZPVWdKQVRCcUNrSWJ3WWFsS0FZSUY2OFNMaWVHVHVySzg1cGhxdklk?=
 =?utf-8?B?QlYrMVd4Nk1SVEYzdGNoU2VXMHFRUW1kMTVKeXE2L1JkcFhlSEovdFhzWWxj?=
 =?utf-8?B?aVpoQXZFNjVMd2pOcEsvQXZpdG5vOVdVN3pzMGgvTkl0TXJ2QmpLck1EUVFh?=
 =?utf-8?B?amJ4TU1TVlRSWkNOblVFMDAvRzcyWmJVNGVLeHRUNkl0TTdnQkNvLzlsWklm?=
 =?utf-8?B?SEJvSyt1NTZvSnRKMnhSaFpQNFBBdUt6ZGFUUUN5RFB0eC9SZ0Foa0kvRkRm?=
 =?utf-8?B?Sk5ramdDczNFNFRSZENOaC9pS05hWU8wUlhHak9oaDkwRldzQkRJKzFjR2th?=
 =?utf-8?B?TFAzRmxQQlBsS0xpTWFKb1ZmOW0vRFVBT21UeGFBb1IvTHc2VmVCdSs0cUJv?=
 =?utf-8?B?R0pobS9kVGd6aWEwcjRjcnpHWU9PQllxUW9lanZsdUdyQmRFNnFYK0drUGpY?=
 =?utf-8?B?cE11NjZJRDlUaGJCWDRBekJQU0E1V3dRcUZWd213ZXFTSFhWSHA0OUNiUERn?=
 =?utf-8?B?ckFRVUZGU1pGMGcvNzZDSDVYdzN1bDlETDZNTTNuUmh0QjlTUmFYRHpBL3VY?=
 =?utf-8?B?OE5RMStqN3FkTEp3eUhISU4wZTZ3WXdwM2VyeGR6NHk5dE1CU0g5Z2xOeDA0?=
 =?utf-8?B?Qk5NS3YwaHY0QjZnNG9hSkMyK1pjOG01T2FXNmFoRXRHWCtCOWFlYXF4VjBn?=
 =?utf-8?B?Yll0L1NrL1Y1S0lPZytkVVdnTzRzV0h3eTY3dGVSR1ZxK1J5UDdyM3I2dkRp?=
 =?utf-8?B?WU1PcHBhZXYybW1VRFN4UmpibnRxVVpQbzF6cTNuaVMrT083YTRRV1ZFYjEz?=
 =?utf-8?B?ZXl5OS96UWNhdG1JRyttYXlkOWMyZkI1aE5qK05aZVdoLyt3MmlHQmRVZndm?=
 =?utf-8?B?N1NWdDdNZnJubjVKRm16Q2w2VWF5cjM0T0d5SU9qbTI4WVlDOG9zd3EyL3Q4?=
 =?utf-8?B?TkZyU2xpdlpGZzE3eFhYbUhIWHpZbVpYWTE5aTc1K3VOTkRuZUdIbXFQQ3k4?=
 =?utf-8?B?NHkrZ1hxY2lPdlJFNXRKZWEyMURqUjJBNHJtNU9GTjFXZ1Q0OTlUNUw5ZWFu?=
 =?utf-8?B?YkN3ZE02ZzRYUngrZFd1QlFqaTU0eS9qSTllNzdkMVEvQXVrMDVEMTFTZVE1?=
 =?utf-8?B?amJpYmVRL0wxeWYySGVUbXQ0aC9vczVlODVDOTRxUEgwbXRORHhYdk9ibjh1?=
 =?utf-8?B?eGVVN1BxTnU4NmV3cE9tK09aS3hQWTUxeDZ1c3BPUEtKWTFla3ArS1BoUENB?=
 =?utf-8?B?RWJFSzZoOEdmZ01aanFoSUlRL2hFeGxjOWJOQUU0QlNtZklZQWdqVmY4Z1BZ?=
 =?utf-8?B?djN4RHhSVndyWS9CYTV5M3VWVEZ6elpUVFEza0NjL0VWb0FYWjRyajdtTS9D?=
 =?utf-8?B?NWU2Vm5LY1pqUktVYmUzSFljRk1Hb2k5eXNoZk9WUWRwVWx2MGRPYlYyT25n?=
 =?utf-8?B?NEZSNFBzdDlXem1hMGtWZVBSV0lBVU9IVVRSV09TdFpIc1NHTzlWZ0k1bnNv?=
 =?utf-8?B?QWJWS3luYU9CWHJ6VFlLL2x5QkNiWWZ2ZGtkaVJYR3FvSTdieVNQTGlCWmZ0?=
 =?utf-8?B?Q3A2S1pkZU9VcldnL0RIK1dmMFc3RnRhTEJ6L2MvSU85Q3pMRFNDY1BYMUtX?=
 =?utf-8?B?ZjM1NzY4UTRJNkpmcmhRaElubk9GZENZTUhlemdhMitmRGtYL1dVVlBpZ1ZD?=
 =?utf-8?B?TS9RZzA1bEhuL3k1bWhYRlN6NlVpUjMwQWc0cmZpYzBDai9PREE2NVovbk1w?=
 =?utf-8?B?K05OQWZwWENUWXhidUYzVDNTTmpXVEsyNEdiUXFpYTNZcU9vdFkxamw3OTNy?=
 =?utf-8?B?a1NWc3hCaHZYU0EyN0xaaXJTSnA5VnZUSkRidkR4b29razRSN1dqWUtmcStU?=
 =?utf-8?B?akFodUZMTE9Nci9YS0pCb1Y5ekhrOHZjKzdrMDVkUWVJdnZQdFZiMnFhbnhU?=
 =?utf-8?B?VzJoL2h6Y21XS0F6a3BWOEV5WGFFdTdlUlpOd1ZNQ2I1YUpHZkxQSXJMYjh1?=
 =?utf-8?B?L2p5SVZPVWdHWUJ3ZWtjdDZqNXNhUTYxSXdaN1dkNUZ1VFJiTXRKT2lvR3dk?=
 =?utf-8?B?Q2poTUZ6Rm1jVExMS2gwS05YcU81N0N3RDU0OWNsTjY3RWZNQjd3V1dBMTdo?=
 =?utf-8?B?aVQ5UlZwbjBreGVFQUoyekd4UFFUb2IrVlE4bDVFUGpkVUwxeStmdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 289506c7-1bc7-4290-ac28-08df4f528c56
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:26:47.2394
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SWJi6S6DqwS97nztF6u1u70g74I6Add3XsIrqgaHEBPdtr0vran0P4uZQ0UZay9r7Xl33Ju5KWLLtQ78ivzNAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR03MB7137


On 11/30/2026 6:51 PM, Jerome Brunet wrote:
> [ EXTERNAL EMAIL ]
>
> On jeu. 05 nov. 2026 at 18:50, Jerome Brunet <jbrunet@baylibre.com> wrote:
>
>>> When a divider register reads zero, divider_recalc_rate() currently
>>> emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
>>> the parent rate.
>>>
>>> This behaviour assumes a zero divisor acts as a pass-through, which
>>> does not apply to all hardware. Some dividers, for example PLL
>>> pre-dividers on Amlogic SoCs, come out of reset with a zero value
>>> that does not produce a usable clock. Returning the parent rate
>>> hides this fault behind an incorrect, plausible value.
>>>
>>> CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
>>> reporting the parent rate, so it cannot represent this hardware
>>> behaviour.
>>>
>>> Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
>>> is invalid. When this flag is set, recalc_rate() returns 0, making
>>> the faulty state visible to the clock framework rather than hiding it
>>> as a pass-through.
>>>
>>> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
>>> ---
>>>   drivers/clk/clk-divider.c    | 3 +++
>>>   include/linux/clk-provider.h | 6 ++++++
>>>   2 files changed, 9 insertions(+)
>>>
>>> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
>>> index f68216c65d3d..6c1523d22477 100644
>>> --- a/drivers/clk/clk-divider.c
>>> +++ b/drivers/clk/clk-divider.c
>>> @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
>>>
>>>       div = _get_div(table, val, flags, width);
>>>       if (!div) {
>>> +            if (flags & CLK_DIVIDER_INVALID_ZERO)
>>> +                    return 0;
>> While I think CLK_DIVIDER_INVALID_ZERO really makes sense for a writeable divider
>> only, to gracefully handle a reset value at zero that we would later correct,
>> we should still handle all paths correctly. This include a RO divider and its
>> determine rate path. I'll try to send something for this soon.
> Hi Jian,
>
> After looking at it, I think you should keep divider_recalc_rate() as
> sent here.
>
> For the RO divider, return -EINVAL in divider_ro_determine_rate() after
> _get_div() since it is now a possible expected value.
>
> The documentation could read like this:
>
> CLK_DIVIDER_INVALID_ZERO - A decoded divisor of zero indicates no usable
> output. recalc_rate() returns 0 instead of the parent rate.


Thanks for looking into it. Agreed on three points:

  - divider_recalc_rate() is kept as sent;


  - divider_ro_determine_rate() now returns -EINVAL when the decoded divisor

     is zero, instead of trying to report a rate;


  - update the documentation.

>>> +
>>>               WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
>>>                       "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
>>>                       clk_hw_get_name(hw));
>>> diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
>>> index dc8e161f9c2c..fe2dbbba49e3 100644
>>> --- a/include/linux/clk-provider.h
>>> +++ b/include/linux/clk-provider.h
>>> @@ -744,6 +744,11 @@ struct clk_div_table {
>>>    *  big endian.
>>>    * CLK_DIVIDER_EVEN_INTEGERS - clock divisor is 2, 4, 6, 8, 10, etc.
>>>    *  Formula is 2 * (value read from hardware + 1).
>>> + * CLK_DIVIDER_INVALID_ZERO - a zero value read from the register is not a
>>> + *  divide by one / bypass but an invalid setting which does not produce
>>> + *  a usable clock.  recalc_rate() returns 0 so that the broken state is
>>> + *  reported to the framework instead of the parent rate, without
>>> + *  triggering the CLK_DIVIDER_ALLOW_ZERO warning.
>>
>>   CLK_DIVIDER_INVALID_ZERO - a zero divisor is an invalid setting with no
>>        usable output. recalc_rate() returns 0 instead of the parent rate.
>>        Takes precedence over CLK_DIVIDER_ALLOW_ZERO.
>>
>> --
>> Jerome
>>
> --
> Jerome

--

Jian

