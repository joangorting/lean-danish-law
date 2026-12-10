import DkLaw.Basic

namespace DkLaw.D.B20250147605
open DkLaw

def law : Law :=
  ⟨"B20250147605", "/eli/lta/2025/1476", "BEKH",
   "Bekendtgørelse for Færøerne om offentlig retshjælp ved advokater", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 8, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "353", 3⟩, ⟨"§ 1, stk. 2", "353", 4⟩, ⟨"§ 1, stk. 2", "353", 5⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 8", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 353", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 353", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 353", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250147605
