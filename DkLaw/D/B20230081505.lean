import DkLaw.Basic

namespace DkLaw.D.B20230081505
open DkLaw

def law : Law :=
  ⟨"B20230081505", "/eli/lta/2023/815", "BEKH",
   "Bekendtgørelse om visse aggregater, halsbånd m.v. til dyr, herunder om forbud mod brug og markedsføring", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230081505
