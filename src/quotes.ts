type Quote = { zh: string; en: string; author?: { zh: string; en: string } };

export const quotes: Record<string, Quote> = {
  // The familiar English wording is attested, but the attribution is disputed.
  // https://quoteinvestigator.com/2017/05/10/merely/
  prejudices: {
    zh: "很多人觉得他们在思考，而实际上他们只是在重新整理自己的偏见。",
    en: "A great many people think they are thinking when they are merely rearranging their prejudices.",
  },
  // https://quoteinvestigator.com/2016/07/20/knowledge/
  knowledge: {
    zh: "知识的敌人不是无知，而是已经掌握知识的幻觉。",
    en: "The greatest enemy of knowledge is not ignorance; it is the illusion of knowledge.",
  },
  // https://politifact.com/factchecks/2019/sep/26/viral-image/no-marcus-aurelius-didnt-say-about-opinions-and-fa/
  perspective: {
    zh: "我们听到的一切都是一个观点，不是事实；我们看见的一切都是一个视角，不是真相。",
    en: "Everything we hear is an opinion, not a fact. Everything we see is a perspective, not the truth.",
  },
  // Culture and Value, translated by Peter Winch (1980), p. 34e.
  honesty: {
    zh: "世上没有比不自欺更困难的事了。",
    en: "Nothing is so difficult as not deceiving oneself.",
    author: { zh: "维特根斯坦《文化与价值》", en: "Ludwig Wittgenstein, Culture and Value" },
  },
  moments: {
    zh: "删除我一生中的任何一个瞬间，我都不能成为今天的自己。",
    en: "Take away a single moment of my life, and I would not be who I am today.",
  },
  education: {
    zh: "教育的目的，是让一个人成为他自己，而不是成为别人期待的样子。",
    en: "The purpose of education is to help people become themselves, not who others expect them to be.",
  },
  words: {
    zh: "词语是有生命的，一旦被滥用，就是对生命的谋杀。",
    en: "Words are alive. To abuse them is to murder them.",
  },
  // Tractatus Logico-Philosophicus, proposition 7, Ogden translation.
  silence: {
    zh: "凡不可言说者，必保持沉默。",
    en: "Whereof one cannot speak, thereof one must be silent.",
    author: { zh: "维特根斯坦《逻辑哲学论》", en: "Ludwig Wittgenstein, Tractatus Logico-Philosophicus" },
  },
  attention: {
    zh: "关注他人的苦难，不是怜悯，是对人性的基本尊重。",
    en: "To pay attention to another’s suffering is not pity. It is basic respect for their humanity.",
  },
  // Bessian quotes a mountain proverb in Broken April.
  april: {
    zh: "活着只是因为死亡在休假。",
    en: "The living are only the dead on leave.",
    author: {
      zh: "伊斯梅尔·卡达莱《破碎的四月》所引谚语",
      en: "Proverb quoted in Ismail Kadare’s Broken April",
    },
  },
};
