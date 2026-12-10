import DkLaw.Basic

namespace DkLaw.D.B20210191605
open DkLaw

def law : Law :=
  ⟨"B20210191605", "/eli/lta/2021/1916", "BEKH",
   "Bekendtgørelse om driftstabserstatning ved aflivning af mink som følge af COVID-19", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 9, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 2, stk. 7", "2", 5⟩, ⟨"§ 2, stk. 8", "2", 1⟩, ⟨"§ 2, stk. 8", "2", 2⟩, ⟨"§ 2, stk. 8", "2", 3⟩, ⟨"§ 2, stk. 8", "2", 4⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 5", "2", 0⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210191605
