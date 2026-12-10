import DkLaw.Basic

namespace DkLaw.D.B20230078305
open DkLaw

def law : Law :=
  ⟨"B20230078305", "/eli/lta/2023/783", "BEKH",
   "Bekendtgørelse om Sikkerhedsstyrelsens kontrol med forbud mod salg af elektroniske cigaretter og genopfyldningsbeholdere med og uden nikotin til personer under 18 år", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "15", 1⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 15", "missing_para"⟩, ⟨"§ 2", "§ 15", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230078305
