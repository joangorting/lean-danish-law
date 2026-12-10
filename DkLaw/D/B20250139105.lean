import DkLaw.Basic

namespace DkLaw.D.B20250139105
open DkLaw

def law : Law :=
  ⟨"B20250139105", "/eli/lta/2025/1391", "BEKH",
   "Bekendtgørelse om forsikring eller anden garanti til dækning af det privatretlige ansvar for olieskader fra skibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "191", 1⟩, ⟨"§ 1, stk. 1", "194", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "2", 3⟩, ⟨"§ 4, stk. 2", "2", 4⟩, ⟨"§ 4, stk. 2", "2", 5⟩, ⟨"§ 5", "1", 5⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "1", 2⟩, ⟨"§ 11, stk. 1", "1", 3⟩, ⟨"§ 11, stk. 1", "1", 4⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 1", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 191", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 194", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250139105
