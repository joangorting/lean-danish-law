import DkLaw.Basic

namespace DkLaw.D.B20190056505
open DkLaw

def law : Law :=
  ⟨"B20190056505", "/eli/lta/2019/565", "BEKH",
   "Bekendtgørelse om vielse inden for folkekirken", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 2", "2", 2⟩, ⟨"§ 1, stk. 5", "2", 5⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "2", 3⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 6", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190056505
