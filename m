Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9AF606A31C
	for <kvm-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 08:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jQre42px;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=Rij1xHhI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IN+Hci7sQSi9BtOONRYIAQRmEnt34lBqzJZKZ0oFr4w=; b=jQre42px4NUKzZuWQmXfXtHJlp
	wrJC0CvKxZOim3l5Qsvzh9v+lE4/eFhoCqfO7Q4h+R5jXvClHe/Fq/sC6rZTrZNuvAjjxg3XE7lwY
	UKB+/gSKfZOG0RUZlziz6B+yR6CcAtZYCRnT2hjZ0aC5yM/I6b8UawWOpJiC680YTIyIrPDfgiaDE
	3ZRmrgLSs31HLoQGv1YctHGj/x57MpkK+5Ch+BgbkvEUslSxe467RmbtDoCR2HGMDEX6FkOUdCsI3
	d89gNI8PSsWe84IVSlBqOp44G8X3mVgI6H/JH26eEqNauO+WMOwqliIcDDHVrOFEngB3W6bxRoAcd
	EE1or/2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwP2-00000003gvR-0EJU;
	Mon, 30 Nov 2026 08:06:24 +0000
Received: from mail-koreacentralazolkn190130003.outbound.protection.outlook.com ([2a01:111:f403:d40f::3] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwOw-00000003guJ-2sG8;
	Mon, 30 Nov 2026 08:06:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XgLcNFV9u5BD6/QA3Za77jd9TrIr1klBHsZL1iPQlVmx1Lki4x+INSU1ZeaHT44PrMlzP31g/ejkyDFLRM+liALi63gP3HF/JEJ/DE9mYfVZ+paZfoQCe4RFtSwoaGsfno0dRSmDpexyeXpQ/ozanDcGrzEYzAsuDJE/H0i1oudJEgPwwt9q8jZknDu4NeRrpU5SCVR0RC6AaktXIsIMl53Zmec8O16xcbQff3tnAchkZLl+TW6GoR8FZCwYnGNXlMD5sapW3p62p+2wUZgAqS/l0CJoSBgRawyuvfI7H6iMI8HutDMuaHiX7YQuTg295EgBBqv91hTxgXwaofcacQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F9nDmK4PkoLDqdgFewJx9ydRM3MAdJavnQB6FKWsnSQ=;
 b=kMuboPeyqvV0DyV5VM4X/Kbui9CadW/kkihqmAncnbTudprvScwXKuN/lcGBQKCGkyhsZDnmgWVuF9NRrz1GtiYUX9cDu2xVj6ae4cBTeIAN0MW9jgatVzFNxGtm7obTm5ZC2hmfHAqihrNjbbPigZirsghgWW+eZf76e0iqL2SjqETW1R/9icFLP/qOsc/NYrsfwesTpBoTiU7e8267jXsCj5XK3HI0GDuEqBDdAznz4Q5UNNW0TJbtDOwJk76pVzJ+lCpL951o/AD7MqjtxxR8nX406oiQ+YXSGS7sFHw/eHJgbqRjP1v9zIzLx3h58+L4GN8yvb7VRrccIJen3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F9nDmK4PkoLDqdgFewJx9ydRM3MAdJavnQB6FKWsnSQ=;
 b=Rij1xHhIZOlWqnX1rClARTa9Cn7r3e0AuJhq2oUb1TR/OP0SyhJNzJO1tKYR/qTUfamVhPW95te7xvQ1q0+alyCupSUs+asfYA4wlRNnkGwwI0PkvC4oIzIdWl2Al20nk679mum1lI7+mX/nuc8MMUvBfpbVQHg5KY8N3PXCfWJ7f4mu96gSnLx38sHfPgyAly19u+NmR42LRcYSfg1h5CQqYY54fqQgJBTbMwFtUU3iRx2ZK+Z3WPmGaroIK3aT/V3s/ekINjcNG2uwC19D4eW+GlqtnL5PjWWab/uTW7mLLSBIZL6zq4ayR75OWE55qhofXYp9wfVqmA82Ww6CtA==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by TYZPR04MB7668.apcprd04.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 08:06:09 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:06:09 +0000
Message-ID: <TYZPR04MB74914A5C190F090E2645A323F34E2@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Mon, 30 Nov 2026 16:06:01 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] RISC-V: KVM: Add missing write barrier when linking
 G-stage page tables
