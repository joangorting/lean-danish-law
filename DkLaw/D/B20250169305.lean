import DkLaw.Basic

namespace DkLaw.D.B20250169305
open DkLaw

def law : Law :=
  ⟨"B20250169305", "/eli/lta/2025/1693", "BEKH",
   "Bekendtgørelse om regnskaber m.v. for Arbejdsmarkedets Erhvervssikring", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 5, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 8, stk. 2", "17", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 2", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250169305
