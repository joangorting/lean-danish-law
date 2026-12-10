import DkLaw.Basic

namespace DkLaw.D.B20180092205
open DkLaw

def law : Law :=
  ⟨"B20180092205", "/eli/lta/2018/922", "BEKH",
   "Bekendtgørelse om folkeuniversitetet", "Folkeuniversitetsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node .leaf "8" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 7, stk. 2", "7", 4⟩, ⟨"§ 7, stk. 2", "7", 5⟩, ⟨"§ 7, stk. 3", "7", 4⟩, ⟨"§ 8, stk. 4", "4", 2⟩, ⟨"§ 8, stk. 5", "7", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180092205
