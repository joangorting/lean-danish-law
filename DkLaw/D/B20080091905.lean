import DkLaw.Basic

namespace DkLaw.D.B20080091905
open DkLaw

def law : Law :=
  ⟨"B20080091905", "/eli/lta/2008/919", "BEKH",
   "Bekendtgørelse for Færøerne om tilladelsesproceduren for udenlandske kreditinstitutter og investeringsselskaber, der er meddelt tilladelse i et land uden for Den Europæiske Union, som Fællesskabet ikk", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080091905