To: Tan Chi <tanchi25@mails.ucas.ac.cn>, anup@brainfault.org
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org
References: <20261125141840.2047392-1-tanchi25@mails.ucas.ac.cn>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <20261125141840.2047392-1-tanchi25@mails.ucas.ac.cn>
X-ClientProxiedBy: TP0P295CA0017.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::11) To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID: <6a24095d-5ec1-4bae-bf89-59800c38d108@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|TYZPR04MB7668:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0aa6fd9c-4942-4ee1-b1e5-6c3f3f46630a
request-id: 671c9cbc-de4d-4d58-2ccf-08df4eb8c9e9
X-MS-Office365-Filtering-Correlation-Id: 671c9cbc-de4d-4d58-2ccf-08df4eb8c9e9
X-Microsoft-Antispam: BCL:0;ARA:14566002|55001999006|4140399003|19101099003|25010399006|15080799012|23021999003|41001999006|21061999006|6090799003|5072599009|8060799015|19110799012|22091999003|24121999003|1602099012|10035399007|52005399003|40105399003|1141799003|3412199025|440099028|4302099013;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?eFA0NE9ndkpsMng2U1hVYzhmc0Y1NEpMZTFtN0dZalQrSzhIUm5JYWxjMWJ1?=
 =?utf-8?B?RCtUUm1mRW5xTWdiNTk5SWdWRVhFd1c1UVVZeXloVlVWSkdORjR4RmFraTRa?=
 =?utf-8?B?KzFJVElxZlZPUVo3bHhKRW94bGpmNGtqbWNVTUJGaUNJR1V0Z0xKcXU3eENJ?=
 =?utf-8?B?VzRvTHhwK0pVbWd6UHl6aFhJOXY3eDNRV0F4ZWpxeWUyODYyMWZ3TUI5bmlp?=
 =?utf-8?B?UEdQQys2R0F0VmliMmFtMTkzZEhSWHpmcjZYaHMxQjlYMTJ6RVczNWZiL3Ux?=
 =?utf-8?B?RUxyVjJqWE80VGUzdkZPZ1FSMEpPUjlwNzh5SlJzMllCemtKZzYrRDhHVTJT?=
 =?utf-8?B?V2pHZlFpeWpXU3BiTnJTUlEwSVY1Y0FmS1FOU3A1UEJudFFtalZHSmErTVVG?=
 =?utf-8?B?Tjd1V3BtdklKT0NkVVBSMnM5RnFaZlBjUFV6Mi9hU0RVVE4vb0Rzemw2aDBF?=
 =?utf-8?B?OHZZTWNoYXFHLzdSWmVrZ0x3eko1anZ3OUVnYU5ERkcrSGc4Sm0vWGV1dDM4?=
 =?utf-8?B?eWFyVjV2a2FnU1lTajdXYVgxMGw3RTFGZW4zM2tZVDJ4cFd2eW9jQ2hPK2d0?=
 =?utf-8?B?SzVkMmFuWmxrYXJmUGNsRGxvOEJzOFpPc2tJNVpCcEIxK1A1Rm9Lb1RGOFl5?=
 =?utf-8?B?czJ1eEhlT1BtT01nZ0FCcVJHVnZtZW5YZkZydUQ1NG1lL0hnN0xPRnEvdGlz?=
 =?utf-8?B?OCtvTng4ekJHaDBjOU5tYlVwQy93OUhqa0dLSk0zSjB6aFBtOGoyeUFRVnAy?=
 =?utf-8?B?UkczNERscnNUdEp2eFBwSFAzc20wbnVzV05EdWFZQkoxOGRWaVIzQ3JTMnFG?=
 =?utf-8?B?ZEQ1YzY0dWFTakJ2UkozbVNPUlRxMVVyRTBUMkhYK3psRWZVcVlrQ3oxa2pQ?=
 =?utf-8?B?ZHg3NTFKNDVoN0xzazZUNUtMMzZSQ2VrVG9jL1BaUm5vMDJVYzFRZkFHakFo?=
 =?utf-8?B?VkVhR2JxNnhjcDUvcEZ0eFBlS3BYVmwrQllXSjFheUZNSzlLSWtNWHNabUJn?=
 =?utf-8?B?b3FxZmJjM0xDcmo1SUMzMS9wZ2hoaFB3MXlNMjRZZ0tWZEpYdSt1VDdwMGxn?=
 =?utf-8?B?c3pmTGFWdFkram1FZGdQak5zZ2JXcGxuWmFwbjdtYWR5NnlDR0h1eW1WdjhE?=
 =?utf-8?B?UEYxYkRzY2JldmpxSUFPYWRCRFdqVE5lbjhDOHByaTZiQm5xZnBWWU81cFFI?=
 =?utf-8?B?aDd0ZW9pUzJqdmx0NlZsYlk0ZnMwUEU0YkY5MEt0OFV5NEluNmNqcXQ1cDJo?=
 =?utf-8?B?aVJSdTdUY3pmZk9VRDRTOWwyczQrWEJpa0t5Zy9QeFdzeXVrRUtIK0pQZFpK?=
 =?utf-8?B?Nk5iWjkzK3k4Q1RzZ2ptYTNSTjVmSXJvRkNsczM3d29TVFZIRHN5U1pNd2Q4?=
 =?utf-8?B?L1hBTWo3ZmZreXRTWXhqVzlIQ0w5ZHBaOGxscU51dGJIRTdmblNGOWh4aWk3?=
 =?utf-8?B?YXJCNzFPMEJTSVRvZWtvSElqcHlNOXBNQ2JOUjVSb2V2WmFMTnFZbWtIcktM?=
 =?utf-8?B?bHhNblRFNTdFbVFlY25kUWU1N3d2ZGJXelRDRFJYV0JjaCtSL3Y2aFg4S1Z1?=
 =?utf-8?Q?f9rzoQyhvBrINvFu1xNJVgOtTADJPSCo7+Lf4Wc4vkE0mP?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2l5UHVvNFQ0eVkrOGJKZ2xQditqYVA1NDFmVitJVGFoRVNTd3g0QTZXUEdr?=
 =?utf-8?B?enFCZjNtMUJxNmRYcnl4UFVBU0dOMUYvZEh6WTZzbXhIYlJvQjdhZXdESVR4?=
 =?utf-8?B?NzhmS2Y0ZkhrUThlZkRsM0NwTDd1UXpoc3h3QktnNUZld2dZYWhVYVAycHJi?=
 =?utf-8?B?UFprL0tneUFqdmVJL0p2ZmVUOFpQaTRzZGRGQzJzMDNKVDRCZGxRRE1xQzhD?=
 =?utf-8?B?VkVBYXZ1bGwrQUFMRVpadWliNWNpcVhNTHZNeGErdUk3bGx3WTVLd2NSVFZi?=
 =?utf-8?B?OHhleFNJZ1lSK0NwNk9vU0tBcXR4SE5tS2ZKOFdPL0lSOFN0OXZ3dndDT0V0?=
 =?utf-8?B?SHFJU0pqZVEwNXU1c0ZkWldqUjVxWjBxbnRWOTZFUTNvQTc4WFZDbGN1NXNw?=
 =?utf-8?B?SXN2MzV4dE01Nzk4cEVlL21rQlpjblg1ZE11dXlXNmZDOWpnUmhqNjJwS0pO?=
 =?utf-8?B?YXd0M2MyNlE0QS9MZXhXMlVTT1MrcitMUHpxZEd0WTQxNkp1TUw5cGtyTmVY?=
 =?utf-8?B?c3M3a3FqZkt6TFJ4ak45RWxSMDdIekZBSFpKZW13QXpwOFBmY2ZFeVljd0xR?=
 =?utf-8?B?N1R5bWJsOG8rR2tzbjBXcEVJdFgxQTVDQml0RWMzR2FlRU9BcVl4RlRuUzN1?=
 =?utf-8?B?bFF5U0xPM2lON1lTVXY0eS9WcXNPSkJCOGpadmErOE9udEZYc3BDYUdhV1dV?=
 =?utf-8?B?b2d3SHhDanhkMGR6eEJ5SUlwd3g1aWRORi83M2grZ2dqaHUvVllDUnZXU0RB?=
 =?utf-8?B?ajYwbXE0VlhlRm56VDZoN25qNTN0NEtwMVdRQ3U1WGR2MFBoUjdoN2lUdDFF?=
 =?utf-8?B?TjJhUzhTZUY2bFRJM1FJWFF2UzhxTTJrWW12aDN1dGpZRXVVV0Y5M25WS25a?=
 =?utf-8?B?dTN0dDJsNU1wbTBOdDkvOGpyem53bDVPc1JLWkRqMncxTW9UVjhpUlVKY3g2?=
 =?utf-8?B?Z2tVNGh5Z2NYL1BWWTg4eDkwQk4wcjlocnFOLzhUT0l1dnBDclhkTWtTYWFX?=
 =?utf-8?B?SitQZU9aSWZFRlJlY0w1RmVtaGQ4Y2xaTkNKcERVdk05Y1BJeWZ4Z2pFcmdH?=
 =?utf-8?B?Z0tVZVhhcmtPVitqYWFVc2lXelk4RnFlcnVYaXUySnBoeWtPVFM4VjVHZ05h?=
 =?utf-8?B?VmFycStlcTc5N3crdytja0laWHBmK3RBKzJvNlcwUkd6dzg1djZHcm1XU2o1?=
 =?utf-8?B?Y1JLU0tXNVpYbC9jaXkwNkxCVUU4ckpnaDZ4TFZkUzc4eGtxV1ppL1BzSGxJ?=
 =?utf-8?B?RzM4NTdpdEJVVkZ1R2pvRS9SNzhOQzNwMVlCMW1NMWJlbFo2V0czSU91ZUdz?=
 =?utf-8?B?TTNNcjhRZUlpbWZzRWp4N1ExUm5UNUpFYS9wYSs5SWtXNDdTVWZWMVVuV3RC?=
 =?utf-8?B?OEJUQVdCRXZrSFZuajFVWGtzUkFCMkR0c2xySTdwNlF0eHV2VnRjZ1pqVFpU?=
 =?utf-8?B?TE1OZGYwVkF2eGI2bHJucVNQdTVUWktVcmdBcEJzVm1pa1c3RS80T2h1M2xj?=
 =?utf-8?B?c21lcE4zYzFrdXlLbkwyaDgwZlZPcDVHbTdoeWJNMFppaDhUc0FaYTIwS25E?=
 =?utf-8?B?Z0lZMm9tVFJyeU9DeXc0R0EwWjlMeUZBaWwvS0JrNWtZOG5SWU10N3phb3Jj?=
 =?utf-8?B?Q1gyNjZPa2dRby9WYW8zOFhEWERqMWpRd3Q3eHVXQWdRWDF3cHZDUVZkT1lD?=
 =?utf-8?B?VzUwM3ZUbE5oRGtNL0ovVE1QREI0UUNEZzdCVWdxRXNXWWt4ZEEveGY1VjRh?=
 =?utf-8?B?ak50dFVyNC9ndmEvbVpwRG9DN0NjdlhWaXZ1ZlhkWUhXWTdNS3g1WFVJbTRX?=
 =?utf-8?B?ZHdLcitxbEFQbndOTHFGNGovT1dON052UGZVSVl3MldET0M5WDJUZHFsRy95?=
 =?utf-8?Q?Wbk6QzeFrxMHj?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 671c9cbc-de4d-4d58-2ccf-08df4eb8c9e9
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:06:08.8142
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR04MB7668
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_000618_752792_7792F000 
X-CRM114-Status: GOOD (  15.49  )
X-Spam-Score: -1.2 (-)
X-BeenThere: kvm-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kvm-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kvm-riscv/>
List-Post: <mailto:kvm-riscv@lists.infradead.org>
List-Help: <mailto:kvm-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kvm-riscv>,
 <mailto:kvm-riscv-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "kvm-riscv" <kvm-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_HOTMAIL_RCVD2,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDExLzI1LzIwMjYgMTA6MTggUE0sIFRhbiBDaGkgd3JvdGU6Cj4ga3ZtX3Jpc2N2X2dzdGFn
