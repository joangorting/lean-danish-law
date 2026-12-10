import DkLaw.Basic

namespace DkLaw.D.B20240076305
open DkLaw

def law : Law :=
  ⟨"B20240076305", "/eli/lta/2024/763", "BEKH",
   "Bekendtgørelse om opkrævning af betaling fra udenlandske studerende på videregående kunstneriske uddannelser under Uddannelses- og Forskningsministeriets område", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 2, stk. 2", "7", 0⟩, ⟨"§ 2, stk. 2", "8", 1⟩, ⟨"§ 2, stk. 2", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 7", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 8", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240076305
