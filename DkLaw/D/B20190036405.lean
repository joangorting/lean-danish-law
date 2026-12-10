import DkLaw.Basic

namespace DkLaw.D.B20190036405
open DkLaw

def law : Law :=
  ⟨"B20190036405", "/eli/lta/2019/364", "BEKH",
   "Bekendtgørelse om opkrævning af betaling fra udenlandske studerende på de videregående kunstneriske uddannelser under Kulturministeriet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 2, stk. 2", "7", 1⟩, ⟨"§ 2, stk. 2", "7", 2⟩, ⟨"§ 2, stk. 2", "8", 1⟩, ⟨"§ 2, stk. 2", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 7", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 7", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 8", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190036405