ZV9zZXRfcHRlKCkgbGlua3MgYSBuZXdseSBhbGxvY2F0ZWQgcGFnZSB0YWJsZQo+IHRvIGl0cyBw
YXJlbnQgUFRFIHdpdGhvdXQgYSB3cml0ZSBtZW1vcnkgYmFycmllci4KPgo+IEEgY29uY3VycmVu
dCBoYXJkd2FyZSBwYWdlIHRhYmxlIHdhbGtlciBtYXkgb2JzZXJ2ZSB0aGUgcGFyZW50Cj4gUFRF
IGJlZm9yZSB0aGUgY2hpbGQgcGFnZSB0YWJsZSBpcyBmdWxseSBpbml0aWFsaXplZCwgcG90ZW50
aWFsbHkKPiBpbnRlcnByZXRpbmcgc3RhbGUgY29udGVudHMgYXMgdmFsaWQgUFRFcy4KPgo+IEFk
ZCBhbiBzbXBfd21iKCkgYmVmb3JlIGxpbmtpbmcgdGhlIGNoaWxkIHBhZ2UgdGFibGUsIGFzIGlz
Cj4gYWxyZWFkeSBkb25lIGluIGt2bV9yaXNjdl9nc3RhZ2Vfc3BsaXRfaHVnZSgpLgo+Cj4gU2Fz
aGlrbyByZXBvcnRlZCB0aGlzIHByZS1leGlzdGluZyBpc3N1ZSB3aGlsZSByZXZpZXdpbmcgbXkK
PiBHLXN0YWdlIHBhZ2UgdGFibGUgYWNjb3VudGluZyBwYXRjaC4gTExNIGFzc2lzdGFuY2Ugd2Fz
IHVzZWQKPiB0byBhbmFseXplIHRoZSBpc3N1ZSBhbmQgcHJlcGFyZSB0aGUgY2hhbmdlbG9nLgo+
Cj4gRml4ZXM6IDlkMDVjMWZlZTgzNyAoIlJJU0MtVjogS1ZNOiBJbXBsZW1lbnQgc3RhZ2UyIHBh
Z2UgdGFibGUgcHJvZ3JhbW1pbmciKQo+IExpbms6IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9idWcv
bGludXgtOTMzOWU1NzctNWYzMS00MmEyLWE1ZWEtOTg0NGQzMGI0M2Y4Cj4KPiBTaWduZWQtb2Zm
LWJ5OiBUYW4gQ2hpIDx0YW5jaGkyNUBtYWlscy51Y2FzLmFjLmNuPgo+IC0tLQo+ICAgYXJjaC9y
aXNjdi9rdm0vZ3N0YWdlLmMgfCA3ICsrKysrKysKPiAgIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2Vy
dGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYyBiL2FyY2gv
cmlzY3Yva3ZtL2dzdGFnZS5jCj4gaW5kZXggMGFhY2UzMjE1ZDNlLi42MWFiNjBhZGI2MTYgMTAw
NjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9rdm0vZ3N0YWdlLmMKPiArKysgYi9hcmNoL3Jpc2N2L2t2
bS9nc3RhZ2UuYwo+IEBAIC0xNjAsNiArMTYwLDEzIEBAIGludCBrdm1fcmlzY3ZfZ3N0YWdlX3Nl
dF9wdGUoc3RydWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSwKPiAgIAkJCW5leHRfcHRlcCA9IGt2bV9t
bXVfbWVtb3J5X2NhY2hlX2FsbG9jKHBjYWNoZSk7Cj4gICAJCQlpZiAoIW5leHRfcHRlcCkKPiAg
IAkJCQlyZXR1cm4gLUVOT01FTTsKPiArCj4gKwkJCS8qCj4gKwkJCSAqIEVuc3VyZSB0aGUgaW5p
dGlhbGl6YXRpb24gb2YgdGhlIG5ldyBwYWdlIHRhYmxlIGlzIHZpc2libGUKPiArCQkJICogYmVm
b3JlIGxpbmtpbmcgaXQgdG8gdGhlIHBhcmVudCBQVEUuCj4gKwkJCSAqLwpXb3VsZCBpdCBiZSBi
ZXR0ZXIgdG8gYWRkIGFuIGV4cGxpY2l0IGNsZWFyX3BhZ2UoKSBiZWZvcmUgc21wX3dtYigpID8K
K8KgIMKgIMKgIMKgIMKgIMKgIGNsZWFyX3BhZ2UobmV4dF9wdGVwKTsKCk90aGVyd2lzZSwKUmV2
aWV3ZWQtYnk6IE51dHR5IExpdSA8bnV0dHkubGl1QGhvdG1haWwuY29tPgoKVGhhbmtzLApOdXR0
eQo+ICsJCQlzbXBfd21iKCk7Cj4gKwo+ICAgCQkJc2V0X3B0ZShwdGVwLCBwZm5fcHRlKFBGTl9E
T1dOKF9fcGEobmV4dF9wdGVwKSksCj4gICAJCQkJCSAgICAgIF9fcGdwcm90KF9QQUdFX1RBQkxF
KSkpOwo+ICAgCQl9IGVsc2UgewoKLS0gCmt2bS1yaXNjdiBtYWlsaW5nIGxpc3QKa3ZtLXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9rdm0tcmlzY3YK
