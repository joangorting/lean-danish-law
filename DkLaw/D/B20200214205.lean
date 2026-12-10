import DkLaw.Basic

namespace DkLaw.D.B20200214205
open DkLaw

def law : Law :=
  ⟨"B20200214205", "/eli/lta/2020/2142", "BEKH",
   "Bekendtgørelse om vejmyndighedens fjernelse og afhændelse af køretøjer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "9", 2⟩, ⟨"§ 4, stk. 1", "4", 0⟩, ⟨"§ 4, stk. 1", "2", 3⟩, ⟨"§ 4, stk. 1", "9", 2⟩, ⟨"§ 5, stk. 2", "4", 3⟩, ⟨"§ 9, stk. 2", "8", 2⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 1", "10", 4⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 4", "5", 0⟩, ⟨"§ 10, stk. 4", "7", 0⟩, ⟨"§ 10, stk. 4", "8", 0⟩, ⟨"§ 10, stk. 4", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200214205
