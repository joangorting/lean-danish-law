import DkLaw.Basic

namespace DkLaw.D.B19800007005
open DkLaw

def law : Law :=
  ⟨"B19800007005", "/eli/lta/1980/70", "BEKH",
   "Bekendtgørelse om konvention om sikre containere", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 5", "6", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 3", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19800007005
