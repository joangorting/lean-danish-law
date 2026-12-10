import DkLaw.Basic

namespace DkLaw.D.B20150163005
open DkLaw

def law : Law :=
  ⟨"B20150163005", "/eli/lta/2015/1630", "BEKH",
   "Bekendtgørelse om regulering af forsikringsdækningsbeløb i henhold til bekendtgørelse om afholdelse af motorløb på bane", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150163005
